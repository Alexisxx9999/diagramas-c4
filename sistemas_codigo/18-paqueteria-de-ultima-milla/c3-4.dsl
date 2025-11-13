workspace {

    model {
        mapsService = softwareSystem "Servicio de Mapas" "Sistema para navegación y optimización de rutas." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para actualizaciones de entrega." "External"
        logisticsPlatform = softwareSystem "Plataforma Logística" "Sistema externo para gestión de inventario y envíos." "External"
        
        lastMileDelivery = softwareSystem "Paquetería de última milla" "Sistema de seguimiento y entrega de paquetes desde el centro de distribución al cliente final." {
            senderPortal = container "Portal de Remitente" "Interfaz para crear envíos." "React" "Web Browser" {
                shipmentForm = component "Formulario de Envío" "Permite ingresar datos del paquete y destinatario." "React Component"
                addressValidator = component "Validador de Dirección" "Verifica direcciones de envío y entrega." "React Component"
                costCalculator = component "Calculador de Costos" "Calcula tarifas según distancia y peso." "React Component"
                shipmentTracker = component "Rastreador de Envío" "Muestra estado del envío en tiempo real." "React Component"
            }
            trackingApp = container "App de Seguimiento" "Interfaz móvil para rastrear paquetes." "React Native" "Mobile App"
            carrierApp = container "App de Transportista" "Interfaz para gestionar entregas." "React Native" "Mobile App"
            api = container "API de Paquetería" "Maneja envíos, seguimiento y entregas." "Node.js"
            database = container "Base de Datos" "Almacena envíos, usuarios y rutas." "PostgreSQL" "Database"
        }
        
        senderPortal -> api "Envía solicitudes"
        trackingApp -> api "Consulta estado"
        carrierApp -> api "Actualiza estado"
        shipmentForm -> api "Crea envío"
        addressValidator -> api "Valida dirección"
        costCalculator -> api "Calcula tarifa"
        shipmentTracker -> api "Consulta estado"
        api -> database "Lee/escribe datos"
        api -> mapsService "Optimiza rutas"
        api -> notificationService "Envía notificaciones"
        api -> logisticsPlatform "Coordina envíos"
    }

    views {
        component senderPortal {
            include *
            include mapsService
            include notificationService
            include logisticsPlatform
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