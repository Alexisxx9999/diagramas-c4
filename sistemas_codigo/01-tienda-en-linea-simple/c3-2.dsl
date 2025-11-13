workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema externo para procesar pagos." "External"

        tiendaEnLinea = softwareSystem "Tienda en Línea Simple" "Plataforma donde una sola empresa ofrece sus productos directamente al cliente, con carrito de compras y pasarela de pago." {
            webApp = container "Aplicación Web" "Interfaz web para navegar productos y realizar compras." "React" "Web Browser" {
                tags "WebApp"
            }
            api = container "API de Tienda" "Maneja lógica de negocio, carrito y pagos." "Node.js" "API" {
                productController = component "Controlador de Productos" "Gestiona operaciones CRUD de productos." "Node.js Controller"
                cartController = component "Controlador de Carrito" "Maneja adición, eliminación y actualización de items en carrito." "Node.js Controller"
                paymentController = component "Controlador de Pagos" "Integra con pasarela de pago." "Node.js Controller"
                orderController = component "Controlador de Pedidos" "Procesa y confirma pedidos." "Node.js Controller"
            }
            database = container "Base de Datos" "Almacena productos, usuarios y pedidos." "PostgreSQL" {
                tags "Database"
            }
        }

        webApp -> productController "Solicita productos"
        webApp -> cartController "Gestiona carrito"
        webApp -> paymentController "Procesa pagos"
        webApp -> orderController "Confirma pedidos"
        productController -> database "Lee productos"
        cartController -> database "Lee/escribe carrito"
        paymentController -> paymentGateway "Procesa pago"
        paymentController -> orderController "Confirma pedido"
        orderController -> database "Guarda pedido"
    }

    views {
        component api {
            include *
            include paymentGateway
            include webApp
            exclude tiendaEnLinea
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

            # API de Tienda (contenedor en foco) - VERDE OSCURO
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
            element "WebApp" {
                shape WebBrowser
            }
        }
    }

}