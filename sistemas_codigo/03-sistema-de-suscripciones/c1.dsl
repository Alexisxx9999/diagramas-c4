workspace {

    model {
        user = person "Usuario" "Usuario que se suscribe y accede a contenido."
        subscriptionSystem = softwareSystem "Sistema de Suscripciones" "Plataforma que cobra periódicamente por acceso a servicios o productos exclusivos."
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema externo para procesar pagos recurrentes." "Existing System"
        contentDelivery = softwareSystem "Sistema de Entrega de Contenido" "Sistema para servir contenido exclusivo a suscriptores." "Existing System"

        user -> subscriptionSystem "Se suscribe y accede a contenido"
        subscriptionSystem -> paymentGateway "Procesa pagos recurrentes"
        subscriptionSystem -> contentDelivery "Entrega contenido exclusivo"
    }

    views {
        systemContext subscriptionSystem {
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
