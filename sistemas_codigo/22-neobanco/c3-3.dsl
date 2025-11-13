workspace {

    model {
        bankCore = softwareSystem "Sistema Core Bancario" "Sistema interno para transacciones." "External"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para pagos electrónicos." "External"

        neobank = softwareSystem "Neobanco" "Banco 100% digital sin oficinas físicas, orientado a la experiencia móvil." {
            webApp = container "Aplicación Web" "Interfaz web para gestión financiera." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil principal para acceso." "React Native" "Mobile App" {
                accountOverview = component "Vista de Cuentas" "Muestra saldos en móvil." "React Native Component"
                quickTransfer = component "Transferencia Rápida" "Permite transferencias simples." "React Native Component"
                billPayment = component "Pago de Facturas" "Gestiona pagos de servicios." "React Native Component"
                transactionHistory = component "Historial de Transacciones" "Lista movimientos recientes." "React Native Component"
            }
            api = container "API del Neobanco" "Maneja transacciones y consultas." "Node.js"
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
            exclude neobank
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