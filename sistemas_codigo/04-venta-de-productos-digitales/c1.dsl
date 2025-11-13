workspace {

    model {
        user = person "Usuario" "Usuario que compra productos digitales descargables."
        digitalStore = softwareSystem "Venta de Productos Digitales" "Sistema de comercialización de bienes intangibles descargables o en línea."
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema externo para procesar pagos." "Existing System"
        downloadService = softwareSystem "Servicio de Descargas" "Sistema para entrega de archivos digitales." "Existing System"
        fileStorage = softwareSystem "Almacenamiento de Archivos" "Sistema para guardar archivos digitales." "Existing System"

        user -> digitalStore "Compra productos digitales"
        digitalStore -> paymentGateway "Procesa pagos"
        digitalStore -> downloadService "Entrega archivos"
        digitalStore -> fileStorage "Almacena archivos"
    }

    views {
        systemContext digitalStore {
            include *
            autoLayout lr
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
            element "Existing System" {
                background #999999
                color #ffffff
            }
        }
    }

}
