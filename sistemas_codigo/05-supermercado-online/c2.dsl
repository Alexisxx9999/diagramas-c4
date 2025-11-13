workspace {

    model {
        customer = person "Cliente" "Usuario que compra productos de consumo masivo con entregas programadas."
        supermarketOnline = softwareSystem "Supermercado Online" "Plataforma de pedidos de productos de consumo masivo con entregas programadas." {
            webApp = container "Aplicación Web" "Interfaz web para navegar catálogo y hacer pedidos." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para compras rápidas." "React Native" "Mobile App"
            api = container "API del Supermercado" "Maneja lógica de negocio, inventario y pedidos." "Node.js" "Container"
            database = container "Base de Datos" "Almacena productos, usuarios y pedidos." "PostgreSQL" "Database"
            inventorySystem = container "Sistema de Inventario" "Gestiona stock y disponibilidad." "Container"
        }
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema externo para procesar pagos." "External"
        deliveryService = softwareSystem "Servicio de Entrega" "Sistema externo para entregas programadas." "External"

        customer -> webApp "Navega y hace pedidos"
        customer -> mobileApp "Compra rápida"
        webApp -> api "Envía pedidos"
        mobileApp -> api "Envía pedidos"
        api -> database "Lee/escribe datos"
        api -> inventorySystem "Verifica stock"
        api -> paymentGateway "Procesa pagos"
        api -> deliveryService "Programa entregas"
    }

    views {
        container supermarketOnline {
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