workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar pagos de cursos." "External"
        videoStorage = softwareSystem "Almacenamiento de Videos" "Servicio para guardar contenido educativo." "External"
        emailService = softwareSystem "Servicio de Email" "Sistema para envío de certificados y notificaciones." "External"
        
        eLearningPlatform = softwareSystem "Plataforma de e-Learning" "Sistema educativo virtual con cursos, evaluaciones y certificados." {
            webApp = container "Aplicación Web" "Interfaz web para estudiantes e instructores." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para aprendizaje." "React Native" {
                mobileCourseList = component "Lista de Cursos Móvil" "Muestra cursos disponibles en móvil." "React Native Component"
                mobileVideoPlayer = component "Reproductor de Video Móvil" "Reproduce contenido educativo en móvil." "React Native Component"
                mobileQuizTaker = component "Tomador de Quizzes Móvil" "Realiza evaluaciones desde móvil." "React Native Component"
                offlineDownloader = component "Descargador Offline" "Descarga contenido para aprendizaje sin conexión." "React Native Component"
            }
            api = container "API de e-Learning" "Maneja cursos, evaluaciones y certificados." "Node.js"
            database = container "Base de Datos" "Almacena cursos, usuarios y progreso." "PostgreSQL" "Database"
        }
        
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        mobileCourseList -> api "Carga cursos"
        mobileVideoPlayer -> api "Solicita videos"
        mobileQuizTaker -> api "Envía respuestas"
        offlineDownloader -> api "Descarga contenido"
        api -> database "Lee/escribe datos"
        api -> paymentGateway "Procesa pagos"
        api -> videoStorage "Entrega videos"
        api -> emailService "Envía certificados"
    }

    views {
        component mobileApp {
            include *
            include paymentGateway
            include videoStorage
            include emailService
            include webApp
            include database
            exclude eLearningPlatform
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