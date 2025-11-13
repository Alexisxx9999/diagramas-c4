workspace {

    model {
        student = person "Estudiante" "Usuario que toma cursos, evaluaciones y obtiene certificados."
        instructor = person "Instructor" "Usuario que crea y administra cursos."
        eLearningPlatform = softwareSystem "Plataforma de e-Learning" "Sistema educativo virtual con cursos, evaluaciones y certificados." {
            webApp = container "Aplicación Web" "Interfaz web para estudiantes e instructores." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para aprendizaje." "React Native" "Mobile App"
            api = container "API de e-Learning" "Maneja cursos, evaluaciones y certificados." "Node.js" "Container"
            database = container "Base de Datos" "Almacena cursos, usuarios y progreso." "PostgreSQL" "Database"
        }
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar pagos de cursos." "External"
        videoStorage = softwareSystem "Almacenamiento de Videos" "Servicio para guardar contenido educativo." "External"
        emailService = softwareSystem "Servicio de Email" "Sistema para envío de certificados y notificaciones." "External"

        student -> webApp "Toma cursos"
        student -> mobileApp "Aprende móvil"
        instructor -> webApp "Crea cursos"
        webApp -> api "Solicitudes"
        mobileApp -> api "Solicitudes"
        api -> database "Lee/escribe datos"
        api -> paymentGateway "Procesa pagos"
        api -> videoStorage "Almacena videos"
        api -> emailService "Envía certificados"
    }

    views {
        container eLearningPlatform {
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