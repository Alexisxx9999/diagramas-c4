workspace {

    model {
        customer = person "Cliente" "Usuario que pide comida en línea."
        restaurant = person "Restaurante" "Usuario que ofrece comida para entrega."
        deliveryPerson = person "Repartidor" "Usuario que entrega pedidos."
        foodDelivery = softwareSystem "Food delivery" "Plataforma que conecta usuarios, restaurantes y repartidores para pedidos en línea." {
            customerApp = container "App de Cliente" "Interfaz móvil para hacer pedidos." "React Native" "Mobile App"
            restaurantApp = container "App de Restaurante" "Interfaz para gestionar pedidos." "React" "Web Browser"
            deliveryApp = container "App de Repartidor" "Interfaz móvil para entregas." "React Native" "Mobile App"
            api = container "API de Food Delivery" "Maneja pedidos, matching y pagos." "Node.js" "Container"
            database = container "Base de Datos" "Almacena pedidos, usuarios y transacciones." "PostgreSQL" "Database"
        }
        mapsService = softwareSystem "Servicio de Mapas" "Sistema para navegación y ubicación GPS." "External"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar pagos de pedidos." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para notificaciones push de pedidos." "External"

        customer -> customerApp "Hace pedidos"
        restaurant -> restaurantApp "Gestiona pedidos"
        deliveryPerson -> deliveryApp "Acepta entregas"
        customerApp -> api "Envía pedido"
        restaurantApp -> api "Confirma pedido"
        deliveryApp -> api "Actualiza estado"
        api -> database "Lee/escribe datos"
        api -> mapsService "Calcula rutas"
        api -> paymentGateway "Procesa pagos"
        api -> notificationService "Envía notificaciones"
    }

    views {
        container foodDelivery {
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