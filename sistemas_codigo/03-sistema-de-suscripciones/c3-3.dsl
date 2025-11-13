workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema externo para procesar pagos recurrentes." "External"
        contentDelivery = softwareSystem "Sistema de Entrega de Contenido" "Sirve contenido exclusivo a suscriptores." "External"

        subscriptionSystem = softwareSystem "Sistema de Suscripciones" "Plataforma que cobra periódicamente por acceso a servicios o productos exclusivos." {
            webApp = container "Aplicación Web" "Interfaz web para gestión de suscripciones." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para acceso al contenido." "React Native" "Mobile App" {
                contentBrowser = component "Navegador de Contenido" "Permite explorar catálogo de contenido disponible." "React Native Component"
                subscriptionManager = component "Gestor de Suscripción" "Maneja renovación y cancelación desde móvil." "React Native Component"
                offlinePlayer = component "Reproductor Offline" "Permite reproducción sin conexión." "React Native Component"
                pushNotifications = component "Notificaciones Push" "Envía alertas de renovaciones y contenido nuevo." "React Native Component"
                downloadManager = component "Gestor de Descargas" "Permite descargar contenido para offline." "React Native Component"
            }
            api = container "API de Suscripciones" "Maneja lógica de negocio, autenticación y pagos." "Node.js/Express"
            database = container "Base de Datos" "Almacena usuarios, suscripciones y contenido." "PostgreSQL" "Database"
        }

        webApp -> api "Envía solicitudes"
        contentBrowser -> api "Solicita contenido"
        subscriptionManager -> api "Gestiona suscripción"
        offlinePlayer -> api "Verifica acceso"
        pushNotifications -> api "Registra dispositivo"
        downloadManager -> api "Descarga contenido"
        api -> database "Lee/escribe datos"
        api -> paymentGateway "Procesa pagos"
        api -> contentDelivery "Entrega contenido"
    }

    views {
        component mobileApp {
            include *
            include webApp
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