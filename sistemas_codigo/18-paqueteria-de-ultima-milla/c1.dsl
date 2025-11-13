workspace {

    model {
        user = person "Usuario" "Usuario que envía, recibe o entrega paquetes."
        lastMileDelivery = softwareSystem "Paquetería de última milla" "Sistema de seguimiento y entrega de paquetes desde el centro de distribución al cliente final."
        mapsService = softwareSystem "Servicio de Mapas" "Sistema para navegación y optimización de rutas." "Existing System"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para actualizaciones de entrega." "Existing System"
        logisticsPlatform = softwareSystem "Plataforma Logística" "Sistema externo para gestión de inventario y envíos." "Existing System"

        user -> lastMileDelivery "Envía, recibe o entrega paquetes"
        lastMileDelivery -> mapsService "Optimiza rutas"
        lastMileDelivery -> notificationService "Envía actualizaciones"
        lastMileDelivery -> logisticsPlatform "Coordina envíos"
    }

    views {
        systemContext lastMileDelivery {
            include *
            autoLayout lr
        }

        styles {
            element "Software System" {
                background #1168bd
                color #ffffff
            }
            element "Person" {
                shape person
                background #08427b
                color #ffffff
            }
            element "Existing System" {
                background #999999
                color #ffffff
            }
        }
    }

}
