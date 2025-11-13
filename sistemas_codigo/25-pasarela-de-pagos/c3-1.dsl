workspace {

    model {
        bankCore = softwareSystem "Sistema Bancario" "Sistema para transacciones." "External"
        merchantSystem = softwareSystem "Sistema del Comercio" "Sistema del vendedor." "External"

        paymentGateway = softwareSystem "Pasarela de Pagos" "Servicio que procesa pagos en línea para comercios digitales." {
            webApp = container "Panel de Comercio" "Interfaz para gestionar pagos." "React" "Web Browser"
            api = container "API de Pagos" "Procesa transacciones." "Node.js" {
                transactionController = component "Controlador de Transacciones" "Maneja pagos y reembolsos." "Controller"
                merchantController = component "Controlador de Comercios" "Gestiona cuentas de vendedores." "Controller"
                securityController = component "Controlador de Seguridad" "Verifica fraudes." "Controller"
                reportController = component "Controlador de Reportes" "Genera informes." "Controller"
            }
            database = container "Base de Datos" "Almacena transacciones." "PostgreSQL" "Database"
        }

        webApp -> api "Envía solicitudes"
        merchantSystem -> api "Procesa pagos"
        webApp -> transactionController "Ve transacciones"
        webApp -> merchantController "Gestiona cuenta"
        webApp -> securityController "Configura seguridad"
        webApp -> reportController "Ve reportes"
        merchantSystem -> transactionController "Procesa pagos"
        merchantSystem -> securityController "Verifica"
        webApp -> bankCore "Transfiere fondos"
        webApp -> merchantSystem "Confirma"
        merchantSystem -> bankCore "Transfiere fondos"
        transactionController -> database "Guarda transacciones"
        merchantController -> database "Lee comercios"
        securityController -> database "Lee datos de seguridad"
        reportController -> database "Genera reportes"
    }

    views {
        component api {
            include *
            include bankCore
            include merchantSystem
            include webApp
            include database
            exclude paymentGateway
            autoLayout tb
        }

        styles {
            element "Software System" {
                background #1168bd
                color #ffffff
            }
            element "External" {
                background #999999
                color #ffffff
            }
            element "Container" {
                background #438dd5
                color #ffffff
                border dashed
            }
            element "Web Browser" {
                shape WebBrowser
                background #438dd5
                color #ffffff
            }
            element "Database" {
                shape cylinder
                background #438dd5
                color #ffffff
            }
            element "Component" {
                background #85bbf0
                color #000000
            }
        }
    }

}