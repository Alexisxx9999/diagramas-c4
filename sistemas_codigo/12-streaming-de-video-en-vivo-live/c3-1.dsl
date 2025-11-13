workspace {

    model {
        cdn = softwareSystem "CDN" "Red de entrega de contenido para distribución de streams en vivo." "External"
        chatService = softwareSystem "Servicio de Chat" "Sistema para mensajes en tiempo real durante streams." "External"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para donaciones y suscripciones." "External"
        
        liveStreaming = softwareSystem "Streaming de Video en Vivo (Live)" "Aplicación para transmisiones en tiempo real con interacción de espectadores." {
            webApp = container "Aplicación Web" "Interfaz web para ver streams." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para streaming." "React Native" "Mobile App"
            streamingApp = container "Aplicación de Streaming" "Herramientas para streamers." "Electron" "Desktop App"
            api = container "API de Streaming" "Maneja streams, chat y interacciones." "Node.js" {
                streamController = component "Controlador de Streams" "Gestiona transmisión y recepción de video en vivo." "Controller"
                chatController = component "Controlador de Chat" "Maneja mensajes en tiempo real." "Controller"
                interactionController = component "Controlador de Interacciones" "Gestiona likes, shares y donaciones." "Controller"
                userController = component "Controlador de Usuarios" "Maneja perfiles y autenticación." "Controller"
                analyticsController = component "Controlador de Analytics" "Recopila métricas de streams." "Controller"
            }
            database = container "Base de Datos" "Almacena usuarios, streams y chats." "PostgreSQL" "Database"
        }
        
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        streamingApp -> api "Envía solicitudes"
        webApp -> streamController "Ve streams"
        webApp -> chatController "Chatea"
        webApp -> interactionController "Interactúa"
        webApp -> userController "Gestiona perfil"
        webApp -> analyticsController "Ve métricas"
        mobileApp -> streamController "Ve streams"
        mobileApp -> chatController "Chatea"
        mobileApp -> interactionController "Interactúa"
        mobileApp -> userController "Gestiona perfil"
        mobileApp -> analyticsController "Ve métricas"
        streamingApp -> streamController "Transmite"
        streamingApp -> chatController "Modera chat"
        streamingApp -> interactionController "Gestiona interacciones"
        streamingApp -> userController "Gestiona perfil"
        streamingApp -> analyticsController "Ve métricas"
        streamController -> cdn "Entrega stream"
        chatController -> chatService "Gestiona chat"
        interactionController -> database "Guarda interacciones"
        interactionController -> paymentGateway "Procesa donaciones"
        userController -> database "Lee/escribe usuarios"
        analyticsController -> database "Guarda métricas"
    }

    views {
        component api {
            include *
            include cdn
            include chatService
            include paymentGateway
            include webApp
            include mobileApp
            include streamingApp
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
            element "Desktop App" {
                shape WebBrowser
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