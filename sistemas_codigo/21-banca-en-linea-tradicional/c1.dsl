workspace {

    model {
        user = person "Usuario" "Cliente del banco que gestiona cuentas."

        onlineBanking = softwareSystem "Banca en Línea Tradicional" "Aplicación de una entidad bancaria para ver saldos, transferir y pagar servicios."

        bankCore = softwareSystem "Sistema Core del Banco" "Sistema interno del banco para transacciones." "External"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para pagos electrónicos." "External"

        user -> onlineBanking "Gestiona cuentas"
        onlineBanking -> bankCore "Transfiere fondos"
        onlineBanking -> paymentGateway "Procesa pagos"
    }

    views {
        systemContext onlineBanking {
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