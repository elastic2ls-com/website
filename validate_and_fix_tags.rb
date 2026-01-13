require 'yaml'
require 'fileutils'
require 'date'


POSTS_DIR = "_blog"
FIX_MODE = true  # auf false setzen, wenn du nur prüfen willst

Dir.glob("#{POSTS_DIR}/*.md") do |file|
  content = File.read(file)

  if content =~ /^---\s*\n(.*?)\n?---\s*\n/m
    raw_yaml = $1
    begin
      frontmatter = YAML.safe_load(raw_yaml, permitted_classes: [Date])

      tags = frontmatter["tags"]

      # Nur prüfen, wenn tags als String oder falsch formatierte Liste
      if tags.is_a?(String) || (tags.is_a?(Array) && tags.length == 1 && tags[0].include?(" "))
        puts "🚨 Problematische Tags in #{file}: #{tags.inspect}"

        if FIX_MODE
          # Versuche, Tags zu splitten
          new_tags = tags.is_a?(Array) ? tags[0].split(/,\s*|\s+/) : tags.split(/,\s*|\s+/)
          frontmatter["tags"] = new_tags.map(&:strip).uniq

          # Schreibe neue Datei
          fixed_yaml = frontmatter.to_yaml.lines[1..-1].join  # ohne `---` oben
          rest = content.split(/^---\s*\n.*?\n?---\s*\n/m)[1]
          File.write(file, "---\n#{fixed_yaml}---\n#{rest}")
          puts "✅ Repariert: #{file}"
        end
      end
    rescue Psych::SyntaxError => e
      puts "❌ YAML-Fehler in #{file}: #{e.message.lines.first.strip}"
    end
  else
    puts "⚠️ Kein YAML-Header in #{file}"
  end
end

