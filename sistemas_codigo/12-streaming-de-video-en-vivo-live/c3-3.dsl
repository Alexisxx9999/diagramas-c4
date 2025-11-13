workspace {

    model {
        cdn = softwareSystem "CDN" "Red de entrega de contenido para distribución de streams en vivo." "External"
        chatService = softwareSystem "Servicio de Chat" "Sistema para mensajes en tiempo real durante streams." "External"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para donaciones y suscripciones." "External"
        
        liveStreaming = softwareSystem "Streaming de Video en Vivo (Live)" "Aplicación para transmisiones en tiempo real con interacción de espectadores." {
            webApp = container "Aplicación Web" "Interfaz web para ver streams." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para streaming." "React Native" "Mobile App"
            streamingApp = container "Aplicación de Streaming" "Herramientas para streamers." "Electron" {
                streamEncoder = component "Codificador de Stream" "Codifica video y audio para transmisión." "FFmpeg Component"
                streamControls = component "Controles de Stream" "Panel para iniciar, pausar y configurar stream." "Electron Component"
                analyticsOverlay = component "Superposición de Analytics" "Muestra espectadores, likes y donaciones en tiempo real." "Electron Component"
                chatMonitor = component "Monitor de Chat" "Permite moderar mensajes durante stream." "Electron Component"
            }
            api = container "API de Streaming" "Maneja streams, chat y interacciones." "Node.js"
            database = container "Base de Datos" "Almacena usuarios, streams y chats." "PostgreSQL" "Database"
        }
        
        webApp -> api "Solicitudes"
        mobileApp -> api "Solicitudes"
        streamingApp -> api "Envía stream"
        streamEncoder -> api "Envía stream"
        streamControls -> api "Configura stream"
        analyticsOverlay -> api "Obtiene datos"
        chatMonitor -> api "Modera mensajes"
        api -> database "Lee/escribe datos"
        api -> cdn "Entrega stream"
        api -> chatService "Gestiona chat"
        api -> paymentGateway "Procesa donaciones"
    }

    views {
        component streamingApp {
            include *
            include cdn
            include chatService
            include paymentGateway
            include webApp
            include mobileApp
            include database
            exclude liveStreaming
            autoLayout tb
        }
        
        styles {
            element "Software System" {
                background #1168bd
                color #ffffff
            }
            element "External" {
                background #999999
                color #ffffff
            }
            element "Container" {
                background #438dd5
                color #ffffff
                border dashed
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
            element "Database" {
                shape cylinder
                background #438dd5
                color #ffffff
            }
            element "Component" {
                background #85bbf0
                color #000000
            }
        }
    }

}