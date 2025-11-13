workspace {

    model {
        user = person "Usuario" "Usuario que hace pedidos y recibe entregas."
        supermarketOnline = softwareSystem "Supermercado Online" "Plataforma de pedidos de productos de consumo masivo con entregas programadas."
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema externo para procesar pagos." "Existing System"
        deliveryService = softwareSystem "Servicio de Entrega" "Sistema externo para entregas programadas." "Existing System"

        user -> supermarketOnline "Hace pedidos y recibe entregas"
        supermarketOnline -> paymentGateway "Procesa pagos"
        supermarketOnline -> deliveryService "Coordina entregas"
    }

    views {
        systemContext supermarketOnline {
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
