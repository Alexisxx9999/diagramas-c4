workspace {

    model {
        user = person "Usuario" "Usuario que escucha música con listas, artistas y recomendaciones personalizadas."
        musicStreaming = softwareSystem "Streaming de Música" "Servicio de audio digital con listas, artistas y recomendaciones personalizadas."
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar suscripciones premium." "Existing System"
        cdn = softwareSystem "CDN" "Red de entrega de contenido para distribución de audio." "Existing System"
        recommendationEngine = softwareSystem "Motor de Recomendaciones" "Servicio para generar playlists personalizadas." "Existing System"

        user -> musicStreaming "Escucha música"
        musicStreaming -> paymentGateway "Procesa pagos"
        musicStreaming -> cdn "Entrega audio"
        musicStreaming -> recommendationEngine "Genera recomendaciones"
    }

    views {
        systemContext musicStreaming {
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
