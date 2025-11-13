workspace {

    model {
        merchant = person "Comercio" "Vendedor que integra la pasarela."
        customer = person "Cliente" "Comprador que paga."

        paymentGateway = softwareSystem "Pasarela de Pagos" "Servicio que procesa pagos en línea para comercios digitales." {
            webApp = container "Panel de Comercio" "Interfaz para gestionar pagos." "React" "Web Browser"
            api = container "API de Pagos" "Procesa transacciones." "Node.js" "Container"
            database = container "Base de Datos" "Almacena transacciones." "PostgreSQL" "Database"
        }

        bankCore = softwareSystem "Sistema Bancario" "Sistema para transacciones." "External"
        merchantSystem = softwareSystem "Sistema del Comercio" "Sistema del vendedor." "External"

        merchant -> webApp "Gestiona pagos"
        customer -> merchantSystem "Compra"
        webApp -> api "Envía solicitudes"
        merchantSystem -> api "Procesa pagos"
        api -> database "Lee/escribe datos"
        api -> bankCore "Transfiere fondos"
        api -> merchantSystem "Confirma pagos"
    }

    views {
        container paymentGateway {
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