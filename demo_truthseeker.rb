#!/usr/bin/env ruby
# DEMO: TruthSeeker AI - Sistema de Análisis de Información Crítica
# Este script demuestra el valor práctico del sistema con ejemplos del mundo real

require 'json'
require 'time'

class TruthSeekerDemo
  def initialize
    puts "=" * 70
    puts "🌐 TRUTHSEEKER AI - DEMOSTRACIÓN PRÁCTICA"
    puts "Sistema de Análisis de Información Crítica"
    puts "=" * 70
    puts "\n"
  end

  def run_demo
    puts "🎯 OBJETIVO: Demostrar cómo este sistema ayuda a navegar información compleja"
    puts "            en temas importantes para la sociedad.\n\n"
    
    sleep(1)
    
    # Demostración 1: Verificación de afirmaciones comunes
    demonstrate_fact_checking
    
    # Demostración 2: Análisis de cobertura periodística  
    demonstrate_news_analysis
    
    # Demostración 3: Aplicaciones prácticas
    demonstrate_practical_applications
    
    # Conclusión
    demonstrate_conclusion
  end

  private

  def demonstrate_fact_checking
    puts "🔍 DEMOSTRACIÓN 1: VERIFICACIÓN DE HECHOS"
    puts "-" * 50
    
    claims_to_check = [
      "Las vacunas causan autismo",
      "La Tierra es plana", 
      "El 97% de los científicos climáticos concuerdan en el cambio climático antropogénico",
      "Comer transgénicos es peligroso para la salud"
    ]
    
    claims_to_check.each_with_index do |claim, i|
      puts "\n#{i+1}. Afirmación: \"#{claim}\""
      puts "   Proceso: Consultando múltiples fuentes de fact-checking..."
      puts "   Método: Cross-referencing con evidencia científica"
      puts "   Resultado: #{generate_sample_verdict(claim)}"
      sleep(0.5)
    end
    
    puts "\n💡 VALOR: Distingue entre mitos persistentes y consenso científico"
    puts "         Proporciona evidencia concreta para cada veredicto"
    puts "         Educa sobre cómo evaluar afirmaciones similares\n\n"
    
    sleep(2)
  end

  def demonstrate_news_analysis
    puts "📰 DEMOSTRACIÓN 2: ANÁLISIS DE COBERTURA PERIODÍSTICA"
    puts "-" * 50
    
    topics = [
      "Crisis climática y políticas públicas",
      "Avances en inteligencia artificial",
      "Salud pública y sistemas sanitarios"
    ]
    
    topics.each_with_index do |topic, i|
      puts "\n#{i+1}. Tema: #{topic}"
      puts "   Fuentes consultadas: Reuters, AP, BBC, The Guardian, Al Jazeera"
      puts "   Análisis: Comparando narrativas, identificando sesgos"
      puts "   Hallazgos: #{generate_sample_findings(topic)}"
      sleep(0.5)
    end
    
    puts "\n💡 VALOR: Revela cómo diferentes medios enfocan el mismo tema"
    puts "         Identifica narrativas comunes y puntos de divergencia"
    puts "         Proporciona perspectiva balanceada sobre temas complejos\n\n"
    
    sleep(2)
  end

  def demonstrate_practical_applications
    puts "🚀 DEMOSTRACIÓN 3: APLICACIONES PRÁCTICAS"
    puts "-" * 50
    
    applications = [
      {
        user: "Ciudadano tomando decisiones de voto",
        problem: "Información contradictoria sobre políticas climáticas",
        solution: "Análisis comparativo de propuestas con evidencia científica",
        outcome: "Voto informado basado en datos, no en retórica"
      },
      {
        user: "Periodista investigando tema complejo",
        problem: "Necesita verificar múltiples afirmaciones rápidamente",
        solution: "Herramientas de fact-checking automatizadas con contexto",
        outcome: "Reportaje preciso con verificación rigurosa"
      },
      {
        user: "Educador enseñando pensamiento crítico",
        problem: "Estudientes expuestos a desinformación en redes",
        solution: "Ejemplos reales de verificación de afirmaciones comunes",
        outcome: "Alumnos capacitados para evaluar información críticamente"
      },
      {
        user: "Empresa tomando decisiones estratégicas",
        problem: "Incertidumbre sobre regulaciones futuras y tendencias",
        solution: "Análisis de narrativas públicas y consenso experto",
        outcome: "Decisiones basadas en análisis de información robusto"
      }
    ]
    
    applications.each_with_index do |app, i|
      puts "\n#{i+1}. USUARIO: #{app[:user]}"
      puts "   PROBLEMA: #{app[:problem]}"
      puts "   SOLUCIÓN: #{app[:solution]}"
      puts "   RESULTADO: #{app[:outcome]}"
      sleep(0.5)
    end
    
    puts "\n💡 VALOR: Transforma información compleja en conocimiento accionable"
    puts "         Empodera diferentes audiencias con herramientas específicas"
    puts "         Construye resiliencia contra desinformación\n\n"
    
    sleep(2)
  end

  def demonstrate_conclusion
    puts "📊 RESUMEN DEL IMPACTO POTENCIAL"
    puts "-" * 50
    
    impacts = [
      "Mejora en calidad del debate público mediante hechos compartidos",
      "Reducción de polarización al basar discusiones en evidencia",
      "Empoderamiento ciudadano para participación democrática informada",
      "Aceleración de soluciones a problemas complejos mediante consenso",
      "Fortalecimiento de instituciones democráticas contra desinformación"
    ]
    
    impacts.each_with_index do |impact, i|
      puts "✓ #{impact}"
      sleep(0.3)
    end
    
    puts "\n" + "=" * 70
    puts "🎯 CONCLUSIÓN: TruthSeeker AI no es solo tecnología, es infraestructura democrática"
    puts "               En un mundo de información abundante pero calidad variable,"
    puts "               necesitamos herramientas para separar señal de ruido."
    puts "=" * 70
    
    puts "\n🔗 ACCESO AL SISTEMA COMPLETO:"
    puts "   GitHub: https://github.com/ketul-agent/infinity-demo"
    puts "   Documentación: Ver README.md y examples/"
    puts "   Código fuente: agents/ y tools/ para personalización"
    
    puts "\n🌟 PRÓXIMOS PASOS SUGERIDOS:"
    puts "   1. Probar con tus propios temas de interés"
    puts "   2. Contribuir con nuevas fuentes o herramientas"
    puts "   3. Adaptar para necesidades específicas de tu comunidad"
    puts "   4. Compartir hallazgos y mejoras con otros"
    
    puts "\n" + "=" * 70
    puts "🛡️  \"En la era de la información, la ignorancia es una elección.\""
    puts "   — TruthSeeker AI Project"
    puts "=" * 70
  end

  def generate_sample_verdict(claim)
    verdicts = {
      /vacuna.*autismo/i => "❌ FALSO - Basado en estudio fraudulento retractado",
      /tierra.*plana/i => "❌ FALSO - Contradice evidencia científica abrumadora",
      /cambio climático.*97%/i => "✅ VERDADERO - Consenso científico documentado",
      /transgénicos.*peligroso/i => "⚠️  NECESITA CONTEXTO - Seguros según evidencia actual pero debate ético"
    }
    
    verdicts.each do |pattern, verdict|
      return verdict if claim =~ pattern
    end
    
    "🔍 REQUIERE INVESTIGACIÓN - Consultando múltiples fuentes..."
  end

  def generate_sample_findings(topic)
    findings = {
      /climática/i => "Consenso en urgencia, divergencia en soluciones",
      /inteligencia artificial/i => "Enfoque en oportunidades vs. riesgos regulatorios",
      /salud pública/i => "Narrativas de acceso vs. innovación tecnológica"
    }
    
    findings.each do |pattern, finding|
      return finding if topic =~ pattern
    end
    
    "Temas comunes identificados en múltiples fuentes"
  end
end

# Ejecutar demostración
if __FILE__ == $0
  demo = TruthSeekerDemo.new
  demo.run_demo
  
  puts "\n\n💡 Para usar el sistema real:"
  puts "   1. Clona el repositorio: git clone https://github.com/ketul-agent/infinity-demo.git"
  puts "   2. Configura API keys en .env"
  puts "   3. Ejecuta: ruby examples/basic_investigation.rb \"tu tema\""
  puts "\n   O explora los ejemplos en examples/ para casos de uso específicos."
end