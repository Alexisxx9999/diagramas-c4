workspace {

    model {
        user = person "Usuario" "Usuario que ve o realiza transmisiones en tiempo real con interacción."
        liveStreaming = softwareSystem "Streaming de Video en Vivo (Live)" "Aplicación para transmisiones en tiempo real con interacción de espectadores."
        cdn = softwareSystem "CDN" "Red de entrega de contenido para distribución de streams en vivo." "Existing System"
        chatService = softwareSystem "Servicio de Chat" "Sistema para mensajes en tiempo real durante streams." "Existing System"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para donaciones y suscripciones." "Existing System"

        user -> liveStreaming "Ve o transmite streams en vivo"
        liveStreaming -> cdn "Entrega streams"
        liveStreaming -> chatService "Gestiona chat en vivo"
        liveStreaming -> paymentGateway "Procesa donaciones"
    }

    views {
        systemContext liveStreaming {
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
