workspace {

    model {
        bankCore = softwareSystem "Sistema Bancario" "Sistema para transacciones." "External"
        merchantSystem = softwareSystem "Sistema del Comercio" "Sistema del vendedor." "External"

        paymentGateway = softwareSystem "Pasarela de Pagos" "Servicio que procesa pagos en línea para comercios digitales." {
            webApp = container "Panel de Comercio" "Interfaz para gestionar pagos." "React" "Web Browser" {
                transactionDashboard = component "Panel de Transacciones" "Muestra pagos recientes." "React Component"
                merchantSettings = component "Configuración de Comercio" "Edita datos del vendedor." "React Component"
                securitySettings = component "Configuración de Seguridad" "Gestiona autenticación." "React Component"
                reportViewer = component "Visor de Reportes" "Muestra análisis de ventas." "React Component"
            }
            api = container "API de Pagos" "Procesa transacciones." "Node.js"
            database = container "Base de Datos" "Almacena transacciones." "PostgreSQL" "Database"
        }

        webApp -> api "Envía solicitudes"
        transactionDashboard -> api "Carga transacciones"
        merchantSettings -> api "Actualiza datos"
        securitySettings -> api "Configura seguridad"
        reportViewer -> api "Genera reportes"
        api -> database "Lee/escribe datos"
        api -> bankCore "Transfiere fondos"
        api -> merchantSystem "Confirma pagos"
    }

    views {
        component webApp {
            include *
            include bankCore
            include merchantSystem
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