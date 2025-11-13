workspace {

    model {
        pharmacist = person "Farmacéutico" "Profesional que gestiona medicamentos."
        customer = person "Cliente" "Persona que compra medicamentos."

        pharmacyManagement = softwareSystem "Gestión de Farmacias" "Sistema para gestionar inventario de medicamentos, pedidos y ventas en farmacias." {
            webApp = container "Aplicación Web" "Interfaz web para gestión." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para pedidos." "React Native" "Mobile App"
            api = container "API de Farmacia" "Maneja inventario y ventas." "Node.js" "Container"
            database = container "Base de Datos" "Almacena medicamentos y ventas." "PostgreSQL" "Database"
        }

        supplierApi = softwareSystem "API de Proveedores" "Sistema para pedidos a proveedores." "External"
        regulatoryApi = softwareSystem "API Regulatoria" "Sistema para cumplimiento normativo." "External"

        pharmacist -> webApp "Gestiona inventario"
        customer -> mobileApp "Hace pedidos"
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        api -> database "Lee/escribe datos"
        api -> supplierApi "Hace pedidos"
        api -> regulatoryApi "Cumple regulaciones"
    }

    views {
        container pharmacyManagement {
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