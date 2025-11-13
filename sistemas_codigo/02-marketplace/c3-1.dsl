workspace {
    model {
        searchEngine = softwareSystem "Motor de Búsqueda" "Indexa y busca productos eficientemente." "External"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema externo para procesar pagos." "External"
        shippingService = softwareSystem "Servicio de Envío" "Sistema externo para gestionar entregas." "External"
        marketplace = softwareSystem "Marketplace" "Portal donde distintos vendedores ofrecen productos y gestionan ventas a múltiples compradores." {
            webApp = container "Aplicación Web" "Interfaz web para compradores y vendedores." "React" "Web Browser"
            sellerPortal = container "Portal de Vendedor" "Herramientas para gestión de productos y ventas." "Vue.js" "Web Browser"
            database = container "Base de Datos" "Almacena productos, usuarios, pedidos y transacciones." "PostgreSQL" "Database"
            api = container "API del Marketplace" "Maneja lógica de negocio, productos y transacciones." "Node.js/Express" {
                productController = component "Controlador de Productos" "Gestiona operaciones CRUD de productos." "Node.js Controller"
                searchController = component "Controlador de Búsqueda" "Maneja búsquedas y filtros de productos." "Node.js Controller"
                cartController = component "Controlador de Carrito" "Maneja adición, eliminación y actualización de items en carrito." "Node.js Controller"
                paymentController = component "Controlador de Pagos" "Integra con pasarela de pago." "Node.js Controller"
                orderController = component "Controlador de Pedidos" "Procesa y confirma pedidos." "Node.js Controller"
                sellerController = component "Controlador de Vendedores" "Gestiona perfiles y comisiones de vendedores." "Node.js Controller"
            }
        }
        
        # Relaciones de containers
        webApp -> api "Envía solicitudes"
        sellerPortal -> api "Envía solicitudes"
        api -> database "Lee/escribe datos"
        api -> searchEngine "Busca productos"
        api -> paymentGateway "Procesa pagos"
        api -> shippingService "Coordina envíos"
        
        # Relaciones de componentes con la base de datos
        productController -> database "Lee/escribe productos"
        searchController -> database "Lee productos"
        cartController -> database "Lee/escribe carrito"
        orderController -> database "Guarda pedido"
        sellerController -> database "Actualiza vendedor"
        
        # Relaciones de componentes con sistemas externos
        searchController -> searchEngine "Busca productos"
        paymentController -> paymentGateway "Procesa pago"
        orderController -> shippingService "Solicita envío"
        
        # Relaciones entre componentes internos
        webApp -> productController "Consulta productos"
        webApp -> searchController "Realiza búsquedas"
        webApp -> cartController "Gestiona carrito"
        sellerPortal -> productController "Gestiona productos"
        sellerPortal -> sellerController "Gestiona perfil"
        cartController -> orderController "Crea pedido"
        paymentController -> orderController "Confirma pedido"
        orderController -> sellerController "Notifica venta"
    }
    
    views {
        component api {
            include *
            include searchEngine
            include paymentGateway
            include shippingService
            include webApp
            include sellerPortal
            include database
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
            }
            element "Web Browser" {
                shape webbrowser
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