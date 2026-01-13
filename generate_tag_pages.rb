require 'fileutils'
require 'yaml'
require 'date'
require 'mini_magick'
require 'open-uri'
require 'net/http'

POSTS_DIR = "_blog"
TAG_DIR = "_tag"
IMAGE_DIR = "img"
RENDERED_DIR = File.join(IMAGE_DIR, "rendered")
FALLBACK_IMAGE = "default-tag.webp"

FileUtils.mkdir_p(TAG_DIR)
FileUtils.mkdir_p(RENDERED_DIR)

# Mapping: tag → Remote-URL (nur PNGs verwenden)
TAG_IMAGE_SOURCES = {
  "traefik"     => "https://doc.traefik.io/traefik/assets/img/traefik.logo.png",
  "kubernetes" => "https://raw.githubusercontent.com/cncf/artwork/master/projects/kubernetes/icon/color/kubernetes-icon-color.png",
  "nginx"       => "https://static-00.iconduck.com/assets.00/nginx-icon-512x512-5ncz1vnl.png",
  "docker"      => "https://raw.githubusercontent.com/docker-library/docs/4e90f1d3dc55454c9cd3d1fbb2f2f0ec2b51943f/docker/logo.png"
}

tags = []

# Alle Tags aus den Blog-Posts extrahieren
Dir.glob("#{POSTS_DIR}/*").each do |file|
  next unless File.file?(file)
  content = File.read(file)
  if content =~ /^---\s*\n(.*?)\n?---\s*\n/m
    begin
      frontmatter = YAML.safe_load($1, permitted_classes: [Date])
      post_tags = frontmatter["tags"]
      puts "✅ #{file} -> Tags: #{post_tags}" if post_tags
      tags += post_tags if post_tags
    rescue => e
      puts "❌ YAML-Fehler in #{file}: #{e.message}"
    end
  else
    puts "⚠️ Kein YAML-Header in #{file}"
  end
end

# Duplikate entfernen
unique_tags = tags.compact.uniq
puts "\n🔎 Alle gefundenen Tags: #{unique_tags.inspect}"

# Bild herunterladen und rendern

def download_and_render(tag, url)
  output_path = File.join(RENDERED_DIR, "#{tag}-logo.png")
  begin
    uri = URI(url)
    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = (uri.scheme == "https")
    headers = { "User-Agent" => "Mozilla/5.0" }
    response = http.get(uri.request_uri, headers)

    # Redirects folgen
    while response.is_a?(Net::HTTPRedirection)
      uri = URI(response['location'])
      response = http.get(uri.request_uri, headers)
    end

    raise "Fehler beim Abrufen: #{response.code}" unless response.is_a?(Net::HTTPSuccess)

    image = MiniMagick::Image.read(response.body)
    image.resize "150x150"
    image.format "png"
    image.write(output_path)

    puts "✅ Bild gespeichert: #{output_path}"
    return output_path.sub(/^img\//, '')
  rescue => e
    puts "❌ Fehler bei '#{tag}': #{e.message}"
    return FALLBACK_IMAGE
  end
end

# Tag-Pages erstellen
unique_tags.each do |tag|
  slug = tag.downcase.strip.gsub(' ', '-')
  path = File.join(TAG_DIR, "#{slug}.md")

  image_url = TAG_IMAGE_SOURCES[tag.downcase]
  if image_url
    image_file = download_and_render(tag.downcase, image_url)
  else
    image_file = FALLBACK_IMAGE
    puts "⚠️  Kein Mapping vorhanden für '#{tag}', verwende Fallback."
  end

  File.open(path, "w") do |f|
    f.puts "---"
    f.puts "layout: tagpage"
    f.puts "title: \"#{tag}\""
    f.puts "tag: #{tag}"
    f.puts "---"
    f.puts
    f.puts "## Beiträge mit dem Tag: #{tag}"
    f.puts
    f.puts "![#{tag}](../../img/#{image_file})"
    f.puts
    f.puts "{% for post in site.blog %}"
    f.puts "{% if post.tags contains \"#{tag}\" %}"
    f.puts "- [{{ post.title }}]({{ post.url }})"
    f.puts "{% endif %}"
    f.puts "{% endfor %}"
  end
  puts "📝 Created tag page: #{path}"
end
