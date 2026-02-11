#!/usr/bin/env ruby
# Ejemplo básico de investigación con el Sistema de Exploración de Realidades

require 'rubyllm'

# Cargar configuración
require 'dotenv'
Dotenv.load

# Cargar herramientas y agentes
require_relative '../tools/parallel_reality_explorer'
require_relative '../tools/simple_reality_mapper'
require_relative '../agents/mystery_investigator'

class BasicInvestigationExample
  def initialize
    puts "=" * 60
    puts "SISTEMA DE EXPLORACIÓN DE REALIDADES"
    puts "Ejemplo de Investigación Básica"
    puts "=" * 60
  end

  def run_ovni_investigation
    puts "\n🔍 INVESTIGACIÓN OVNI"
    puts "Objetivo: Analizar avistamientos OVNI recientes"
    
    # Crear instancia del investigador
    investigator = MysteryInvestigator.new
    
    # Ejecutar investigación
    puts "\n📊 Ejecutando búsqueda de información..."
    response = investigator.run("Investiga los avistamientos OVNI más recientes reportados en 2024")
    
    puts "\n📄 RESULTADOS DE LA INVESTIGACIÓN:"
    puts response
    
    # Guardar resultados
    save_report("ovni_2024", response)
  end

  def run_simulation_theory_investigation
    puts "\n\n🤔 INVESTIGACIÓN: TEORÍA DE SIMULACIÓN"
    puts "Objetivo: Explorar evidencias científicas de la hipótesis de simulación"
    
    investigator = MysteryInvestigator.new
    
    puts "\n📊 Ejecutando investigación teórica..."
    response = investigator.run("Investiga la teoría de simulación y sus bases científicas")
    
    puts "\n📄 RESULTADOS DE LA INVESTIGACIÓN:"
    puts response
    
    save_report("simulation_theory", response)
  end

  def run_custom_investigation(topic)
    puts "\n\n🎯 INVESTIGACIÓN PERSONALIZADA"
    puts "Tema: #{topic}"
    
    investigator = MysteryInvestigator.new
    
    puts "\n📊 Ejecutando investigación..."
    response = investigator.run("Investiga sobre #{topic}")
    
    puts "\n📄 RESULTADOS:"
    puts response
    
    save_report(topic.downcase.gsub(/\s+/, '_'), response)
  end

  private

  def save_report(filename, content)
    timestamp = Time.now.strftime("%Y%m%d_%H%M%S")
    report_path = "../reports/#{filename}_#{timestamp}.txt"
    
    File.write(report_path, content)
    puts "\n💾 Reporte guardado en: #{report_path}"
  end
end

# Ejecutar ejemplos
if __FILE__ == $0
  example = BasicInvestigationExample.new
  
  # Ejecutar investigaciones predefinidas
  example.run_ovni_investigation
  example.run_simulation_theory_investigation
  
  # Ejemplo de investigación personalizada
  if ARGV.any?
    example.run_custom_investigation(ARGV.join(' '))
  else
    puts "\n\n💡 Para ejecutar una investigación personalizada:"
    puts "  ruby basic_investigation.rb \"tu tema de investigación\""
    puts "\nEjemplos:"
    puts "  ruby basic_investigation.rb \"viajes en el tiempo\""
    puts "  ruby basic_investigation.rb \"conspiraciones gubernamentales\""
    puts "  ruby basic_investigation.rb \"fenómenos paranormales\""
  end
  
  puts "\n" + "=" * 60
  puts "✅ EJECUCIÓN COMPLETADA"
  puts "=" * 60
end