workspace {

    model {
        cdn = softwareSystem "CDN" "Red de entrega de contenido para distribución de streams en vivo." "External"
        chatService = softwareSystem "Servicio de Chat" "Sistema para mensajes en tiempo real durante streams." "External"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para donaciones y suscripciones." "External"
        
        liveStreaming = softwareSystem "Streaming de Video en Vivo (Live)" "Aplicación para transmisiones en tiempo real con interacción de espectadores." {
            webApp = container "Aplicación Web" "Interfaz web para ver streams." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para streaming." "React Native" {
                livePlayer = component "Reproductor en Vivo" "Componente para reproducción de streams en tiempo real." "React Native Component"
                chatInterface = component "Interfaz de Chat" "Permite enviar mensajes durante streams." "React Native Component"
                donationPanel = component "Panel de Donaciones" "Permite enviar donaciones a streamers." "React Native Component"
                streamBrowser = component "Navegador de Streams" "Muestra lista de streams disponibles." "React Native Component"
            }
            streamingApp = container "Aplicación de Streaming" "Herramientas para streamers." "Electron" "Desktop App"
            api = container "API de Streaming" "Maneja streams, chat y interacciones." "Node.js"
            database = container "Base de Datos" "Almacena usuarios, streams y chats." "PostgreSQL" "Database"
        }
        
        webApp -> api "Solicitudes"
        mobileApp -> api "Envía solicitudes"
        streamingApp -> api "Envía stream"
        livePlayer -> api "Solicita stream"
        chatInterface -> api "Envía mensaje"
        donationPanel -> api "Procesa donación"
        streamBrowser -> api "Lista streams"
        api -> database "Lee/escribe datos"
        api -> cdn "Entrega stream"
        api -> chatService "Gestiona chat"
        api -> paymentGateway "Procesa donaciones"
    }

    views {
        component mobileApp {
            include *
            include cdn
            include chatService
            include paymentGateway
            include webApp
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