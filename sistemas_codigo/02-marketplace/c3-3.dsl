workspace {

    model {
        searchEngine = softwareSystem "Motor de Búsqueda" "Indexa y busca productos eficientemente." "External"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema externo para procesar pagos." "External"
        shippingService = softwareSystem "Servicio de Envío" "Sistema externo para gestionar entregas." "External"

        marketplace = softwareSystem "Marketplace" "Portal donde distintos vendedores ofrecen productos y gestionan ventas a múltiples compradores." {
            webApp = container "Aplicación Web" "Interfaz web para compradores y vendedores." "React" "Web Browser"
            database = container "Base de Datos" "Almacena productos, usuarios, pedidos y transacciones." "PostgreSQL" "Database"

            sellerPortal = container "Portal de Vendedor" "Herramientas para gestión de productos y ventas." "Vue.js" "Web Browser" {
                productManager = component "Gestor de Productos" "Permite crear y editar productos." "Vue.js Component"
                salesDashboard = component "Panel de Ventas" "Muestra estadísticas de ventas y ganancias." "Vue.js Component"
                inventoryControl = component "Control de Inventario" "Gestiona stock y disponibilidad." "Vue.js Component"
                orderManagement = component "Gestión de Pedidos" "Permite ver y gestionar pedidos." "Vue.js Component"
                paymentReports = component "Reportes de Pagos" "Muestra pagos recibidos y comisiones." "Vue.js Component"
            }

            api = container "API del Marketplace" "Maneja lógica de negocio, productos y transacciones." "Node.js/Express" {
                productController = component "Controlador de Productos" "Gestiona operaciones CRUD de productos." "Node.js Controller"
                searchController = component "Controlador de Búsqueda" "Maneja búsquedas y filtros de productos." "Node.js Controller"
                cartController = component "Controlador de Carrito" "Maneja adición, eliminación y actualización de items en carrito." "Node.js Controller"
                paymentController = component "Controlador de Pagos" "Integra con pasarela de pago." "Node.js Controller"
                orderController = component "Controlador de Pedidos" "Procesa y confirma pedidos." "Node.js Controller"
                sellerController = component "Controlador de Vendedores" "Gestiona perfiles y comisiones de vendedores." "Node.js Controller"
            }
        }

        productManager -> api "Guarda productos"
        salesDashboard -> api "Obtiene estadísticas"
        inventoryControl -> api "Actualiza stock"
        orderManagement -> api "Gestiona pedidos"
        paymentReports -> api "Obtiene reportes"
        webApp -> api "Solicitudes"

        productController -> database "Lee productos"
        searchController -> searchEngine "Busca productos"
        cartController -> database "Lee/escribe carrito"
        paymentController -> paymentGateway "Procesa pago"
        paymentController -> orderController "Confirma pedido"
        orderController -> database "Guarda pedido"
        sellerController -> database "Actualiza vendedor"
        api -> shippingService "Coordina envíos"
    }

    views {
        component sellerPortal {
            include *
            include searchEngine
            include paymentGateway
            include shippingService
            include webApp
            include database
            exclude marketplace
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
            element "Component" {
                background #85bbf0
                color #000000
            }
        }
    }

}