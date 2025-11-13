workspace {

    model {
        bankCore = softwareSystem "Sistema Bancario" "Sistema para transacciones." "External"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para pagos electrónicos." "External"

        p2pPayment = softwareSystem "Sistema de Pagos P2P" "Servicio que facilita transferencias directas entre usuarios." {
            mobileApp = container "Aplicación Móvil" "App para enviar y recibir pagos." "React Native" "Mobile App"
            api = container "API de Pagos" "Maneja transacciones P2P." "Node.js" {
                userController = component "Controlador de Usuarios" "Gestiona perfiles de usuarios." "Controller"
                transactionController = component "Controlador de Transacciones" "Maneja envíos y recepciones." "Controller"
                paymentController = component "Controlador de Pagos" "Integra con pasarela." "Controller"
                notificationController = component "Controlador de Notificaciones" "Envía confirmaciones." "Controller"
            }
            database = container "Base de Datos" "Almacena usuarios y transacciones." "PostgreSQL" "Database"
        }

        mobileApp -> api "Envía solicitudes"
        mobileApp -> userController "Gestiona perfil"
        mobileApp -> transactionController "Hace transacciones"
        mobileApp -> paymentController "Procesa pagos"
        mobileApp -> notificationController "Recibe notificaciones"
        mobileApp -> bankCore "Transfiere fondos"
        mobileApp -> paymentGateway "Procesa pagos"
        userController -> database "Lee usuarios"
        transactionController -> database "Guarda transacciones"
        paymentController -> paymentGateway "Procesa pago"
        notificationController -> database "Lee notificaciones"
    }

    views {
        component api {
            include *
            include bankCore
            include paymentGateway
            include mobileApp
            include database
            exclude p2pPayment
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