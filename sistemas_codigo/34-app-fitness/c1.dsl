workspace {

    model {
        user = person "Usuario" "Persona que rastrea fitness."

        fitnessApp = softwareSystem "App Fitness" "Aplicación para seguimiento de actividad física, nutrición y metas de salud."

        wearableService = softwareSystem "Servicio de Wearables" "Sistema para integrar dispositivos portátiles." "External"
        nutritionApi = softwareSystem "API de Nutrición" "Servicio para datos nutricionales." "External"

        user -> fitnessApp "Rastrea actividad"
        fitnessApp -> wearableService "Integra wearables"
        fitnessApp -> nutritionApi "Obtiene datos nutricionales"
    }

    views {
        systemContext fitnessApp {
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