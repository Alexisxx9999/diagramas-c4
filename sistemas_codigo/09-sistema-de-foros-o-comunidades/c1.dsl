workspace {

    model {
        user = person "Usuario" "Usuario que participa en grupos temáticos con publicaciones, comentarios y moderación."
        forumSystem = softwareSystem "Sistema de Foros o Comunidades" "Plataforma basada en grupos temáticos con publicaciones, comentarios y moderación."
        emailService = softwareSystem "Servicio de Email" "Sistema para notificaciones de respuestas y menciones." "Existing System"
        mediaStorage = softwareSystem "Almacenamiento Multimedia" "Servicio para guardar imágenes y archivos adjuntos." "Existing System"
        searchEngine = softwareSystem "Motor de Búsqueda" "Servicio para indexación y búsqueda de contenido." "Existing System"

        user -> forumSystem "Participa en comunidades y discusiones"
        forumSystem -> emailService "Envía notificaciones"
        forumSystem -> mediaStorage "Almacena archivos"
        forumSystem -> searchEngine "Indexa y busca contenido"
    }

    views {
        systemContext forumSystem {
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
