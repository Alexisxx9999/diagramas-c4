workspace {

    model {
        bankCore = softwareSystem "Sistema Core del Banco" "Sistema interno del banco para transacciones." "External"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para pagos electrónicos." "External"

        onlineBanking = softwareSystem "Banca en Línea Tradicional" "Aplicación de una entidad bancaria para ver saldos, transferir y pagar servicios." {
            webApp = container "Aplicación Web" "Interfaz web para gestión bancaria." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para acceso bancario." "React Native" "Mobile App" {
                accountOverview = component "Vista de Cuentas" "Muestra saldos en móvil." "React Native Component"
                quickTransfer = component "Transferencia Rápida" "Permite transferencias simples." "React Native Component"
                billPayment = component "Pago de Facturas" "Gestiona pagos de servicios." "React Native Component"
                transactionHistory = component "Historial de Transacciones" "Lista movimientos recientes." "React Native Component"
            }
            api = container "API Bancaria" "Maneja transacciones y consultas." "Node.js"
            database = container "Base de Datos" "Almacena cuentas y transacciones." "PostgreSQL" "Database"
        }

        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        accountOverview -> api "Carga saldos"
        quickTransfer -> api "Envía transferencias"
        billPayment -> api "Procesa pagos"
        transactionHistory -> api "Carga historial"
        api -> database "Lee/escribe datos"
        api -> bankCore "Transfiere fondos"
        api -> paymentGateway "Procesa pagos"
    }

    views {
        component mobileApp {
            include *
            include bankCore
            include paymentGateway
            include webApp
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