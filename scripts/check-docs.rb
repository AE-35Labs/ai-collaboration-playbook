#!/usr/bin/env ruby
# Checks repository-local Markdown paths/anchors and YAML syntax without network I/O.
require "pathname"
require "uri"
require "yaml"

def visible_lines(text)
  fence = nil
  text.lines.each_with_index.each_with_object([]) do |(line, index), found|
    line = line.chomp
    if (marker = line.match(/^\s{0,3}(\x60{3,}|~{3,})(.*)$/))
      if fence.nil?
        fence = marker[1]
      elsif marker[1][0] == fence[0] && marker[1].length >= fence.length && marker[2].strip.empty?
        fence = nil
      end
      next
    end
    next if fence
    found << [line, index + 1]
  end
end

def slug(text)
  text.gsub(/<[^>]*>/, "").gsub(/\[([^\]]+)\]\([^)]+\)/, '\\1')
      .downcase.gsub(/[^\p{L}\p{M}\p{N}_\- ]/, "").tr(" ", "-")
end

def anchors(text)
  result = {}
  previous = nil
  visible_lines(text).each do |line, _|
    heading = if (m = line.match(/^\s{0,3}\#{1,6}\s+(.+?)\s*$/))
      m[1].sub(/\s+\#+\s*$/, "")
    elsif line.match?(/^\s{0,3}(?:={2,}|-{2,})\s*$/) && previous
      previous.strip
    end
    if heading
      base = slug(heading)
      candidate = base
      suffix = 1
      while result.key?(candidate)
        candidate = "#{base}-#{suffix}"
        suffix += 1
      end
      result[candidate] = true
    end
    line.scan(/<(?:a|span)\b[^>]*\b(?:id|name)=["']([^"']+)["']/i).each do |id|
      result[id.first] = true
    end
    previous = line.strip.empty? ? nil : line
  end
  result
end

def destinations(text)
  visible_lines(text).flat_map do |line, number|
    line = line.gsub(/(\x60+).*?\1/, "")
    matches = line.scan(/\]\(\s*(<[^>]+>|[^ \t\n)]+)(?:[ \t]+["'][^"']*["'])?\s*\)/).flatten
    if (m = line.match(/^\s{0,3}\[[^\]]+\]:\s*(<[^>]+>|\S+)/))
      matches << m[1]
    end
    matches.map { |target| [target.delete_prefix("<").delete_suffix(">"), number] }
  end
end

def check_markdown(files, exists)
  errors = []
  anchor_cache = {}
  files.each do |name, text|
    destinations(text).each do |target, number|
      next if target.match?(/\A(?:[a-z][a-z0-9+.-]*:|\/\/)/i)
      path, fragment = target.split("#", 2)
      path = URI::DEFAULT_PARSER.unescape(path.to_s.split("?", 2).first.to_s)
      fragment = URI::DEFAULT_PARSER.unescape(fragment.to_s)
      dest = if path.empty?
        name
      elsif path.start_with?("/")
        Pathname.new(path.sub(%r{\A/+}, "")).cleanpath.to_s
      else
        Pathname.new(File.join(File.dirname(name), path)).cleanpath.to_s
      end
      if dest == ".." || dest.start_with?("../") || !exists.call(dest)
        errors << "#{name}:#{number}: missing or unsafe local path #{target.inspect}"
      elsif !fragment.empty? && dest.end_with?(".md") && files.key?(dest)
        anchor_cache[dest] ||= anchors(files.fetch(dest))
        unless anchor_cache[dest].key?(fragment)
          errors << "#{name}:#{number}: missing heading anchor #{target.inspect}"
        end
      end
    end
  end
  errors
end

def duplicate_keys(node, errors)
  if node.is_a?(Psych::Nodes::Mapping)
    seen = {}
    node.children.each_slice(2) do |key, _|
      next unless key.is_a?(Psych::Nodes::Scalar)
      errors << "duplicate mapping key #{key.value.inspect}" if seen[key.value]
      seen[key.value] = true
    end
  end
  (node.children || []).each { |child| duplicate_keys(child, errors) } if node.respond_to?(:children)
end

def check_yaml(name, content)
  errors = []
  duplicate_keys(Psych.parse_stream(content), errors)
  parsed = YAML.safe_load(content, aliases: false)
  errors << "expected a top-level mapping" unless parsed.is_a?(Hash)
  errors.map { |error| "#{name}: #{error}" }
rescue Psych::Exception => error
  ["#{name}: #{error.message}"]
end

if $PROGRAM_NAME == __FILE__
  root = File.realpath(File.join(__dir__, ".."))
  Dir.chdir(root) do
    names = Dir.glob("*.md") + Dir.glob("{docs,templates,examples,.github}/**/*.md")
    exists = lambda do |name|
      candidate = File.realpath(name)
      candidate == root || candidate.start_with?(root + "/")
    rescue SystemCallError, ArgumentError
      false
    end
    yaml_names = Dir.glob("{docs,templates,.github/workflows}/**/*.{yaml,yml}")
    unsafe = (names + yaml_names).reject { |name| exists.call(name) && File.file?(name) }
    abort "Missing or unsafe input: #{unsafe.join(", ")}" unless unsafe.empty?
    files = names.uniq.to_h { |name| [name, File.read(name, encoding: "UTF-8")] }
    errors = check_markdown(files, exists)
    yaml_names.each { |name| errors.concat(check_yaml(name, File.read(name, encoding: "UTF-8"))) }
    if errors.empty?
      puts "Checked #{files.size} Markdown files and #{yaml_names.size} YAML files."
    else
      warn errors.join("\n")
      exit 1
    end
  end
end
