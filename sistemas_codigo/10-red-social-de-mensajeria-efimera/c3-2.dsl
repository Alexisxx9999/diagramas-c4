workspace {

    model {
        mediaStorage = softwareSystem "Almacenamiento Temporal" "Servicio para guardar mensajes multimedia efímeros." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para notificaciones push de nuevos mensajes." "External"
        encryptionService = softwareSystem "Servicio de Encriptación" "Sistema para encriptación end-to-end de mensajes." "External"
        
        ephemeralMessaging = softwareSystem "Red Social de Mensajería Efímera" "Aplicación de mensajería con fotos o videos que desaparecen tras verse." {
            mobileApp = container "Aplicación Móvil" "App con cámara integrada para mensajes efímeros." "React Native" {
                cameraInterface = component "Interfaz de Cámara" "Accede a la cámara para capturar fotos/videos." "React Native Component"
                messageComposer = component "Compositor de Mensajes" "Crea mensajes con texto, fotos o videos." "React Native Component"
                chatInterface = component "Interfaz de Chat" "Muestra conversaciones y mensajes efímeros." "React Native Component"
                storyViewer = component "Visor de Stories" "Muestra stories de amigos por 24h." "React Native Component"
            }
            api = container "API de Mensajería" "Maneja envío y recepción de mensajes." "Node.js"
            database = container "Base de Datos" "Almacena mensajes temporales y usuarios." "PostgreSQL" "Database"
        }
        
        mobileApp -> api "Envía solicitudes"
        cameraInterface -> api "Sube multimedia"
        messageComposer -> api "Publica mensajes"
        chatInterface -> api "Carga mensajes"
        storyViewer -> api "Carga stories"
        api -> database "Lee/escribe datos"
        api -> mediaStorage "Almacena temporalmente"
        api -> notificationService "Envía notificaciones"
        api -> encryptionService "Encripta contenido"
    }

    views {
        component mobileApp {
            include *
            include mediaStorage
            include notificationService
            include encryptionService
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