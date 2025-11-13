workspace {

    model {
        videoService = softwareSystem "Servicio de Video" "Sistema para transmisión de video." "External"
        audioService = softwareSystem "Servicio de Audio" "Sistema para transmisión de audio." "External"
        chatService = softwareSystem "Servicio de Chat" "Sistema para mensajería en reuniones." "External"

        videoConferencing = softwareSystem "Sistema de Videoconferencias" "Plataforma para reuniones virtuales con video, audio y chat." {
            webApp = container "Aplicación Web" "Interfaz web para reuniones." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para video llamadas." "React Native" "Mobile App" {
                mobileMeeting = component "Reunión Móvil" "Interfaz de reunión en móvil." "React Native Component"
                cameraView = component "Vista de Cámara" "Muestra video desde móvil." "React Native Component"
                micControl = component "Control de Micrófono" "Activa/desactiva audio." "React Native Component"
                chatBubble = component "Burbuja de Chat" "Mensajes emergentes." "React Native Component"
            }
            api = container "API de Videoconferencias" "Maneja reuniones y participantes." "Node.js"
            database = container "Base de Datos" "Almacena reuniones y usuarios." "PostgreSQL" "Database"
        }

        webApp -> api "Inicia reuniones"
        mobileApp -> api "Inicia reuniones"
        mobileMeeting -> api "Une a reunión"
        cameraView -> api "Transmite video"
        micControl -> api "Controla audio"
        chatBubble -> api "Envía mensajes"
        api -> database "Lee/escribe datos"
        api -> videoService "Transmite video"
        api -> audioService "Transmite audio"
        api -> chatService "Facilita chat"
    }

    views {
        component mobileApp {
            include *
            include videoService
            include audioService
            include chatService
            include webApp
            include database
            exclude videoConferencing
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