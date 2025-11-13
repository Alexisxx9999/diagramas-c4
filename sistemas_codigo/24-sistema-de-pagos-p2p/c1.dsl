workspace {

    model {
        user = person "Usuario" "Persona que envía o recibe pagos."

        p2pPayment = softwareSystem "Sistema de Pagos P2P" "Servicio que facilita transferencias directas entre usuarios."

        bankCore = softwareSystem "Sistema Bancario" "Sistema para transacciones." "External"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para pagos electrónicos." "External"

        user -> p2pPayment "Realiza pagos"
        p2pPayment -> bankCore "Transfiere fondos"
        p2pPayment -> paymentGateway "Procesa pagos"
    }

    views {
        systemContext p2pPayment {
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