workspace {

    model {
        customer = person $1
        tiendaEnLinea = softwareSystem "Tienda en Línea Simple" "Plataforma donde una sola empresa ofrece sus productos directamente al cliente, con carrito de compras y pasarela de pago."
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema externo para procesar pagos." "Existing System"

        customer -> tiendaEnLinea "Compra productos"
        tiendaEnLinea -> paymentGateway "Procesa pagos"
    }

    views {
        systemContext tiendaEnLinea {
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
