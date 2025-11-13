workspace {

    model {
        user = person "Usuario" "Usuario que envía mensajes con fotos o videos que desaparecen tras verse."
        ephemeralMessaging = softwareSystem "Red Social de Mensajería Efímera" "Aplicación de mensajería con fotos o videos que desaparecen tras verse."
        mediaStorage = softwareSystem "Almacenamiento Temporal" "Servicio para guardar mensajes multimedia efímeros." "Existing System"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para notificaciones push de nuevos mensajes." "Existing System"
        encryptionService = softwareSystem "Servicio de Encriptación" "Sistema para encriptación end-to-end de mensajes." "Existing System"

        user -> ephemeralMessaging "Envía mensajes efímeros"
        ephemeralMessaging -> mediaStorage "Almacena temporalmente multimedia"
        ephemeralMessaging -> notificationService "Envía notificaciones push"
        ephemeralMessaging -> encryptionService "Encripta mensajes"
    }

    views {
        systemContext ephemeralMessaging {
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
