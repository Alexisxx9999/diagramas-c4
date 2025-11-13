workspace {

    model {
        sender = person "Remitente" "Usuario que envía paquetes."
        recipient = person "Destinatario" "Usuario que recibe paquetes."
        carrier = person "Transportista" "Usuario que entrega paquetes."
        lastMileDelivery = softwareSystem "Paquetería de última milla" "Sistema de seguimiento y entrega de paquetes desde el centro de distribución al cliente final." {
            senderPortal = container "Portal de Remitente" "Interfaz para crear envíos." "React" "Web Browser"
            trackingApp = container "App de Seguimiento" "Interfaz móvil para rastrear paquetes." "React Native" "Mobile App"
            carrierApp = container "App de Transportista" "Interfaz para gestionar entregas." "React Native" "Mobile App"
            api = container "API de Paquetería" "Maneja envíos, seguimiento y entregas." "Node.js" "Container"
            database = container "Base de Datos" "Almacena envíos, usuarios y rutas." "PostgreSQL" "Database"
        }
        mapsService = softwareSystem "Servicio de Mapas" "Sistema para navegación y optimización de rutas." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para actualizaciones de entrega." "External"
        logisticsPlatform = softwareSystem "Plataforma Logística" "Sistema externo para gestión de inventario y envíos." "External"

        sender -> senderPortal "Crea envíos"
        recipient -> trackingApp "Rastrea paquetes"
        carrier -> carrierApp "Gestiona entregas"
        senderPortal -> api "Crea envío"
        trackingApp -> api "Consulta estado"
        carrierApp -> api "Actualiza estado"
        api -> database "Lee/escribe datos"
        api -> mapsService "Optimiza rutas"
        api -> notificationService "Envía notificaciones"
        api -> logisticsPlatform "Coordina envíos"
    }

    views {
        container lastMileDelivery {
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