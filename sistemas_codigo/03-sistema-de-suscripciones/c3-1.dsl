workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema externo para procesar pagos recurrentes." "External"
        contentDelivery = softwareSystem "Sistema de Entrega de Contenido" "Sirve contenido exclusivo a suscriptores." "External"

        subscriptionSystem = softwareSystem "Sistema de Suscripciones" "Plataforma que cobra periódicamente por acceso a servicios o productos exclusivos." {
            webApp = container "Aplicación Web" "Interfaz web para gestión de suscripciones." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para acceso al contenido." "React Native" "Mobile App"
            database = container "Base de Datos" "Almacena usuarios, suscripciones y contenido." "PostgreSQL" "Database"

            api = container "API de Suscripciones" "Maneja lógica de negocio, autenticación y pagos." "Node.js/Express" {
                authController = component "Controlador de Autenticación" "Gestiona login, registro y verificación de usuarios." "Node.js Controller"
                subscriptionController = component "Controlador de Suscripciones" "Maneja creación, renovación y cancelación de suscripciones." "Node.js Controller"
                paymentController = component "Controlador de Pagos" "Integra con pasarela de pago para cobros recurrentes." "Node.js Controller"
                contentController = component "Controlador de Contenido" "Autoriza acceso a contenido basado en suscripción." "Node.js Controller"
                notificationController = component "Controlador de Notificaciones" "Gestiona envío de notificaciones y emails." "Node.js Controller"
                analyticsController = component "Controlador de Analytics" "Procesa métricas de uso y suscripciones." "Node.js Controller"
            }
        }

        # Relaciones de containers
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        api -> database "Lee/escribe datos"
        api -> paymentGateway "Procesa pagos"
        api -> contentDelivery "Entrega contenido"

        # Relaciones de componentes con la base de datos
        authController -> database "Verifica credenciales"
        subscriptionController -> database "Lee/escribe suscripciones"
        contentController -> database "Verifica suscripción"
        notificationController -> database "Lee datos usuario"
        analyticsController -> database "Procesa métricas"

        # Relaciones de componentes con sistemas externos
        paymentController -> paymentGateway "Cobra recurrentemente"
        contentController -> contentDelivery "Entrega contenido"
        
        # Relaciones entre componentes internos
        subscriptionController -> paymentController "Procesa pago"
        subscriptionController -> notificationController "Envía notificaciones"
        analyticsController -> subscriptionController "Obtiene datos"
        
        # Relaciones de webApp y mobileApp con componentes
        webApp -> authController "Autenticación de usuario"
        webApp -> subscriptionController "Gestiona suscripciones"
        webApp -> contentController "Accede a contenido"
        webApp -> analyticsController "Consulta estadísticas"
        
        mobileApp -> authController "Autenticación de usuario"
        mobileApp -> subscriptionController "Gestiona suscripciones"
        mobileApp -> contentController "Accede a contenido"
        mobileApp -> notificationController "Recibe notificaciones"
    }

    views {
        component api {
            include *
            include paymentGateway
            include contentDelivery
            include webApp
            include mobileApp
            include database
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
            }
            element "Web Browser" {
                shape webbrowser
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