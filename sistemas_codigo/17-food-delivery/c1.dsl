workspace {

    model {
        user = person "Usuario" "Usuario que hace, recibe o entrega pedidos de comida."
        foodDelivery = softwareSystem "Food delivery" "Plataforma que conecta usuarios, restaurantes y repartidores para pedidos en línea."
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar pagos de pedidos." "Existing System"
        mapsService = softwareSystem "Servicio de Mapas" "Sistema para navegación y ubicación GPS." "Existing System"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para notificaciones push de pedidos." "Existing System"

        user -> foodDelivery "Hace, recibe o entrega pedidos"
        foodDelivery -> paymentGateway "Procesa pagos"
        foodDelivery -> mapsService "Proporciona navegación"
        foodDelivery -> notificationService "Envía notificaciones"
    }

    views {
        systemContext foodDelivery {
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
