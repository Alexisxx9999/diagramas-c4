workspace {

    model {
        user = person "Usuario" "Participante en reuniones virtuales."

        videoConferencing = softwareSystem "Sistema de Videoconferencias" "Plataforma para reuniones virtuales con video, audio y chat." {
            webApp = container "Aplicación Web" "Interfaz web para reuniones." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para video llamadas." "React Native" "Mobile App"
            api = container "API de Videoconferencias" "Maneja reuniones y participantes." "Node.js" "Container"
            database = container "Base de Datos" "Almacena reuniones y usuarios." "PostgreSQL" "Database"
        }

        videoService = softwareSystem "Servicio de Video" "Sistema para transmisión de video." "External"
        audioService = softwareSystem "Servicio de Audio" "Sistema para transmisión de audio." "External"
        chatService = softwareSystem "Servicio de Chat" "Sistema para mensajería en reuniones." "External"

        user -> webApp "Participa en reuniones"
        user -> mobileApp "Acceso móvil"
        webApp -> api "Inicia reuniones"
        mobileApp -> api "Inicia reuniones"
        api -> database "Lee/escribe datos"
        api -> videoService "Transmite video"
        api -> audioService "Transmite audio"
        api -> chatService "Facilita chat"
    }

    views {
        container videoConferencing {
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