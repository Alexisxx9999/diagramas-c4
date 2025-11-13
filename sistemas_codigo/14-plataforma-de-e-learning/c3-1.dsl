workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar pagos de cursos." "External"
        videoStorage = softwareSystem "Almacenamiento de Videos" "Servicio para guardar contenido educativo." "External"
        emailService = softwareSystem "Servicio de Email" "Sistema para envío de certificados y notificaciones." "External"
        
        eLearningPlatform = softwareSystem "Plataforma de e-Learning" "Sistema educativo virtual con cursos, evaluaciones y certificados." {
            webApp = container "Aplicación Web" "Interfaz web para estudiantes e instructores." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para aprendizaje." "React Native" "Mobile App"
            api = container "API de e-Learning" "Maneja cursos, evaluaciones y certificados." "Node.js" {
                courseController = component "Controlador de Cursos" "Gestiona creación y entrega de cursos." "Controller"
                enrollmentController = component "Controlador de Inscripciones" "Maneja matriculación de estudiantes." "Controller"
                assessmentController = component "Controlador de Evaluaciones" "Gestiona quizzes y calificaciones." "Controller"
                certificateController = component "Controlador de Certificados" "Genera y entrega certificados." "Controller"
                progressController = component "Controlador de Progreso" "Rastrea avance de estudiantes." "Controller"
            }
            database = container "Base de Datos" "Almacena cursos, usuarios y progreso." "PostgreSQL" "Database"
        }
        
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        webApp -> courseController "Accede cursos"
        webApp -> enrollmentController "Se inscribe"
        webApp -> assessmentController "Hace evaluaciones"
        webApp -> certificateController "Obtiene certificados"
        webApp -> progressController "Ve progreso"
        mobileApp -> courseController "Accede cursos"
        mobileApp -> enrollmentController "Se inscribe"
        mobileApp -> assessmentController "Hace evaluaciones"
        mobileApp -> certificateController "Obtiene certificados"
        mobileApp -> progressController "Ve progreso"
        courseController -> database "Lee cursos"
        courseController -> videoStorage "Entrega videos"
        enrollmentController -> database "Guarda inscripciones"
        enrollmentController -> paymentGateway "Procesa pagos"
        assessmentController -> database "Guarda calificaciones"
        certificateController -> database "Genera certificados"
        certificateController -> emailService "Envía certificados"
        progressController -> database "Lee progreso"
    }

    views {
        component api {
            include *
            include paymentGateway
            include videoStorage
            include emailService
            include webApp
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