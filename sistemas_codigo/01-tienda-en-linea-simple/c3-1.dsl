workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema externo para procesar pagos." "External"

        tiendaEnLinea = softwareSystem "Tienda en Línea Simple" "Plataforma donde una sola empresa ofrece sus productos directamente al cliente, con carrito de compras y pasarela de pago." {
            webApp = container "Aplicación Web" "Interfaz web para navegar productos y realizar compras." "React" "Web Browser" {
                productList = component "Lista de Productos" "Muestra productos disponibles." "React Component"
                shoppingCart = component "Carrito de Compras" "Gestiona items en carrito." "React Component"
                paymentForm = component "Formulario de Pago" "Captura información de pago." "React Component"
            }
            api = container "API de Tienda" "Maneja lógica de negocio, carrito y pagos." "Node.js" "API"
            database = container "Base de Datos" "Almacena productos, usuarios y pedidos." "PostgreSQL" "Database"
        }

        productList -> api "Solicita productos"
        shoppingCart -> api "Gestiona carrito"
        paymentForm -> api "Procesa pago"

        api -> database "Lee/escribe datos"
        api -> paymentGateway "Procesa pagos"
    }

    views {
        component webApp {
            include *
            include paymentGateway
            include database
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
            element "WebApp" {
                shape WebBrowser
            }
        }
    }

}