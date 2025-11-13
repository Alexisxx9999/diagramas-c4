workspace {

    model {
        user = person "Usuario" "Usuario que envía mensajes con fotos o videos que desaparecen tras verse."
        ephemeralMessaging = softwareSystem "Red Social de Mensajería Efímera" "Aplicación de mensajería con fotos o videos que desaparecen tras verse." {
            mobileApp = container "Aplicación Móvil" "App con cámara integrada para mensajes efímeros." "React Native" "Mobile App"
            api = container "API de Mensajería" "Maneja envío y recepción de mensajes." "Node.js" "Container"
            database = container "Base de Datos" "Almacena mensajes temporales y usuarios." "PostgreSQL" "Database"
        }
        mediaStorage = softwareSystem "Almacenamiento Temporal" "Servicio para guardar mensajes multimedia efímeros." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para notificaciones push de nuevos mensajes." "External"
        encryptionService = softwareSystem "Servicio de Encriptación" "Sistema para encriptación end-to-end de mensajes." "External"

        user -> mobileApp "Envía mensajes efímeros"
        mobileApp -> api "Envía solicitudes"
        api -> database "Lee/escribe datos"
        api -> mediaStorage "Almacena temporalmente"
        api -> notificationService "Envía notificaciones"
        api -> encryptionService "Encripta contenido"
    }

    views {
        container ephemeralMessaging {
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