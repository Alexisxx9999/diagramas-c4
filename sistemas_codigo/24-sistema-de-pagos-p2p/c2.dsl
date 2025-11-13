workspace {

    model {
        sender = person "Remitente" "Usuario que envía dinero."
        receiver = person "Destinatario" "Usuario que recibe dinero."

        p2pPayment = softwareSystem "Sistema de Pagos P2P" "Servicio que facilita transferencias directas entre usuarios." {
            mobileApp = container "Aplicación Móvil" "App para enviar y recibir pagos." "React Native" "Mobile App"
            api = container "API de Pagos" "Maneja transacciones P2P." "Node.js" "Container"
            database = container "Base de Datos" "Almacena usuarios y transacciones." "PostgreSQL" "Database"
        }

        bankCore = softwareSystem "Sistema Bancario" "Sistema para transacciones." "External"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para pagos electrónicos." "External"

        sender -> mobileApp "Envía dinero"
        receiver -> mobileApp "Recibe dinero"
        mobileApp -> api "Envía solicitudes"
        api -> database "Lee/escribe datos"
        api -> bankCore "Transfiere fondos"
        api -> paymentGateway "Procesa pagos"
    }

    views {
        container p2pPayment {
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