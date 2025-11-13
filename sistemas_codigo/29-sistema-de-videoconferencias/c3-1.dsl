workspace {

    model {
        videoService = softwareSystem "Servicio de Video" "Sistema para transmisión de video." "External"
        audioService = softwareSystem "Servicio de Audio" "Sistema para transmisión de audio." "External"
        chatService = softwareSystem "Servicio de Chat" "Sistema para mensajería en reuniones." "External"

        videoConferencing = softwareSystem "Sistema de Videoconferencias" "Plataforma para reuniones virtuales con video, audio y chat." {
            webApp = container "Aplicación Web" "Interfaz web para reuniones." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para video llamadas." "React Native" "Mobile App"
            api = container "API de Videoconferencias" "Maneja reuniones y participantes." "Node.js" {
                meetingController = component "Controlador de Reuniones" "Gestiona creación y unión a reuniones." "Controller"
                participantController = component "Controlador de Participantes" "Maneja usuarios en reuniones." "Controller"
                mediaController = component "Controlador de Medios" "Coordina video y audio." "Controller"
                chatController = component "Controlador de Chat" "Maneja mensajes en reuniones." "Controller"
            }
            database = container "Base de Datos" "Almacena reuniones y usuarios." "PostgreSQL" "Database"
        }

        webApp -> api "Inicia reuniones"
        mobileApp -> api "Inicia reuniones"
        webApp -> meetingController "Crea reuniones"
        webApp -> participantController "Gestiona participantes"
        webApp -> mediaController "Transmite medios"
        webApp -> chatController "Envía mensajes"
        mobileApp -> meetingController "Crea reuniones"
        mobileApp -> participantController "Gestiona participantes"
        mobileApp -> mediaController "Transmite medios"
        mobileApp -> chatController "Envía mensajes"
        webApp -> videoService "Transmite video"
        webApp -> audioService "Transmite audio"
        webApp -> chatService "Facilita chat"
        mobileApp -> videoService "Transmite video"
        mobileApp -> audioService "Transmite audio"
        mobileApp -> chatService "Facilita chat"
        meetingController -> database "Guarda reuniones"
        participantController -> database "Lee participantes"
        mediaController -> videoService "Coordina video"
        mediaController -> audioService "Coordina audio"
        chatController -> chatService "Envía mensajes"
    }

    views {
        component api {
            include *
            include videoService
            include audioService
            include chatService
            include webApp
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