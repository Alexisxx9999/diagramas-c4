workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema externo para procesar pagos recurrentes." "External"
        contentDelivery = softwareSystem "Sistema de Entrega de Contenido" "Sirve contenido exclusivo a suscriptores." "External"

        subscriptionSystem = softwareSystem "Sistema de Suscripciones" "Plataforma que cobra periódicamente por acceso a servicios o productos exclusivos." {
            webApp = container "Aplicación Web" "Interfaz web para gestión de suscripciones." "React" "Web Browser" {
                subscriptionPanel = component "Panel de Suscripción" "Muestra planes y permite gestión de suscripción." "React Component"
                billingHistory = component "Historial de Facturación" "Muestra pagos y renovaciones." "React Component"
                contentPlayer = component "Reproductor de Contenido" "Permite acceso a contenido exclusivo." "React Component"
            }
            mobileApp = container "Aplicación Móvil" "App móvil para acceso al contenido." "React Native" "Mobile App"
            api = container "API de Suscripciones" "Maneja lógica de negocio, autenticación y pagos." "Node.js/Express"
            database = container "Base de Datos" "Almacena usuarios, suscripciones y contenido." "PostgreSQL" "Database"
        }

        subscriptionPanel -> api "Gestiona suscripción"
        billingHistory -> api "Consulta pagos"
        contentPlayer -> api "Solicita contenido"
        mobileApp -> api "Solicitudes de acceso"
        api -> database "Lee/escribe datos"
        api -> paymentGateway "Procesa pagos"
        api -> contentDelivery "Entrega contenido"
    }

    views {
        component webApp {
            include *
            include mobileApp
            include api
            include database
            include paymentGateway
            include contentDelivery
            exclude subscriptionSystem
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