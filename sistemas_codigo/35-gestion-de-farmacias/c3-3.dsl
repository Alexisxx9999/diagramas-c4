workspace {

    model {
        supplierApi = softwareSystem "API de Proveedores" "Sistema para pedidos a proveedores." "External"
        regulatoryApi = softwareSystem "API Regulatoria" "Sistema para cumplimiento normativo." "External"

        pharmacyManagement = softwareSystem "Gestión de Farmacias" "Sistema para gestionar inventario de medicamentos, pedidos y ventas en farmacias." {
            webApp = container "Aplicación Web" "Interfaz web para gestión." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para pedidos." "React Native" "Mobile App" {
                mobileInventory = component "Inventario Móvil" "Ve stock en móvil." "React Native Component"
                orderApp = component "App de Pedidos" "Hace pedidos desde móvil." "React Native Component"
                salesTracker = component "Rastreador de Ventas" "Registra ventas móviles." "React Native Component"
                regulationAlert = component "Alerta de Regulación" "Notifica cambios normativos." "React Native Component"
            }
            api = container "API de Farmacia" "Maneja inventario y ventas." "Node.js"
            database = container "Base de Datos" "Almacena medicamentos y ventas." "PostgreSQL" "Database"
        }

        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        mobileInventory -> api "Ve inventario"
        orderApp -> api "Hace pedidos"
        salesTracker -> api "Registra ventas"
        regulationAlert -> api "Ve alertas"
        api -> database "Lee/escribe datos"
        api -> supplierApi "Hace pedidos"
        api -> regulatoryApi "Cumple regulaciones"
    }

    views {
        component mobileApp {
            include *
            include supplierApi
            include regulatoryApi
            include webApp
            include database
            exclude pharmacyManagement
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