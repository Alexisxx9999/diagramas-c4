workspace {

    model {
        customer = person "Cliente" "Comprador que realiza pagos."

        paymentGateway = softwareSystem "Pasarela de Pagos" "Servicio que procesa pagos en línea para comercios digitales."

        bankCore = softwareSystem "Sistema Bancario" "Sistema para transacciones." "External"
        merchantSystem = softwareSystem "Sistema del Comercio" "Sistema del vendedor." "External"

        customer -> paymentGateway "Realiza pagos"
        paymentGateway -> bankCore "Transfiere fondos"
        paymentGateway -> merchantSystem "Confirma pagos"
    }

    views {
        systemContext paymentGateway {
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
            }
            element "External" {
                background #999999
                color #ffffff
            }
        }
    }

}