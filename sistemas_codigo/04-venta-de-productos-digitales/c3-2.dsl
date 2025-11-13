workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema externo para procesar pagos." "External"
        downloadService = softwareSystem "Servicio de Descargas" "Sistema para entrega de archivos digitales." "External"
        fileStorage = softwareSystem "Almacenamiento de Archivos" "Guarda archivos digitales para descarga." "External"

        digitalStore = softwareSystem "Venta de Productos Digitales" "Sistema de comercialización de bienes intangibles descargables o en línea." {
            webApp = container "Aplicación Web" "Interfaz web para navegar y comprar productos digitales." "React" "Web Browser" {
                productCatalog = component "Catálogo de Productos" "Muestra productos disponibles con filtros y búsqueda." "React Component"
                shoppingCart = component "Carrito de Compras" "Gestiona items seleccionados antes de compra." "React Component"
                checkoutForm = component "Formulario de Checkout" "Captura datos de pago y dirección." "React Component"
                downloadManager = component "Gestor de Descargas" "Permite descargar productos comprados." "React Component"
            }
            api = container "API de Tienda Digital" "Maneja lógica de negocio, pagos y entregas." "Node.js/Express"
            database = container "Base de Datos" "Almacena productos, usuarios y transacciones." "PostgreSQL" "Database"
        }

        productCatalog -> api "Solicita productos"
        shoppingCart -> api "Gestiona carrito"
        checkoutForm -> api "Procesa pago"
        downloadManager -> api "Solicita descarga"
        api -> database "Lee/escribe datos"
        api -> fileStorage "Accede archivos"
        api -> paymentGateway "Procesa pagos"
        api -> downloadService "Entrega archivos"
    }

    views {
        component webApp {
            include *
            include api
            include database
            include paymentGateway
            include downloadService
            include fileStorage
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