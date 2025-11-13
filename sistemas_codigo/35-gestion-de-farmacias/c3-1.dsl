workspace {

    model {
        supplierApi = softwareSystem "API de Proveedores" "Sistema para pedidos a proveedores." "External"
        regulatoryApi = softwareSystem "API Regulatoria" "Sistema para cumplimiento normativo." "External"

        pharmacyManagement = softwareSystem "Gestión de Farmacias" "Sistema para gestionar inventario de medicamentos, pedidos y ventas en farmacias." {
            webApp = container "Aplicación Web" "Interfaz web para gestión." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para pedidos." "React Native" "Mobile App"
            api = container "API de Farmacia" "Maneja inventario y ventas." "Node.js" {
                inventoryController = component "Controlador de Inventario" "Gestiona stock de medicamentos." "Controller"
                orderController = component "Controlador de Pedidos" "Maneja pedidos a proveedores." "Controller"
                salesController = component "Controlador de Ventas" "Registra ventas." "Controller"
                complianceController = component "Controlador de Cumplimiento" "Asegura regulaciones." "Controller"
            }
            database = container "Base de Datos" "Almacena medicamentos y ventas." "PostgreSQL" "Database"
        }

        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        webApp -> inventoryController "Gestiona inventario"
        webApp -> orderController "Hace pedidos"
        webApp -> salesController "Registra ventas"
        webApp -> complianceController "Verifica cumplimiento"
        mobileApp -> inventoryController "Gestiona inventario"
        mobileApp -> orderController "Hace pedidos"
        mobileApp -> salesController "Registra ventas"
        mobileApp -> complianceController "Verifica cumplimiento"
        webApp -> supplierApi "Hace pedidos"
        webApp -> regulatoryApi "Cumple regulaciones"
        mobileApp -> supplierApi "Hace pedidos"
        mobileApp -> regulatoryApi "Cumple regulaciones"
        inventoryController -> database "Guarda inventario"
        orderController -> supplierApi "Envía pedidos"
        salesController -> database "Guarda ventas"
        complianceController -> regulatoryApi "Verifica"
    }

    views {
        component api {
            include *
            include supplierApi
            include regulatoryApi
            include webApp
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