workspace {

    model {
        # Personas
        customer = person "Cliente" "Usuario que compra productos en la tienda en línea."

        # Sistemas externos
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema externo para procesar pagos." "External"

        # Sistema principal con contenedores
        tiendaEnLinea = softwareSystem "Tienda en Línea Simple" "Plataforma donde una sola empresa ofrece sus productos directamente al cliente, con carrito de compras y pasarela de pago." {
            webApp = container "Aplicación Web" "Interfaz web para navegar productos y realizar compras." "React" "Web Browser"
            api = container "API de Tienda" "Maneja lógica de negocio, carrito y pagos." "Node.js" "API"
            database = container "Base de Datos" "Almacena productos, usuarios y pedidos." "PostgreSQL" "Database"
        }

        # Relaciones
        customer -> webApp "Navega y compra productos" "HTTPS"
        webApp -> api "Envía solicitudes de compra" "HTTPS/REST"
        api -> database "Lee/escribe datos de productos y pedidos" "SQL"
        api -> paymentGateway "Procesa pagos" "HTTPS/API"
    }

    views {
        container tiendaEnLinea {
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