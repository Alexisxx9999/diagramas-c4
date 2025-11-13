workspace {

    model {
        user = person "Usuario" "Persona que puede actuar como comprador o vendedor en el marketplace"
        
        marketplace = softwareSystem "Marketplace" "Portal donde distintos vendedores ofrecen productos y gestionan ventas a múltiples compradores." {
            webApp = container "Aplicación Web" "Interfaz de usuario del marketplace" "React/Next.js" {
                buyerUI = component "Interfaz de Comprador" "Permite buscar y comprar productos"
                sellerUI = component "Interfaz de Vendedor" "Permite gestionar productos y ventas"
            }
            apiGateway = container "API Gateway" "Punto de entrada para todas las peticiones" "Node.js/Express"
            productService = container "Servicio de Productos" "Gestiona el catálogo de productos" "Java/Spring Boot"
            orderService = container "Servicio de Pedidos" "Gestiona las órdenes de compra" "Java/Spring Boot"
            database = container "Base de Datos" "Almacena información de productos, usuarios y pedidos" "PostgreSQL" "Database"
        }
        
        searchEngine = softwareSystem "Motor de Búsqueda" "Sistema para indexación y búsqueda de productos." "Existing System"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema externo para procesar pagos." "Existing System"
        shippingService = softwareSystem "Servicio de Envío" "Sistema externo para gestionar entregas." "Existing System"

        # C1 - Relaciones a nivel de contexto
        user -> marketplace "Busca, compra, ofrece y gestiona productos"
        marketplace -> searchEngine "Indexa y busca productos"
        marketplace -> paymentGateway "Procesa pagos"
        marketplace -> shippingService "Coordina envíos"
        
        # C2 - Relaciones a nivel de contenedores (aquí diferencias roles)
        user -> webApp "Usa" "HTTPS"
        webApp -> apiGateway "Realiza llamadas API" "JSON/HTTPS"
        apiGateway -> productService "Consulta/actualiza productos"
        apiGateway -> orderService "Crea/consulta pedidos"
        productService -> database "Lee/escribe" "JDBC"
        orderService -> database "Lee/escribe" "JDBC"
        orderService -> paymentGateway "Procesa pagos" "REST API"
        orderService -> shippingService "Coordina envíos" "REST API"
    }

    views {
        # Vista C1 - Contexto del Sistema
        systemContext marketplace "SystemContext" {
            include *
            autoLayout lr
            description "Diagrama de contexto del Marketplace mostrando usuarios y sistemas externos"
        }
        
        # Vista C2 - Contenedores
        container marketplace "Containers" {
            include *
            autoLayout lr
            description "Diagrama de contenedores mostrando la arquitectura interna del Marketplace"
        }
        
        # Vista C3 - Componentes (ejemplo con Web App)
        component webApp "Components" {
            include *
            autoLayout lr
            description "Componentes de la aplicación web separados por rol"
        }

        styles {
            element "Software System" {
                background #1168bd
                color #ffffff
            }
            element "Container" {
                background #438dd5
                color #ffffff
            }
            element "Component" {
                background #85bbf0
                color #000000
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
            element "Database" {
                shape cylinder
            }
        }
    }

}