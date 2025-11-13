workspace {

    model {
        buyer = person "Comprador" "Usuario que compra productos digitales descargables."
        digitalStore = softwareSystem "Venta de Productos Digitales" "Sistema de comercialización de bienes intangibles descargables o en línea." {
            webApp = container "Aplicación Web" "Interfaz web para navegar y comprar productos digitales." "React" "Web Browser"
            api = container "API de Tienda Digital" "Maneja lógica de negocio, pagos y entregas." "Node.js" "Container"
            database = container "Base de Datos" "Almacena productos, usuarios y transacciones." "PostgreSQL" "Database"
        }
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema externo para procesar pagos." "External"
        downloadService = softwareSystem "Servicio de Descargas" "Sistema para entrega de archivos digitales." "External"
        fileStorage = softwareSystem "Almacenamiento de Archivos" "Guarda archivos digitales para descarga." "External"

        buyer -> webApp "Navega y compra productos"
        webApp -> api "Envía solicitudes de compra"
        api -> database "Lee/escribe datos"
        api -> paymentGateway "Procesa pagos"
        api -> fileStorage "Almacena archivos"
        api -> downloadService "Genera enlaces de descarga"
    }

    views {
        container digitalStore {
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