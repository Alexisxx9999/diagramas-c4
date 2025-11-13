workspace {

    model {
        wearableService = softwareSystem "Servicio de Wearables" "Sistema para integrar dispositivos portátiles." "External"
        nutritionApi = softwareSystem "API de Nutrición" "Servicio para datos nutricionales." "External"

        fitnessApp = softwareSystem "App Fitness" "Aplicación para seguimiento de actividad física, nutrición y metas de salud." {
            webApp = container "Aplicación Web" "Interfaz web para seguimiento." "React" "Web Browser" {
                activityTracker = component "Rastreador de Actividad" "Muestra pasos y ejercicio." "React Component"
                nutritionLog = component "Registro de Nutrición" "Registra comidas." "React Component"
                goalSetter = component "Establecedor de Metas" "Configura objetivos." "React Component"
                wearableSync = component "Sincronización de Wearables" "Conecta dispositivos." "React Component"
            }
            mobileApp = container "Aplicación Móvil" "App móvil con sensores." "React Native" "Mobile App"
            api = container "API de Fitness" "Maneja datos y metas." "Node.js"
            database = container "Base de Datos" "Almacena progreso y datos." "PostgreSQL" "Database"
        }

        webApp -> api "Envía datos"
        activityTracker -> api "Rastrea actividad"
        nutritionLog -> api "Registra nutrición"
        goalSetter -> api "Establece metas"
        wearableSync -> api "Sincroniza wearables"
        mobileApp -> api "Envía datos"
        api -> database "Lee/escribe datos"
        api -> wearableService "Integra wearables"
        api -> nutritionApi "Obtiene nutrición"
    }

    views {
        component webApp {
            include *
            include wearableService
            include nutritionApi
            include mobileApp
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