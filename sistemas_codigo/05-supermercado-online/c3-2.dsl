workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema externo para procesar pagos." "External"
        deliveryService = softwareSystem "Servicio de Entrega" "Sistema externo para entregas programadas." "External"

        supermarketOnline = softwareSystem "Supermercado Online" "Plataforma de pedidos de productos de consumo masivo con entregas programadas." {
            webApp = container "Aplicación Web" "Interfaz web para navegar catálogo y hacer pedidos." "React" "Web Browser" {
                productCatalog = component "Catálogo de Productos" "Muestra productos disponibles con filtros y búsqueda." "React Component"
                shoppingCart = component "Carrito de Compras" "Gestiona adición y eliminación de items." "React Component"
                checkoutForm = component "Formulario de Checkout" "Captura datos de pago y entrega." "React Component"
                orderHistory = component "Historial de Pedidos" "Muestra pedidos anteriores." "React Component"
                deliveryTracker = component "Rastreador de Entregas" "Muestra estado de entregas." "React Component"
            }
            mobileApp = container "Aplicación Móvil" "App móvil para compras rápidas." "React Native" "Mobile App"
            database = container "Base de Datos" "Almacena productos, usuarios y pedidos." "PostgreSQL" "Database"
            inventorySystem = container "Sistema de Inventario" "Gestiona stock y disponibilidad." "Container" "InventorySystem"

            api = container "API del Supermercado" "Maneja lógica de negocio, inventario y pedidos." "Node.js/Express" {
                productController = component "Controlador de Productos" "Gestiona catálogo y búsqueda de productos." "Node.js Controller"
                cartController = component "Controlador de Carrito" "Maneja adición, eliminación y modificación de items." "Node.js Controller"
                orderController = component "Controlador de Pedidos" "Procesa y confirma pedidos." "Node.js Controller"
                paymentController = component "Controlador de Pagos" "Integra con pasarela de pago." "Node.js Controller"
                deliveryController = component "Controlador de Entregas" "Programa y rastrea entregas." "Node.js Controller"
            }
        }

        productCatalog -> productController "Busca productos"
        shoppingCart -> cartController "Gestiona carrito"
        checkoutForm -> orderController "Hace pedidos"
        checkoutForm -> paymentController "Procesa pagos"
        orderHistory -> orderController "Consulta pedidos"
        deliveryTracker -> deliveryController "Rastrea entregas"
        mobileApp -> api "Envía solicitudes"
        productController -> database "Lee productos"
        productController -> inventorySystem "Verifica stock"
        cartController -> database "Lee/escribe carrito"
        orderController -> database "Guarda pedido"
        orderController -> paymentController "Procesa pago"
        paymentController -> paymentGateway "Cobra"
        orderController -> deliveryController "Programa entrega"
        deliveryController -> deliveryService "Coordina entrega"
    }

    views {
        component webApp {
            include *
            include paymentGateway
            include deliveryService
            include mobileApp
            include inventorySystem
            include database
            exclude supermarketOnline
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
            element "InventorySystem" {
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