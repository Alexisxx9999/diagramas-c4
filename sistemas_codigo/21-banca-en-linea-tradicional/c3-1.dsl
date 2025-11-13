workspace {

    model {
        bankCore = softwareSystem "Sistema Core del Banco" "Sistema interno del banco para transacciones." "External"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para pagos electrónicos." "External"

        onlineBanking = softwareSystem "Banca en Línea Tradicional" "Aplicación de una entidad bancaria para ver saldos, transferir y pagar servicios." {
            webApp = container "Aplicación Web" "Interfaz web para gestión bancaria." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para acceso bancario." "React Native" "Mobile App"
            api = container "API Bancaria" "Maneja transacciones y consultas." "Node.js" {
                accountController = component "Controlador de Cuentas" "Gestiona saldos y movimientos." "Controller"
                transactionController = component "Controlador de Transacciones" "Maneja transferencias y pagos." "Controller"
                paymentController = component "Controlador de Pagos" "Integra con pasarela de pago." "Controller"
                reportController = component "Controlador de Reportes" "Genera extractos y reportes." "Controller"
            }
            database = container "Base de Datos" "Almacena cuentas y transacciones." "PostgreSQL" "Database"
        }

        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        webApp -> accountController "Gestiona cuentas"
        webApp -> transactionController "Maneja transacciones"
        webApp -> paymentController "Procesa pagos"
        webApp -> reportController "Ve reportes"
        mobileApp -> accountController "Gestiona cuentas"
        mobileApp -> transactionController "Maneja transacciones"
        mobileApp -> paymentController "Procesa pagos"
        mobileApp -> reportController "Ve reportes"
        webApp -> bankCore "Transfiere fondos"
        webApp -> paymentGateway "Procesa pagos"
        mobileApp -> bankCore "Transfiere fondos"
        mobileApp -> paymentGateway "Procesa pagos"
        accountController -> database "Lee cuentas"
        transactionController -> database "Guarda transacciones"
        transactionController -> bankCore "Transfiere fondos"
        paymentController -> paymentGateway "Procesa pagos"
        reportController -> database "Genera reportes"
    }

    views {
        component api {
            include *
            include bankCore
            include paymentGateway
            include webApp
            include mobileApp
            include database
            exclude onlineBanking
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
            element "Mobile App" {
                shape mobiledevicelandscape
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