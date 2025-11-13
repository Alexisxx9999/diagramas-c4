workspace {

    model {
        user = person "Usuario" "Usuario que reproduce series o películas bajo demanda con perfiles y recomendaciones."
        vodStreaming = softwareSystem "Streaming de Video on-demand (VOD)" "Plataforma de reproducción de series o películas bajo demanda con perfiles y recomendaciones."
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar suscripciones y pagos." "Existing System"
        cdn = softwareSystem "CDN" "Red de entrega de contenido para distribución global de video." "Existing System"
        recommendationEngine = softwareSystem "Motor de Recomendaciones" "Servicio para generar sugerencias personalizadas." "Existing System"

        user -> vodStreaming "Ve contenido bajo demanda"
        vodStreaming -> paymentGateway "Procesa pagos"
        vodStreaming -> cdn "Entrega video"
        vodStreaming -> recommendationEngine "Genera recomendaciones"
    }

    views {
        systemContext vodStreaming {
            include *
            autoLayout lr
        }

        styles {
            element "Software System" {
                background #1168bd
                color #ffffff
            }
            element "Person" {
                shape person
                background #08427b
                color #ffffff
            }
            element "Existing System" {
                background #999999
                color #ffffff
            }
        }
    }

}
