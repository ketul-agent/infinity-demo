class ParallelRealityExplorer < RubyLLM::Tool
  description "Explora noticias extrañas, fenómenos inexplicables y teorías de conspiración en tiempo real. Busca en múltiples fuentes para encontrar información sobre realidades alternativas, eventos paranormales y misterios sin resolver."

  param :topic, type: :string, desc: "Tema a explorar (ej: 'OVNIs', 'viajes en el tiempo', 'realidades paralelas', 'conspiraciones')", required: true
  param :max_results, type: :integer, desc: "Número máximo de resultados a buscar (default: 5)"
  def execute(topic:, max_results:)
    require 'open-uri'
    require 'json'
    require 'nokogiri'
    
    def execute(topic:, max_results: 5)
      results = []
      
      # Fuentes de noticias extrañas y fenómenos inexplicables
      sources = [
        {
          name: "Google News - Paranormal",
          url: "https://news.google.com/search?q=#{URI.encode_www_form_component(topic)}+paranormal+OR+OVNI+OR+conspiración&hl=es-419&gl=AR&ceid=AR%3Aes-419"
        },
        {
          name: "Reddit - Conspiraciones",
          url: "https://www.reddit.com/r/conspiracy/search.json?q=#{URI.encode_www_form_component(topic)}&restrict_sr=1&sort=relevance"
        },
        {
          name: "Wikipedia - Fenómenos",
          url: "https://es.wikipedia.org/w/api.php?action=query&list=search&srsearch=#{URI.encode_www_form_component(topic)}&format=json&srlimit=#{max_results}"
        }
      ]
      
      sources.each do |source|
        begin
          case source[:name]
          when /Google News/
            html = URI.open(source[:url], 'User-Agent' => 'Mozilla/5.0').read
            doc = Nokogiri::HTML(html)
            
            doc.css('article').first(max_results).each do |article|
              title = article.at_css('h3, h4')&.text&.strip
              link = article.at_css('a')&.[]('href')
              snippet = article.at_css('div[role="heading"] + div')&.text&.strip
              
              if title && link
                results << {
                  source: "Google News",
                  title: title,
                  url: link.start_with?('.') ? "https://news.google.com#{link}" : link,
                  snippet: snippet || "Sin descripción disponible",
                  category: "Noticias"
                }
              end
            end
            
          when /Reddit/
            json_data = URI.open(source[:url], 'User-Agent' => 'Mozilla/5.0').read
            data = JSON.parse(json_data)
            
            if data['data'] && data['data']['children']
              data['data']['children'].first(max_results).each do |post|
                post_data = post['data']
                result = {
                  source: "Reddit r/conspiracy",
                  title: post_data['title'],
                  url: "https://reddit.com#{post_data['permalink']}",
                  category: "Foro",
                  upvotes: post_data['ups'],
                  comments: post_data['num_comments']
                }
                
                if post_data['selftext']
                  result[:snippet] = post_data['selftext'][0..200] + "..."
                end
                
                results << result
              end
            end
            
          when /Wikipedia/
            json_data = URI.open(source[:url]).read
            data = JSON.parse(json_data)
            
            if data['query'] && data['query']['search']
              data['query']['search'].first(max_results).each do |article|
                results << {
                  source: "Wikipedia",
                  title: article['title'],
                  url: "https://es.wikipedia.org/wiki/#{URI.encode_www_form_component(article['title'])}",
                  snippet: article['snippet'].gsub(/<[^>]*>/, ''),
                  category: "Enciclopedia"
                }
              end
            end
          end
          
          sleep(0.5) # Respeta los rate limits
          
        rescue => e
          results << {
            source: source[:name],
            error: "Error al acceder: #{e.message}",
            status: "fallido"
          }
        end
      end
      
      {
        topic: topic,
        total_results: results.size,
        results: results.first(max_results * 2), # Un poco más de resultados
        timestamp: Time.now.iso8601,
        note: "Exploración de realidades paralelas completada. Busca patrones y conexiones entre los resultados."
      }
    end
  end
end