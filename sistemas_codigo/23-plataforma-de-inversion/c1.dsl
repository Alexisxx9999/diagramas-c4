workspace {

    model {
        user = person "Usuario" "Inversor que compra y vende acciones o criptomonedas."

        investmentPlatform = softwareSystem "Plataforma de Inversión" "Aplicación que permite comprar y vender acciones o criptomonedas."

        bankCore = softwareSystem "Sistema Bancario" "Sistema para transacciones financieras." "External"
        stockExchange = softwareSystem "Bolsa de Valores" "Plataforma para operaciones bursátiles." "External"

        user -> investmentPlatform "Invierte"
        investmentPlatform -> bankCore "Transfiere fondos"
        investmentPlatform -> stockExchange "Opera acciones"
    }

    views {
        systemContext investmentPlatform {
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