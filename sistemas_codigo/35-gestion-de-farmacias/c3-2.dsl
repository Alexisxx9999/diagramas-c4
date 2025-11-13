workspace {

    model {
        supplierApi = softwareSystem "API de Proveedores" "Sistema para pedidos a proveedores." "External"
        regulatoryApi = softwareSystem "API Regulatoria" "Sistema para cumplimiento normativo." "External"

        pharmacyManagement = softwareSystem "Gestión de Farmacias" "Sistema para gestionar inventario de medicamentos, pedidos y ventas en farmacias." {
            webApp = container "Aplicación Web" "Interfaz web para gestión." "React" "Web Browser" {
                stockManager = component "Gestor de Stock" "Muestra y actualiza inventario." "React Component"
                orderForm = component "Formulario de Pedidos" "Hace pedidos a proveedores." "React Component"
                salesReport = component "Reporte de Ventas" "Muestra ventas." "React Component"
                complianceChecker = component "Verificador de Cumplimiento" "Chequea regulaciones." "React Component"
            }
            mobileApp = container "Aplicación Móvil" "App móvil para pedidos." "React Native" "Mobile App"
            api = container "API de Farmacia" "Maneja inventario y ventas." "Node.js"
            database = container "Base de Datos" "Almacena medicamentos y ventas." "PostgreSQL" "Database"
        }

        webApp -> api "Envía solicitudes"
        stockManager -> api "Gestiona stock"
        orderForm -> api "Hace pedidos"
        salesReport -> api "Ve reportes"
        complianceChecker -> api "Verifica cumplimiento"
        mobileApp -> api "Envía solicitudes"
        api -> database "Lee/escribe datos"
        api -> supplierApi "Hace pedidos"
        api -> regulatoryApi "Cumple regulaciones"
    }

    views {
        component webApp {
            include *
            include supplierApi
            include regulatoryApi
            include mobileApp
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