workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema externo para procesar pagos." "External"
        deliveryService = softwareSystem "Servicio de Entrega" "Sistema externo para entregas programadas." "External"

        supermarketOnline = softwareSystem "Supermercado Online" "Plataforma de pedidos de productos de consumo masivo con entregas programadas." {
            webApp = container "Aplicación Web" "Interfaz web para navegar catálogo y hacer pedidos." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para compras rápidas." "React Native" "Mobile App"
            database = container "Base de Datos" "Almacena productos, usuarios y pedidos." "PostgreSQL" "Database"
            inventorySystem = container "Sistema de Inventario" "Gestiona stock y disponibilidad." "Container" "InventorySystem" {
                stockTracker = component "Rastreador de Stock" "Monitorea niveles de inventario en tiempo real." "Inventory Component"
                supplierManager = component "Gestor de Proveedores" "Maneja relaciones con proveedores y pedidos." "Inventory Component"
                inventoryAnalytics = component "Analíticas de Inventario" "Genera reportes y predicciones de demanda." "Inventory Component"
                reorderSystem = component "Sistema de Reorden" "Automatiza pedidos de reabastecimiento." "Inventory Component"
            }

            api = container "API del Supermercado" "Maneja lógica de negocio, inventario y pedidos." "Node.js/Express" {
                productController = component "Controlador de Productos" "Gestiona catálogo y búsqueda de productos." "Node.js Controller"
                cartController = component "Controlador de Carrito" "Maneja adición, eliminación y modificación de items." "Node.js Controller"
                orderController = component "Controlador de Pedidos" "Procesa y confirma pedidos." "Node.js Controller"
                paymentController = component "Controlador de Pagos" "Integra con pasarela de pago." "Node.js Controller"
                deliveryController = component "Controlador de Entregas" "Programa y rastrea entregas." "Node.js Controller"
            }
        }

        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        productController -> database "Lee productos"
        productController -> stockTracker "Verifica stock"
        cartController -> database "Lee/escribe carrito"
        orderController -> database "Guarda pedido"
        orderController -> paymentController "Procesa pago"
        paymentController -> paymentGateway "Cobra"
        orderController -> deliveryController "Programa entrega"
        deliveryController -> deliveryService "Coordina entrega"
        stockTracker -> database "Actualiza stock"
        supplierManager -> database "Gestiona proveedores"
        inventoryAnalytics -> database "Lee datos para reportes"
        reorderSystem -> supplierManager "Solicita reorden"
        reorderSystem -> stockTracker "Monitorea niveles"
    }

    views {
        component inventorySystem {
            include *
            include paymentGateway
            include deliveryService
            include webApp
            include mobileApp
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
            element "Web Browser" {
                shape WebBrowser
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