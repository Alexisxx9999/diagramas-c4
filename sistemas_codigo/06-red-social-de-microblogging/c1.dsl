workspace {

    model {
        user = person "Usuario" "Usuario que publica mensajes cortos, sigue a otros y reacciona a contenidos."
        microbloggingPlatform = softwareSystem "Red Social de Microblogging" "Red para publicar mensajes cortos, seguir a otros usuarios y reaccionar a contenidos."
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para enviar notificaciones push y email." "Existing System"
        mediaStorage = softwareSystem "Almacenamiento Multimedia" "Servicio para guardar imágenes y videos adjuntos." "Existing System"
        cache = softwareSystem "Sistema de Cache" "Almacena datos temporales para rendimiento." "Existing System"

        user -> microbloggingPlatform "Publica, sigue y reacciona"
        microbloggingPlatform -> notificationService "Envía notificaciones"
        microbloggingPlatform -> mediaStorage "Almacena multimedia"
        microbloggingPlatform -> cache "Cache de datos"
    }

    views {
        systemContext microbloggingPlatform {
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
