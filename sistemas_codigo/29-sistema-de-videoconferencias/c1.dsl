workspace {

    model {
        user = person "Usuario" "Participante en reuniones."

        videoConferencing = softwareSystem "Sistema de Videoconferencias" "Plataforma para reuniones virtuales con video, audio y chat."

        videoService = softwareSystem "Servicio de Video" "Sistema para transmisión de video." "External"
        audioService = softwareSystem "Servicio de Audio" "Sistema para transmisión de audio." "External"
        chatService = softwareSystem "Servicio de Chat" "Sistema para mensajería en reuniones." "External"

        user -> videoConferencing "Participa en reuniones"
        videoConferencing -> videoService "Transmite video"
        videoConferencing -> audioService "Transmite audio"
        videoConferencing -> chatService "Facilita chat"
    }

    views {
        systemContext videoConferencing {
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
            }
            element "External" {
                background #999999
                color #ffffff
            }
        }
    }

}