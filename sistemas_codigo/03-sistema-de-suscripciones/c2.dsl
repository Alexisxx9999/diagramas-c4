workspace {

    model {
        subscriber = person "Suscriptor" "Usuario que paga periódicamente por acceso a servicios o productos exclusivos."
        subscriptionSystem = softwareSystem "Sistema de Suscripciones" "Plataforma que cobra periódicamente por acceso a servicios o productos exclusivos." {
            webApp = container "Aplicación Web" "Interfaz web para gestión de suscripciones." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para acceso al contenido." "React Native" "Mobile App"
            api = container "API de Suscripciones" "Maneja lógica de negocio, autenticación y pagos." "Node.js" "Container"
            database = container "Base de Datos" "Almacena usuarios, suscripciones y contenido." "PostgreSQL" "Database"
        }
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema externo para procesar pagos recurrentes." "External"
        contentDelivery = softwareSystem "Sistema de Entrega de Contenido" "Sirve contenido exclusivo a suscriptores." "External"

        subscriber -> webApp "Gestiona suscripción"
        subscriber -> mobileApp "Accede a contenido"
        webApp -> api "Solicitudes de gestión"
        mobileApp -> api "Solicitudes de acceso"
        api -> database "Lee/escribe datos de usuario"
        api -> paymentGateway "Procesa pagos recurrentes"
        api -> contentDelivery "Autoriza acceso a contenido"
    }

    views {
        container subscriptionSystem {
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