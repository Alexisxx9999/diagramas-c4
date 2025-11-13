workspace {

    model {
        user = person "Usuario" "Usuario que publica artículos o lee y comenta contenido."
        bloggingPlatform = softwareSystem "Plataforma de Publicación o Blogs" "Espacio donde autores publican artículos y los lectores se suscriben o comentan."
        emailService = softwareSystem "Servicio de Email" "Sistema para newsletters y notificaciones." "Existing System"
        mediaStorage = softwareSystem "Almacenamiento Multimedia" "Servicio para guardar imágenes y archivos." "Existing System"
        analyticsService = softwareSystem "Servicio de Analytics" "Sistema para métricas de lectura y engagement." "Existing System"

        user -> bloggingPlatform "Publica, lee y comenta artículos"
        bloggingPlatform -> emailService "Envía newsletters"
        bloggingPlatform -> mediaStorage "Almacena multimedia"
        bloggingPlatform -> analyticsService "Recopila métricas"
    }

    views {
        systemContext bloggingPlatform {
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
