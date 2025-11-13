workspace {

    model {
        user = person "Usuario" "Usuario que crea perfiles laborales, establece contactos y comparte contenido profesional."
        professionalNetwork = softwareSystem "Red Social Profesional" "Espacio para crear perfiles laborales, establecer contactos y compartir contenido profesional."
        emailService = softwareSystem "Servicio de Email" "Sistema para envío de invitaciones y notificaciones profesionales." "Existing System"
        jobBoard = softwareSystem "Bolsa de Trabajo" "Plataforma externa para publicación de ofertas laborales." "Existing System"
        mediaStorage = softwareSystem "Almacenamiento Multimedia" "Servicio para guardar CVs, fotos de perfil y documentos." "Existing System"

        user -> professionalNetwork "Crea perfil, conecta y comparte contenido profesional"
        professionalNetwork -> emailService "Envía invitaciones y notificaciones"
        professionalNetwork -> jobBoard "Publica ofertas laborales"
        professionalNetwork -> mediaStorage "Almacena documentos profesionales"
    }

    views {
        systemContext professionalNetwork {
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
