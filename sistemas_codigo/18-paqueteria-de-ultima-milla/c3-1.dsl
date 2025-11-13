workspace {

    model {
        mapsService = softwareSystem "Servicio de Mapas" "Sistema para navegación y optimización de rutas." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para actualizaciones de entrega." "External"
        logisticsPlatform = softwareSystem "Plataforma Logística" "Sistema externo para gestión de inventario y envíos." "External"
        
        lastMileDelivery = softwareSystem "Paquetería de última milla" "Sistema de seguimiento y entrega de paquetes desde el centro de distribución al cliente final." {
            senderPortal = container "Portal de Remitente" "Interfaz para crear envíos." "React" "Web Browser"
            trackingApp = container "App de Seguimiento" "Interfaz móvil para rastrear paquetes." "React Native" "Mobile App"
            carrierApp = container "App de Transportista" "Interfaz para gestionar entregas." "React Native" "Mobile App"
            api = container "API de Paquetería" "Maneja envíos, seguimiento y entregas." "Node.js" {
                shipmentController = component "Controlador de Envíos" "Gestiona creación y seguimiento de envíos." "Controller"
                routeController = component "Controlador de Rutas" "Optimiza rutas de entrega." "Controller"
                deliveryController = component "Controlador de Entregas" "Maneja asignación y confirmación de entregas." "Controller"
                notificationController = component "Controlador de Notificaciones" "Envía actualizaciones a usuarios." "Controller"
                trackingController = component "Controlador de Seguimiento" "Proporciona información de ubicación." "Controller"
            }
            database = container "Base de Datos" "Almacena envíos, usuarios y rutas." "PostgreSQL" "Database"
        }
        
        senderPortal -> api "Envía solicitudes"
        trackingApp -> api "Envía solicitudes"
        carrierApp -> api "Envía solicitudes"
        senderPortal -> shipmentController "Crea envíos"
        senderPortal -> routeController "Consulta rutas"
        trackingApp -> trackingController "Rastrea paquetes"
        trackingApp -> notificationController "Recibe notificaciones"
        carrierApp -> deliveryController "Gestiona entregas"
        carrierApp -> routeController "Obtiene rutas"
        carrierApp -> notificationController "Envía actualizaciones"
        shipmentController -> database "Guarda envío"
        routeController -> mapsService "Calcula rutas"
        deliveryController -> database "Actualiza estado"
        notificationController -> notificationService "Envía notificaciones"
        trackingController -> database "Lee ubicación"
        shipmentController -> logisticsPlatform "Coordina envío"
    }

    views {
        component api {
            include *
            include mapsService
            include notificationService
            include logisticsPlatform
            include senderPortal
            include trackingApp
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