workspace {

    model {
        user = person "Usuario" "Cliente del banco que gestiona cuentas."

        onlineBanking = softwareSystem "Banca en Línea Tradicional" "Aplicación de una entidad bancaria para ver saldos, transferir y pagar servicios." {
            webApp = container "Aplicación Web" "Interfaz web para gestión bancaria." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para acceso bancario." "React Native" "Mobile App"
            api = container "API Bancaria" "Maneja transacciones y consultas." "Node.js" "Container"
            database = container "Base de Datos" "Almacena cuentas y transacciones." "PostgreSQL" "Database"
        }

        bankCore = softwareSystem "Sistema Core del Banco" "Sistema interno del banco para transacciones." "External"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para pagos electrónicos." "External"

        user -> webApp "Gestiona cuentas"
        user -> mobileApp "Acceso móvil"
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        api -> database "Lee/escribe datos"
        api -> bankCore "Transfiere fondos"
        api -> paymentGateway "Procesa pagos"
    }

    views {
        container onlineBanking {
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
            element "Mobile App" {
                shape mobiledevicelandscape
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