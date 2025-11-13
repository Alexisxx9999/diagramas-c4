workspace {

    model {
        user = person "Usuario" "Usuario que toma cursos, evaluaciones y obtiene certificados."
        eLearningPlatform = softwareSystem "Plataforma de e-Learning" "Sistema educativo virtual con cursos, evaluaciones y certificados."
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar pagos de cursos." "Existing System"
        videoStorage = softwareSystem "Almacenamiento de Videos" "Servicio para guardar contenido educativo." "Existing System"
        emailService = softwareSystem "Servicio de Email" "Sistema para envío de certificados y notificaciones." "Existing System"

        user -> eLearningPlatform "Toma cursos y obtiene certificados"
        eLearningPlatform -> paymentGateway "Procesa pagos"
        eLearningPlatform -> videoStorage "Almacena contenido"
        eLearningPlatform -> emailService "Envía certificados"
    }

    views {
        systemContext eLearningPlatform {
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
