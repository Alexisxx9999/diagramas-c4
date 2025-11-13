workspace {

    model {
        mediaStorage = softwareSystem "Almacenamiento Multimedia" "Servicio para guardar fotos y videos de alta calidad." "External"
        cdn = softwareSystem "CDN" "Red de entrega de contenido para distribución global de multimedia." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para notificaciones push y email." "External"
        imageProcessor = softwareSystem "Procesador de Imágenes" "Servicio para optimizar y procesar imágenes." "External"
        
        visualSocialNetwork = softwareSystem "Red Social Visual" "Aplicación para compartir fotos y videos con seguidores y etiquetas." {
            webApp = container "Aplicación Web" "Interfaz web para compartir y ver contenido visual." "React" "Web Browser" {
                photoUploader = component "Subidor de Fotos" "Permite seleccionar y subir imágenes desde el navegador." "React Component"
                videoRecorder = component "Grabador de Video" "Captura videos desde la webcam del navegador." "React Component"
                galleryViewer = component "Visor de Galería" "Muestra fotos y videos en grid responsive." "React Component"
                hashtagExplorer = component "Explorador de Hashtags" "Busca contenido por etiquetas populares." "React Component"
            }
            mobileApp = container "Aplicación Móvil" "App móvil con cámara integrada." "React Native" "Mobile App"
            api = container "API de la Red Social" "Maneja publicaciones, seguidores y contenido multimedia." "Node.js"
            database = container "Base de Datos" "Almacena usuarios, posts y relaciones." "PostgreSQL" "Database"
        }
        
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        photoUploader -> api "Envía fotos"
        videoRecorder -> api "Envía videos"
        galleryViewer -> api "Carga contenido"
        hashtagExplorer -> api "Busca por hashtags"
        api -> database "Lee/escribe datos"
        api -> mediaStorage "Almacena multimedia"
        api -> cdn "Distribuye contenido"
        api -> notificationService "Envía notificaciones"
        api -> imageProcessor "Procesa imágenes"
    }

    views {
        component webApp {
            include *
            include mediaStorage
            include cdn
            include notificationService
            include imageProcessor
            include mobileApp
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