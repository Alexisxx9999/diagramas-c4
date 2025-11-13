workspace {

    model {
        user = person "Usuario" "Cliente del neobanco que gestiona finanzas."

        neobank = softwareSystem "Neobanco" "Banco 100% digital sin oficinas físicas, orientado a la experiencia móvil."

        bankCore = softwareSystem "Sistema Core Bancario" "Sistema interno para transacciones." "External"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para pagos electrónicos." "External"

        user -> neobank "Gestiona finanzas"
        neobank -> bankCore "Transfiere fondos"
        neobank -> paymentGateway "Procesa pagos"
    }

    views {
        systemContext neobank {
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