workspace {

    model {
        viewer = person "Espectador" "Usuario que ve transmisiones en tiempo real con interacción de espectadores."
        streamer = person "Streamer" "Usuario que realiza transmisiones en tiempo real."
        liveStreaming = softwareSystem "Streaming de Video en Vivo (Live)" "Aplicación para transmisiones en tiempo real con interacción de espectadores." {
            webApp = container "Aplicación Web" "Interfaz web para ver streams." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para streaming." "React Native" "Mobile App"
            streamingApp = container "Aplicación de Streaming" "Herramientas para streamers." "Electron" "Desktop App"
            api = container "API de Streaming" "Maneja streams, chat y interacciones." "Node.js" "Container"
            database = container "Base de Datos" "Almacena usuarios, streams y chats." "PostgreSQL" "Database"
        }
        cdn = softwareSystem "CDN" "Red de entrega de contenido para distribución de streams en vivo." "External"
        chatService = softwareSystem "Servicio de Chat" "Sistema para mensajes en tiempo real durante streams." "External"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para donaciones y suscripciones." "External"

        viewer -> webApp "Ve streams"
        viewer -> mobileApp "Streaming móvil"
        streamer -> streamingApp "Transmite"
        webApp -> api "Solicitudes"
        mobileApp -> api "Solicitudes"
        streamingApp -> api "Envía stream"
        api -> database "Lee/escribe datos"
        api -> cdn "Entrega stream"
        api -> chatService "Gestiona chat"
        api -> paymentGateway "Procesa donaciones"
    }

    views {
        container liveStreaming {
            include *
            autoLayout lr
        }

        styles {
            element "Person" {
                shape person
                background #08427b
                color #ffffff
            }
            element "Software System" {
                background #1168bd
                color #ffffff
                border dashed
            }
            element "External" {
                background #999999
                color #ffffff
            }
            element "Container" {
                background #438dd5
                color #ffffff
            }
            element "Web Browser" {
                shape WebBrowser
                background #438dd5
                color #ffffff
            }
            element "Mobile App" {
                shape mobiledevicelandscape
                background #438dd5
                color #ffffff
            }
            element "Desktop App" {
                shape cylinder
                background #438dd5
                color #ffffff
            }
            element "API" {
                background #438dd5
                color #ffffff
            }
            element "Database" {
                shape cylinder
                background #438dd5
                color #ffffff
            }
        }
    }

}