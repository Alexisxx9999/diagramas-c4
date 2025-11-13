workspace {

    model {
        wearableService = softwareSystem "Servicio de Wearables" "Sistema para integrar dispositivos portátiles." "External"
        nutritionApi = softwareSystem "API de Nutrición" "Servicio para datos nutricionales." "External"

        fitnessApp = softwareSystem "App Fitness" "Aplicación para seguimiento de actividad física, nutrición y metas de salud." {
            webApp = container "Aplicación Web" "Interfaz web para seguimiento." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil con sensores." "React Native" "Mobile App"
            api = container "API de Fitness" "Maneja datos y metas." "Node.js" {
                activityController = component "Controlador de Actividad" "Gestiona seguimiento de ejercicio." "Controller"
                nutritionController = component "Controlador de Nutrición" "Maneja dieta y calorías." "Controller"
                goalController = component "Controlador de Metas" "Establece y rastrea objetivos." "Controller"
                wearableController = component "Controlador de Wearables" "Integra dispositivos." "Controller"
            }
            database = container "Base de Datos" "Almacena progreso y datos." "PostgreSQL" "Database"
        }

        webApp -> api "Envía datos"
        mobileApp -> api "Envía datos"
        webApp -> activityController "Rastrea actividad"
        webApp -> nutritionController "Registra nutrición"
        webApp -> goalController "Establece metas"
        webApp -> wearableController "Conecta wearables"
        mobileApp -> activityController "Rastrea actividad"
        mobileApp -> nutritionController "Registra nutrición"
        mobileApp -> goalController "Establece metas"
        mobileApp -> wearableController "Conecta wearables"
        webApp -> wearableService "Integra"
        webApp -> nutritionApi "Obtiene datos"
        mobileApp -> wearableService "Integra"
        mobileApp -> nutritionApi "Obtiene datos"
        activityController -> database "Guarda actividad"
        nutritionController -> database "Guarda nutrición"
        goalController -> database "Guarda metas"
        wearableController -> wearableService "Conecta"
    }

    views {
        component api {
            include *
            include wearableService
            include nutritionApi
            include webApp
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