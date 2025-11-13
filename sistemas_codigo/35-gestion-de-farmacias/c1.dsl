workspace {

    model {
        pharmacist = person "Farmacéutico" "Profesional que gestiona medicamentos."

        pharmacyManagement = softwareSystem "Gestión de Farmacias" "Sistema para gestionar inventario de medicamentos, pedidos y ventas en farmacias."

        supplierApi = softwareSystem "API de Proveedores" "Sistema para pedidos a proveedores." "External"
        regulatoryApi = softwareSystem "API Regulatoria" "Sistema para cumplimiento normativo." "External"

        pharmacist -> pharmacyManagement "Gestiona inventario"
        pharmacyManagement -> supplierApi "Hace pedidos"
        pharmacyManagement -> regulatoryApi "Cumple regulaciones"
    }

    views {
        systemContext pharmacyManagement {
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
            }
            element "External" {
                background #999999
                color #ffffff
            }
        }
    }

}