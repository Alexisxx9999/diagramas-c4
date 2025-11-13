workspace {

    model {
        user = person "Usuario" "Persona que rastrea fitness."

        fitnessApp = softwareSystem "App Fitness" "Aplicación para seguimiento de actividad física, nutrición y metas de salud." {
            webApp = container "Aplicación Web" "Interfaz web para seguimiento." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil con sensores." "React Native" "Mobile App"
            api = container "API de Fitness" "Maneja datos y metas." "Node.js" "Container"
            database = container "Base de Datos" "Almacena progreso y datos." "PostgreSQL" "Database"
        }

        wearableService = softwareSystem "Servicio de Wearables" "Sistema para integrar dispositivos portátiles." "External"
        nutritionApi = softwareSystem "API de Nutrición" "Servicio para datos nutricionales." "External"

        user -> webApp "Ve progreso"
        user -> mobileApp "Rastrea actividad"
        webApp -> api "Envía datos"
        mobileApp -> api "Envía datos"
        api -> database "Lee/escribe datos"
        api -> wearableService "Integra wearables"
        api -> nutritionApi "Obtiene nutrición"
    }

    views {
        container fitnessApp {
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