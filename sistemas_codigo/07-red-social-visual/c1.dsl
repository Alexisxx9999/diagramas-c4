workspace {

    model {
        user = person "Usuario" "Usuario que comparte fotos y videos con seguidores y etiquetas."
        visualSocialNetwork = softwareSystem "Red Social Visual" "Aplicación para compartir fotos y videos con seguidores y etiquetas."
        mediaStorage = softwareSystem "Almacenamiento Multimedia" "Servicio para guardar fotos y videos de alta calidad." "Existing System"
        cdn = softwareSystem "CDN" "Red de entrega de contenido para distribución global de multimedia." "Existing System"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para notificaciones push y email." "Existing System"
        imageProcessor = softwareSystem "Procesador de Imágenes" "Servicio para optimizar y procesar imágenes." "Existing System"

        user -> visualSocialNetwork "Comparte y consume contenido visual"
        visualSocialNetwork -> mediaStorage "Almacena multimedia"
        visualSocialNetwork -> cdn "Distribuye contenido"
        visualSocialNetwork -> notificationService "Envía notificaciones"
        visualSocialNetwork -> imageProcessor "Procesa imágenes"
    }

    views {
        systemContext visualSocialNetwork {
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
