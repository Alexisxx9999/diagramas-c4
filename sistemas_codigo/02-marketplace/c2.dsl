workspace {

    model {
        # Personas
        buyer = person "Comprador" "Usuario que busca y compra productos en el marketplace."
        seller = person "Vendedor" "Usuario que ofrece productos para venta en el marketplace."

        # Sistemas externos
        searchEngine = softwareSystem "Motor de Búsqueda" "Indexa y busca productos eficientemente." "External"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema externo para procesar pagos." "External"
        shippingService = softwareSystem "Servicio de Envío" "Sistema externo para gestionar entregas." "External"

        # Sistema principal con contenedores
        marketplace = softwareSystem "Marketplace" "Portal donde distintos vendedores ofrecen productos y gestionan ventas a múltiples compradores." {
            webApp = container "Aplicación Web" "Interfaz web para compradores y vendedores." "React" "Web Browser"
            sellerPortal = container "Portal de Vendedor" "Herramientas para gestión de productos y ventas." "Vue.js" "Web Browser"
            api = container "API del Marketplace" "Maneja lógica de negocio, productos y transacciones." "Node.js" "API"
            database = container "Base de Datos" "Almacena productos, usuarios, pedidos y transacciones." "PostgreSQL" "Database"
        }

        # Relaciones
        buyer -> webApp "Busca y compra productos" "HTTPS"
        seller -> sellerPortal "Gestiona productos y ventas" "HTTPS"
        webApp -> api "Solicitudes de búsqueda y compra" "HTTPS/REST"
        sellerPortal -> api "Gestión de productos" "HTTPS/REST"
        api -> database "Lee/escribe datos" "SQL"
        api -> searchEngine "Indexa y busca productos" "HTTPS/API"
        api -> paymentGateway "Procesa pagos" "HTTPS/API"
        api -> shippingService "Coordina envíos" "HTTPS/API"
    }

    views {
        container marketplace {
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