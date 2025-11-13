workspace {

    model {
        wearableService = softwareSystem "Servicio de Wearables" "Sistema para integrar dispositivos portátiles." "External"
        nutritionApi = softwareSystem "API de Nutrición" "Servicio para datos nutricionales." "External"

        fitnessApp = softwareSystem "App Fitness" "Aplicación para seguimiento de actividad física, nutrición y metas de salud." {
            webApp = container "Aplicación Web" "Interfaz web para seguimiento." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil con sensores." "React Native" "Mobile App" {
                mobileTracker = component "Rastreador Móvil" "Rastrea actividad en móvil." "React Native Component"
                foodScanner = component "Escáner de Comida" "Escanea productos." "React Native Component"
                goalTracker = component "Rastreador de Metas" "Muestra progreso." "React Native Component"
                deviceIntegration = component "Integración de Dispositivos" "Conecta wearables." "React Native Component"
            }
            api = container "API de Fitness" "Maneja datos y metas." "Node.js"
            database = container "Base de Datos" "Almacena progreso y datos." "PostgreSQL" "Database"
        }

        webApp -> api "Envía datos"
        mobileApp -> api "Envía datos"
        mobileTracker -> api "Rastrea actividad"
        foodScanner -> api "Registra comida"
        goalTracker -> api "Ve metas"
        deviceIntegration -> api "Integra dispositivos"
        api -> database "Lee/escribe datos"
        api -> wearableService "Integra wearables"
        api -> nutritionApi "Obtiene nutrición"
    }

    views {
        component mobileApp {
            include *
            include wearableService
            include nutritionApi
            include webApp
            include database
            exclude fitnessApp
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