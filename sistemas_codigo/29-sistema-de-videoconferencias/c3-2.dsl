workspace {

    model {
        videoService = softwareSystem "Servicio de Video" "Sistema para transmisión de video." "External"
        audioService = softwareSystem "Servicio de Audio" "Sistema para transmisión de audio." "External"
        chatService = softwareSystem "Servicio de Chat" "Sistema para mensajería en reuniones." "External"

        videoConferencing = softwareSystem "Sistema de Videoconferencias" "Plataforma para reuniones virtuales con video, audio y chat." {
            webApp = container "Aplicación Web" "Interfaz web para reuniones." "React" "Web Browser" {
                meetingRoom = component "Sala de Reuniones" "Interfaz principal de la reunión." "React Component"
                videoStream = component "Transmisión de Video" "Muestra video de participantes." "React Component"
                audioControls = component "Controles de Audio" "Gestiona micrófono y altavoz." "React Component"
                chatWindow = component "Ventana de Chat" "Muestra mensajes de la reunión." "React Component"
            }
            mobileApp = container "Aplicación Móvil" "App móvil para video llamadas." "React Native" "Mobile App"
            api = container "API de Videoconferencias" "Maneja reuniones y participantes." "Node.js"
            database = container "Base de Datos" "Almacena reuniones y usuarios." "PostgreSQL" "Database"
        }

        webApp -> api "Inicia reuniones"
        meetingRoom -> api "Une a reunión"
        videoStream -> api "Transmite video"
        audioControls -> api "Controla audio"
        chatWindow -> api "Envía mensajes"
        mobileApp -> api "Inicia reuniones"
        api -> database "Lee/escribe datos"
        api -> videoService "Transmite video"
        api -> audioService "Transmite audio"
        api -> chatService "Facilita chat"
    }

    views {
        component webApp {
            include *
            include videoService
            include audioService
            include chatService
            include mobileApp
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