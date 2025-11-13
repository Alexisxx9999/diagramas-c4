workspace {

    model {
        mapsService = softwareSystem "Servicio de Mapas" "Sistema para navegación y ubicación GPS." "External"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar pagos de pedidos." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para notificaciones push de pedidos." "External"
        
        foodDelivery = softwareSystem "Food delivery" "Plataforma que conecta usuarios, restaurantes y repartidores para pedidos en línea." {
            customerApp = container "App de Cliente" "Interfaz móvil para hacer pedidos." "React Native" "Mobile App"
            restaurantApp = container "App de Restaurante" "Interfaz para gestionar pedidos." "React" "Web Browser" {
                orderManager = component "Gestor de Pedidos" "Muestra pedidos entrantes y permite gestión." "React Component"
                menuEditor = component "Editor de Menú" "Permite actualizar menú y precios." "React Component"
                analyticsDashboard = component "Panel de Analytics" "Muestra estadísticas de ventas y pedidos." "React Component"
                deliveryTracker = component "Rastreador de Entregas" "Muestra estado de entregas en tiempo real." "React Component"
            }
            deliveryApp = container "App de Repartidor" "Interfaz móvil para entregas." "React Native" "Mobile App"
            api = container "API de Food Delivery" "Maneja pedidos, matching y pagos." "Node.js"
            database = container "Base de Datos" "Almacena pedidos, usuarios y transacciones." "PostgreSQL" "Database"
        }
        
        customerApp -> api "Envía pedido"
        deliveryApp -> api "Actualiza estado"
        restaurantApp -> api "Envía solicitudes"
        orderManager -> api "Acepta/rechaza pedidos"
        menuEditor -> api "Actualiza menú"
        analyticsDashboard -> api "Obtiene datos"
        deliveryTracker -> api "Consulta estado"
        api -> database "Lee/escribe datos"
        api -> mapsService "Calcula rutas"
        api -> paymentGateway "Procesa pagos"
        api -> notificationService "Envía notificaciones"
    }

    views {
        component restaurantApp {
            include *
            include mapsService
            include paymentGateway
            include notificationService
            include customerApp
            include deliveryApp
            include database
            exclude foodDelivery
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