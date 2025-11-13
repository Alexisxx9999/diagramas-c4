workspace {

    model {
        mediaStorage = softwareSystem "Almacenamiento Multimedia" "Servicio para guardar fotos y videos de alta calidad." "External"
        cdn = softwareSystem "CDN" "Red de entrega de contenido para distribución global de multimedia." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para notificaciones push y email." "External"
        imageProcessor = softwareSystem "Procesador de Imágenes" "Servicio para optimizar y procesar imágenes." "External"
        
        visualSocialNetwork = softwareSystem "Red Social Visual" "Aplicación para compartir fotos y videos con seguidores y etiquetas." {
            webApp = container "Aplicación Web" "Interfaz web para compartir y ver contenido visual." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil con cámara integrada." "React Native" {
                cameraCapture = component "Captura de Cámara" "Accede a la cámara del dispositivo para fotos/videos." "React Native Component"
                mediaFilters = component "Filtros Multimedia" "Aplica filtros y efectos a fotos/videos." "React Native Component"
                storyCreator = component "Creador de Stories" "Crea contenido efímero que desaparece en 24h." "React Native Component"
                liveStreamer = component "Transmisor en Vivo" "Permite streaming en tiempo real desde el móvil." "React Native Component"
            }
            api = container "API de la Red Social" "Maneja publicaciones, seguidores y contenido multimedia." "Node.js"
            database = container "Base de Datos" "Almacena usuarios, posts y relaciones." "PostgreSQL" "Database"
        }
        
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        cameraCapture -> api "Sube multimedia"
        mediaFilters -> api "Procesa contenido"
        storyCreator -> api "Publica stories"
        liveStreamer -> api "Inicia streaming"
        api -> database "Lee/escribe datos"
        api -> mediaStorage "Almacena multimedia"
        api -> cdn "Distribuye contenido"
        api -> notificationService "Envía notificaciones"
        api -> imageProcessor "Procesa imágenes"
    }

    views {
        component mobileApp {
            include *
            include mediaStorage
            include cdn
            include notificationService
            include imageProcessor
            include webApp
            include database
            exclude visualSocialNetwork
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
            element "Web Browser" {
                shape WebBrowser
                background #438dd5
                color #ffffff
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