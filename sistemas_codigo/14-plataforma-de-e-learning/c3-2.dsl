workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar pagos de cursos." "External"
        videoStorage = softwareSystem "Almacenamiento de Videos" "Servicio para guardar contenido educativo." "External"
        emailService = softwareSystem "Servicio de Email" "Sistema para envío de certificados y notificaciones." "External"
        
        eLearningPlatform = softwareSystem "Plataforma de e-Learning" "Sistema educativo virtual con cursos, evaluaciones y certificados." {
            webApp = container "Aplicación Web" "Interfaz web para estudiantes e instructores." "React" "Web Browser" {
                courseDashboard = component "Panel de Cursos" "Muestra cursos disponibles y progreso." "React Component"
                learningPlayer = component "Reproductor de Aprendizaje" "Reproduce videos y materiales educativos." "React Component"
                quizInterface = component "Interfaz de Quizzes" "Presenta evaluaciones interactivas." "React Component"
                certificateViewer = component "Visor de Certificados" "Muestra certificados obtenidos." "React Component"
            }
            mobileApp = container "Aplicación Móvil" "App móvil para aprendizaje." "React Native" "Mobile App"
            api = container "API de e-Learning" "Maneja cursos, evaluaciones y certificados." "Node.js"
            database = container "Base de Datos" "Almacena cursos, usuarios y progreso." "PostgreSQL" "Database"
        }
        
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        courseDashboard -> api "Carga cursos"
        learningPlayer -> api "Solicita contenido"
        quizInterface -> api "Envía respuestas"
        certificateViewer -> api "Descarga certificados"
        api -> database "Lee/escribe datos"
        api -> paymentGateway "Procesa pagos"
        api -> videoStorage "Entrega videos"
        api -> emailService "Envía certificados"
    }

    views {
        component webApp {
            include *
            include paymentGateway
            include videoStorage
            include emailService
            include mobileApp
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