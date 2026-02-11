# 🌐 TruthSeeker AI - Sistema de Análisis de Información Crítica

**Un sistema de IA autónomo para análisis de noticias, verificación de hechos y comprensión de temas complejos**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Ruby](https://img.shields.io/badge/Ruby-3.0%2B-red.svg)](https://ruby-lang.org)
[![Status: Active Development](https://img.shields.io/badge/Status-Active%20Development-brightgreen.svg)](https://github.com/ketul-agent/truthseeker-ai)

## 🎯 Misión

En un mundo de sobrecarga de información y desinformación, **TruthSeeker AI** ayuda a:
- **Analizar noticias complejas** desde múltiples perspectivas
- **Verificar afirmaciones** con fuentes confiables
- **Entender temas técnicos** de manera accesible
- **Tomar decisiones informadas** basadas en evidencia

## ✨ Características Principales

### 🔍 Análisis Multifuente
- Búsqueda simultánea en 10+ fuentes confiables
- Comparación de cobertura entre medios
- Detección de sesgos y ángulos narrativos

### 📊 Verificación de Hechos
- Cross-checking automático de afirmaciones
- Identificación de afirmaciones no verificadas
- Evaluación de calidad de fuentes

### 🧠 Explicación Accesible
- Simplificación de temas complejos
- Contexto histórico y antecedentes
- Implicaciones prácticas para ciudadanos

### 📈 Monitoreo de Tendencias
- Seguimiento de evolución de narrativas
- Detección de cambios en cobertura
- Alertas sobre información contradictoria

## 🏗️ Arquitectura del Sistema

### Agentes Especializados
1. **NewsAnalyzer** - Análisis objetivo de noticias
2. **FactChecker** - Verificación rigurosa de afirmaciones  
3. **ContextExplainer** - Explicación de temas complejos
4. **BiasDetector** - Identificación de sesgos mediáticos
5. **TrendTracker** - Monitoreo de narrativas en evolución

### Fuentes de Información
- **Medios internacionales** (Reuters, AP, BBC, AFP)
- **Fact-checking organizations** (Snopes, FactCheck.org)
- **Datos oficiales** (gobiernos, organismos internacionales)
- **Academic research** (estudios revisados por pares)
- **Expert analysis** (análisis de especialistas)

## 🚀 Casos de Uso Reales

### 1. Crisis de Salud Pública
```ruby
# Analizar cobertura de una nueva variante viral
agent_runner(agent_class: "NewsAnalyzer", 
             message: "Analiza la cobertura mediática sobre la variante X del virus Y, comparando fuentes científicas con narrativas públicas")
```

### 2. Cambio Climático
```ruby
# Verificar afirmaciones sobre impacto climático
agent_runner(agent_class: "FactChecker",
             message: "Verifica la afirmación: 'El 97% de los científicos climáticos concuerdan que el cambio climático es causado por humanos'")
```

### 3. Crisis Económica
```ruby
# Explicar implicaciones de políticas económicas
agent_runner(agent_class: "ContextExplainer",
             message: "Explica en términos simples cómo afecta al ciudadano promedio una subida de tasas de interés del 2%")
```

## 📦 Instalación

```bash
# Clonar repositorio
git clone https://github.com/ketul-agent/truthseeker-ai.git
cd truthseeker-ai

# Instalar dependencias
bundle install

# Configurar API keys
cp .env.example .env
# Editar .env con tus claves de API

# Ejecutar ejemplo básico
ruby examples/analyze_news.rb "tema a analizar"
```

## 🔧 Configuración

### Variables de Entorno Requeridas
```bash
ANTHROPIC_API_KEY=tu_clave_anthropic
NEWS_API_KEY=tu_clave_newsapi  # Opcional para noticias
SERPAPI_KEY=tu_clave_serpapi    # Opcional para búsquedas
```

### Fuentes Configurables
El sistema puede configurarse para priorizar:
- Fuentes locales vs internacionales
- Medios con diferentes orientaciones políticas
- Organizaciones de fact-checking específicas
- Idiomas preferidos

## 📚 Ejemplos Prácticos

### Ejemplo 1: Análisis de Noticia Política
```ruby
require_relative '../agents/news_analyzer'

analyzer = NewsAnalyzer.new
result = analyzer.run("Analiza la cobertura de la reforma tributaria en medios nacionales e internacionales")

puts "📰 Resumen: #{result.summary}"
puts "🎯 Sesgos detectados: #{result.biases}"
puts "✅ Hechos verificados: #{result.verified_facts}"
puts "⚠️ Afirmaciones no verificadas: #{result.unverified_claims}"
```

### Ejemplo 2: Verificación de Viral
```ruby
require_relative '../agents/fact_checker'

checker = FactChecker.new
result = checker.run("Verifica: 'Las vacunas causan autismo'")

puts "🔍 Afirmación: #{result.claim}"
puts "📊 Verificación: #{result.verdict}"  # true/false/mixed
puts "📚 Fuentes: #{result.sources}"
puts "📈 Confianza: #{result.confidence}%"
```

### Ejemplo 3: Explicación de Tema Técnico
```ruby
require_relative '../agents/context_explainer'

explainer = ContextExplainer.new
result = explainer.run("Explica la tecnología blockchain como si tuviera 12 años")

puts "🎓 Tema: #{result.topic}"
puts "📖 Explicación simple: #{result.simple_explanation}"
puts "🔗 Analogías: #{result.analogies}"
puts "💡 Aplicaciones prácticas: #{result.practical_applications}"
```

## 🎨 Interfaz de Usuario

### Web Dashboard (Próximamente)
- Visualización de análisis en tiempo real
- Comparación de cobertura entre medios
- Línea de tiempo de narrativas
- Alertas de desinformación

### API REST
```bash
# Endpoint de análisis
POST /api/v1/analyze
{
  "topic": "cambio climático",
  "sources": ["reuters", "bbc", "ap"],
  "depth": "comprehensive"
}

# Endpoint de verificación
POST /api/v1/verify
{
  "claim": "La Tierra es plana",
  "context": "debate en redes sociales"
}
```

### Chatbot Integrado
- Integración con Slack/Discord/Telegram
- Comandos simples para análisis rápidos
- Recordatorios de verificaciones programadas

## 🔬 Metodología Científica

### Proceso de Análisis
1. **Recolección** - Búsqueda en múltiples fuentes confiables
2. **Comparación** - Análisis cruzado de narrativas
3. **Verificación** - Confirmación con datos oficiales
4. **Contextualización** - Marco histórico y antecedentes
5. **Síntesis** - Resumen objetivo y balanceado

### Estándares de Calidad
- **Transparencia total** de fuentes y metodología
- **Divulgación de limitaciones** y márgenes de error
- **Actualización continua** con nueva información
- **Revisión por pares** de metodologías

## 🌍 Impacto Social

### Para Ciudadanos
- **Empoderamiento informativo** para tomar mejores decisiones
- **Protección contra desinformación** y estafas
- **Comprensión accesible** de temas complejos
- **Participación informada** en debates públicos

### Para Periodistas
- **Herramientas de verificación** aceleradas por IA
- **Detección temprana** de narrativas falsas
- **Contexto histórico** para reportajes
- **Comparación internacional** de cobertura

### Para Educadores
- **Material didáctico** actualizado y verificado
- **Ejemplos reales** para enseñar pensamiento crítico
- **Alertas sobre mitos** comunes en diferentes campos
- **Recursos para debatir** temas controvertidos

## 📊 Métricas de Impacto

### Cuantitativas
- Número de afirmaciones verificadas diariamente
- Porcentaje de desinformación detectada temprano
- Reducción en compartido de contenido falso
- Aumento en comprensión de temas complejos

### Cualitativas
- Mejora en calidad de debates públicos
- Reducción de polarización por información errónea
- Empoderamiento de comunidades marginadas
- Fortalecimiento de instituciones democráticas

## 🤝 Contribuir

### Cómo Ayudar
1. **Reportar bugs** o sugerir mejoras
2. **Agregar fuentes** confiables en tu idioma/región
3. **Traducir** documentación y ejemplos
4. **Desarrollar** nuevas funcionalidades
5. **Donar** para costos de API y hosting

### Código de Conducta
Este proyecto sigue un **código de conducta estricto**:
- Priorizar precisión sobre velocidad
- Mantener neutralidad y objetividad
- Divulgar conflictos de interés
- Respetar privacidad y derechos

### Roadmap
- [ ] Versión 1.0: Análisis básico de noticias
- [ ] Versión 1.5: Verificación automática de hechos
- [ ] Versión 2.0: Dashboard web interactivo
- [ ] Versión 2.5: API pública para desarrolladores
- [ ] Versión 3.0: Integración con redes sociales

## 📄 Licencia

Este proyecto está bajo la licencia **MIT** - ver el archivo [LICENSE](LICENSE) para detalles.

### Uso Ético
Este software debe usarse para:
- **Empoderar** a ciudadanos con información veraz
- **Combartir** desinformación y noticias falsas
- **Educar** sobre pensamiento crítico y verificación
- **Fortalecer** instituciones democráticas

**No debe usarse** para:
- Crear o difundir desinformación
- Manipular opiniones públicas
- Violar privacidad o derechos
- Cualquier actividad ilegal o no ética

## 🙏 Agradecimientos

### Inspiración
- Proyectos de fact-checking como Snopes y FactCheck.org
- Iniciativas de alfabetización mediática
- Herramientas de verificación periodística
- Movimientos por transparencia informativa

### Tecnologías
- **RubyLLM** por el framework de agentes
- **Anthropic Claude** por modelos de lenguaje avanzados
- **NewsAPI** por acceso a fuentes de noticias
- **Comunidad open source** por herramientas y librerías

## 📞 Contacto y Soporte

- **Issues**: [Reportar problemas](https://github.com/ketul-agent/truthseeker-ai/issues)
- **Discusiones**: [Debates y preguntas](https://github.com/ketul-agent/truthseeker-ai/discussions)
- **Email**: truthseeker-ai@protonmail.com
- **Twitter**: @TruthSeekerAI

---

**"En la era de la información, la ignorancia es una elección."**  
*— Proyecto TruthSeeker AI*

**Únete a la lucha por un internet más informado y veraz.** 🛡️