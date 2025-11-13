workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema externo para procesar pagos." "External"
        downloadService = softwareSystem "Servicio de Descargas" "Sistema para entrega de archivos digitales." "External"
        fileStorage = softwareSystem "Almacenamiento de Archivos" "Guarda archivos digitales para descarga." "External"

        digitalStore = softwareSystem "Venta de Productos Digitales" "Sistema de comercialización de bienes intangibles descargables o en línea." {
            webApp = container "Aplicación Web" "Interfaz web para navegar y comprar productos digitales." "React" "Web Browser"
            database = container "Base de Datos" "Almacena productos, usuarios y transacciones." "PostgreSQL" "Database"

            api = container "API de Tienda Digital" "Maneja lógica de negocio, pagos y entregas." "Node.js/Express" {
                productController = component "Controlador de Productos" "Gestiona catálogo y detalles de productos." "Node.js Controller"
                cartController = component "Controlador de Carrito" "Maneja adición y eliminación de items." "Node.js Controller"
                paymentController = component "Controlador de Pagos" "Integra con pasarela de pago." "Node.js Controller"
                downloadController = component "Controlador de Descargas" "Genera enlaces seguros de descarga." "Node.js Controller"
            }
        }

        webApp -> api "Envía solicitudes"
        webApp -> productController "Solicita productos"
        webApp -> cartController "Gestiona carrito"
        webApp -> paymentController "Procesa pagos"
        webApp -> downloadController "Descarga productos"
        productController -> database "Lee productos"
        cartController -> database "Lee/escribe carrito"
        paymentController -> paymentGateway "Procesa pago"
        downloadController -> database "Verifica compra"
        downloadController -> fileStorage "Accede archivos"
        downloadController -> downloadService "Entrega archivos"
    }

    views {
        component api {
            include *
            include paymentGateway
            include downloadService
            include fileStorage
            include webApp
            exclude digitalStore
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