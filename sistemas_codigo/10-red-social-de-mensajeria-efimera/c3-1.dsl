workspace {

    model {
        mediaStorage = softwareSystem "Almacenamiento Temporal" "Servicio para guardar mensajes multimedia efímeros." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para notificaciones push de nuevos mensajes." "External"
        encryptionService = softwareSystem "Servicio de Encriptación" "Sistema para encriptación end-to-end de mensajes." "External"
        
        ephemeralMessaging = softwareSystem "Red Social de Mensajería Efímera" "Aplicación de mensajería con fotos o videos que desaparecen tras verse." {
            mobileApp = container "Aplicación Móvil" "App con cámara integrada para mensajes efímeros." "React Native" "Mobile App"
            api = container "API de Mensajería" "Maneja envío y recepción de mensajes." "Node.js" {
                messageController = component "Controlador de Mensajes" "Gestiona envío y recepción de mensajes efímeros." "Controller"
                mediaController = component "Controlador Multimedia" "Procesa fotos y videos temporales." "Controller"
                encryptionController = component "Controlador de Encriptación" "Encripta y desencripta mensajes." "Controller"
                timerController = component "Controlador de Temporizador" "Gestiona eliminación automática de mensajes." "Controller"
                contactController = component "Controlador de Contactos" "Maneja lista de amigos y grupos." "Controller"
            }
            database = container "Base de Datos" "Almacena mensajes temporales y usuarios." "PostgreSQL" "Database"
        }
        
        mobileApp -> api "Envía solicitudes"
        mobileApp -> messageController "Envía mensajes"
        mobileApp -> mediaController "Sube multimedia"
        mobileApp -> encryptionController "Encripta mensajes"
        mobileApp -> timerController "Programa eliminación"
        mobileApp -> contactController "Gestiona contactos"
        messageController -> database "Guarda temporalmente"
        messageController -> encryptionController "Encripta mensaje"
        messageController -> timerController "Programa eliminación"
        mediaController -> mediaStorage "Almacena temporalmente"
        mediaController -> encryptionService "Encripta multimedia"
        messageController -> notificationService "Envía notificaciones"
        contactController -> database "Lee/escribe contactos"
        timerController -> database "Elimina mensajes expirados"
    }

    views {
        component api {
            include *
            include mediaStorage
            include notificationService
            include encryptionService
            include mobileApp
            include database
            exclude ephemeralMessaging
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