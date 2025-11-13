workspace {

    model {
        bankCore = softwareSystem "Sistema Core del Banco" "Sistema interno del banco para transacciones." "External"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para pagos electrónicos." "External"

        onlineBanking = softwareSystem "Banca en Línea Tradicional" "Aplicación de una entidad bancaria para ver saldos, transferir y pagar servicios." {
            webApp = container "Aplicación Web" "Interfaz web para gestión bancaria." "React" "Web Browser" {
                accountDashboard = component "Panel de Cuentas" "Muestra saldos y movimientos." "React Component"
                transactionForm = component "Formulario de Transacciones" "Permite transferencias y pagos." "React Component"
                paymentInterface = component "Interfaz de Pagos" "Gestiona pagos de servicios." "React Component"
                reportViewer = component "Visor de Reportes" "Muestra extractos y reportes." "React Component"
            }
            mobileApp = container "Aplicación Móvil" "App móvil para acceso bancario." "React Native" "Mobile App"
            api = container "API Bancaria" "Maneja transacciones y consultas." "Node.js"
            database = container "Base de Datos" "Almacena cuentas y transacciones." "PostgreSQL" "Database"
        }

        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        accountDashboard -> api "Carga datos"
        transactionForm -> api "Envía transacciones"
        paymentInterface -> api "Procesa pagos"
        reportViewer -> api "Solicita reportes"
        api -> database "Lee/escribe datos"
        api -> bankCore "Transfiere fondos"
        api -> paymentGateway "Procesa pagos"
    }

    views {
        component webApp {
            include *
            include bankCore
            include paymentGateway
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