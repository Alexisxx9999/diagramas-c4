workspace {

    model {
        user = person "Usuario" "Cliente del neobanco que gestiona finanzas."

        neobank = softwareSystem "Neobanco" "Banco 100% digital sin oficinas físicas, orientado a la experiencia móvil." {
            webApp = container "Aplicación Web" "Interfaz web para gestión financiera." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil principal para acceso." "React Native" "Mobile App"
            api = container "API del Neobanco" "Maneja transacciones y consultas." "Node.js" "Container"
            database = container "Base de Datos" "Almacena cuentas y transacciones." "PostgreSQL" "Database"
        }

        bankCore = softwareSystem "Sistema Core Bancario" "Sistema interno para transacciones." "External"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para pagos electrónicos." "External"

        user -> webApp "Gestiona finanzas"
        user -> mobileApp "Acceso móvil"
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        api -> database "Lee/escribe datos"
        api -> bankCore "Transfiere fondos"
        api -> paymentGateway "Procesa pagos"
    }

    views {
        container neobank {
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