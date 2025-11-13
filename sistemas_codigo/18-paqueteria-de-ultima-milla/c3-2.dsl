workspace {

    model {
        mapsService = softwareSystem "Servicio de Mapas" "Sistema para navegación y optimización de rutas." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para actualizaciones de entrega." "External"
        logisticsPlatform = softwareSystem "Plataforma Logística" "Sistema externo para gestión de inventario y envíos." "External"
        
        lastMileDelivery = softwareSystem "Paquetería de última milla" "Sistema de seguimiento y entrega de paquetes desde el centro de distribución al cliente final." {
            senderPortal = container "Portal de Remitente" "Interfaz para crear envíos." "React" "Web Browser"
            trackingApp = container "App de Seguimiento" "Interfaz móvil para rastrear paquetes." "React Native" {
                packageTracker = component "Rastreador de Paquetes" "Muestra ubicación y estado del paquete." "React Native Component"
                deliveryNotifier = component "Notificador de Entrega" "Envía alertas de estado." "React Native Component"
                proofOfDelivery = component "Prueba de Entrega" "Captura firma o foto de entrega." "React Native Component"
                rescheduleOption = component "Opción de Reprogramar" "Permite cambiar fecha de entrega." "React Native Component"
            }
            carrierApp = container "App de Transportista" "Interfaz para gestionar entregas." "React Native" "Mobile App"
            api = container "API de Paquetería" "Maneja envíos, seguimiento y entregas." "Node.js"
            database = container "Base de Datos" "Almacena envíos, usuarios y rutas." "PostgreSQL" "Database"
        }
        
        senderPortal -> api "Envía solicitudes"
        trackingApp -> api "Envía solicitudes"
        carrierApp -> api "Envía solicitudes"
        packageTracker -> api "Consulta estado"
        deliveryNotifier -> api "Recibe notificaciones"
        proofOfDelivery -> api "Envía confirmación"
        rescheduleOption -> api "Cambia fecha"
        api -> database "Lee/escribe datos"
        api -> mapsService "Optimiza rutas"
        api -> notificationService "Envía actualizaciones"
        api -> logisticsPlatform "Coordina envíos"
    }

    views {
        component trackingApp {
            include *
            include mapsService
            include notificationService
            include logisticsPlatform
            include senderPortal
            include carrierApp
            include database
            exclude lastMileDelivery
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