workspace {

    model {
        bankCore = softwareSystem "Sistema Bancario" "Sistema para transacciones." "External"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para pagos electrónicos." "External"

        p2pPayment = softwareSystem "Sistema de Pagos P2P" "Servicio que facilita transferencias directas entre usuarios." {
            mobileApp = container "Aplicación Móvil" "App para enviar y recibir pagos." "React Native" "Mobile App" {
                contactList = component "Lista de Contactos" "Muestra usuarios para enviar dinero." "React Native Component"
                sendMoney = component "Enviar Dinero" "Interfaz para transferencias." "React Native Component"
                receiveMoney = component "Recibir Dinero" "Muestra códigos QR o enlaces." "React Native Component"
                transactionHistory = component "Historial de Transacciones" "Lista envíos y recepciones." "React Native Component"
            }
            api = container "API de Pagos" "Maneja transacciones P2P." "Node.js"
            database = container "Base de Datos" "Almacena usuarios y transacciones." "PostgreSQL" "Database"
        }

        mobileApp -> api "Envía solicitudes"
        contactList -> api "Carga contactos"
        sendMoney -> api "Envía dinero"
        receiveMoney -> api "Genera códigos"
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