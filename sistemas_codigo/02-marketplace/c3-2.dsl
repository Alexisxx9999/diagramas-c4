workspace {

    model {
        buyer = person "Comprador" "Usuario que busca y compra productos en el marketplace."
        seller = person "Vendedor" "Usuario que ofrece productos para venta en el marketplace."
        searchEngine = softwareSystem "Motor de Búsqueda" "Indexa y busca productos eficientemente." "External"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema externo para procesar pagos." "External"
        shippingService = softwareSystem "Servicio de Envío" "Sistema externo para gestionar entregas." "External"

        marketplace = softwareSystem "Marketplace" "Portal donde distintos vendedores ofrecen productos y gestionan ventas a múltiples compradores." {
            webApp = container "Aplicación Web" "Interfaz web para compradores y vendedores." "React" "Web Browser" {
                tags "FocusContainer"
                productList = component "Lista de Productos" "Muestra productos disponibles." "React Component"
                searchBar = component "Barra de Búsqueda" "Permite buscar y filtrar productos." "React Component"
                shoppingCart = component "Carrito de Compras" "Gestiona items en carrito." "React Component"
                checkoutForm = component "Formulario de Checkout" "Captura información de pago y envío." "React Component"
            }
            sellerPortal = container "Portal de Vendedor" "Herramientas para gestión de productos y ventas." "Vue.js" "Web Browser"
            api = container "API del Marketplace" "Maneja lógica de negocio, productos y transacciones." "Node.js" "API"
            database = container "Base de Datos" "Almacena productos, usuarios, pedidos y transacciones." "PostgreSQL" "Database"
        }

        buyer -> webApp "Busca y compra productos"
        seller -> sellerPortal "Gestiona productos y ventas"
        productList -> api "Solicita productos"
        searchBar -> api "Busca productos"
        shoppingCart -> api "Gestiona carrito"
        checkoutForm -> api "Procesa pago"
        sellerPortal -> api "Gestión de productos"
        sellerPortal -> database "Actualiza productos"
        api -> database "Lee/escribe datos"
        api -> searchEngine "Indexa y busca productos"
        api -> paymentGateway "Procesa pagos"
        api -> shippingService "Coordina envíos"
    }

    views {
        container marketplace {
            include *
            autoLayout lr
        }

        component webApp {
            include *
            include searchEngine
            include paymentGateway
            include shippingService
            include sellerPortal
            include database
            exclude marketplace
            autoLayout tb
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
            element "Container" {
                background #438dd5
                color #ffffff
                border dashed
            }

            # Aplicación Web (contenedor en foco) - VERDE OSCURO
            element "FocusContainer" {
                background #2E7D32
                color #ffffff
                stroke #1B5E20
                strokeWidth 3
            }

            element "Component" {
                background #85bbf0
                color #000000
            }

            element "Database" {
                shape cylinder
                background #438dd5
                color #ffffff
            }
            element "Web Browser" {
                shape WebBrowser
                background #438dd5
                color #ffffff
            }
            element "API" {
                background #438dd5
                color #ffffff
            }
            element "External" {
                background #999999
                color #ffffff
            }
        }
    }

}