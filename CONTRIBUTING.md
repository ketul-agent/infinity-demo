# Guía de Contribución

¡Gracias por tu interés en contribuir al Sistema de Exploración de Realidades! Este es un proyecto educativo sobre sistemas autónomos de IA y apreciamos todas las contribuciones.

## Cómo Contribuir

### 1. Reportar Problemas
- Usa el sistema de issues de GitHub
- Describe el problema claramente
- Incluye pasos para reproducirlo
- Especifica tu entorno (Ruby versión, sistema operativo)

### 2. Sugerir Mejoras
- Propón nuevas características en issues
- Explica el beneficio de la mejora
- Si es posible, sugiere una implementación

### 3. Enviar Pull Requests
1. Fork el repositorio
2. Crea una rama para tu feature (`git checkout -b feature/amazing-feature`)
3. Commit tus cambios (`git commit -m 'Add amazing feature'`)
4. Push a la rama (`git push origin feature/amazing-feature`)
5. Abre un Pull Request

## Estándares de Código

### Ruby
- Sigue el estilo de Ruby community
- Usa `rubocop` para mantener consistencia
- Documenta métodos complejos con YARD

### Agentes de IA
- Mantén instrucciones claras y concisas
- Especifica herramientas necesarias
- Incluye ejemplos de uso

### Herramientas
- Documenta todos los parámetros
- Maneja errores apropiadamente
- Respeta rate limits de APIs

## Áreas de Contribución

### Prioridad Alta
1. **Mejoras de seguridad** en herramientas web
2. **Documentación** más detallada
3. **Tests** para agentes y herramientas

### Prioridad Media
4. **Nuevas fuentes de datos** para investigaciones
5. **Mejoras en UI/UX** de ejemplos
6. **Traducciones** a otros idiomas

### Prioridad Baja
7. **Agentes especializados** adicionales
8. **Integraciones** con otras APIs
9. **Visualizaciones** avanzadas

## Directrices Éticas

### Lo que SÍ aceptamos
- Mejoras en transparencia del sistema
- Herramientas para verificación de información
- Características que promueven pensamiento crítico
- Documentación educativa

### Lo que NO aceptamos
- Herramientas para engañar o manipular
- Integraciones con APIs no éticas
- Código que promueve desinformación
- Características que violan privacidad

## Proceso de Revisión

1. **Revisión inicial** (24-48 horas)
   - Verificación de estándares de código
   - Revisión de consideraciones éticas
   - Pruebas básicas

2. **Pruebas** (2-3 días)
   - Ejecución de tests existentes
   - Pruebas de integración
   - Verificación de rendimiento

3. **Aprobación** (1-2 días)
   - Revisión por maintainers
   - Merge a rama principal
   - Release notes

## Configuración del Entorno de Desarrollo

```bash
# Clonar repositorio
git clone https://github.com/tu-usuario/infinity-demo.git
cd infinity-demo

# Instalar dependencias
bundle install

# Configurar variables de entorno
cp .env.example .env
# Editar .env con tus API keys

# Ejecutar tests
bundle exec rspec

# Ejecutar linter
bundle exec rubocop
```

## Comunicación

- **Issues:** Para reportar problemas y sugerir features
- **Discusiones:** Para preguntas y debates
- **Pull Requests:** Para contribuciones de código

## Reconocimiento

Todas las contribuciones serán reconocidas en:
- Archivo CONTRIBUTORS.md
- Release notes
- Documentación del proyecto

---

**Gracias por ayudar a construir un sistema de IA más transparente y educativo!**