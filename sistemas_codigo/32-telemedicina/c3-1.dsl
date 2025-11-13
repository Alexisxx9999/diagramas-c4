workspace {

    model {
        videoService = softwareSystem "Servicio de Video" "Sistema para video llamadas médicas." "External"
        chatService = softwareSystem "Servicio de Chat" "Sistema para mensajería médica." "External"
        prescriptionService = softwareSystem "Servicio de Prescripciones" "Sistema para gestionar recetas." "External"

        telemedicine = softwareSystem "Telemedicina" "Plataforma para consultas médicas remotas con video, chat y prescripciones." {
            webApp = container "Aplicación Web" "Interfaz web para consultas." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para telemedicina." "React Native" "Mobile App"
            api = container "API de Telemedicina" "Maneja consultas y datos médicos." "Node.js" {
                consultationController = component "Controlador de Consultas" "Gestiona sesiones de telemedicina." "Controller"
                prescriptionController = component "Controlador de Prescripciones" "Maneja recetas médicas." "Controller"
                videoController = component "Controlador de Video" "Coordina video llamadas." "Controller"
                chatController = component "Controlador de Chat" "Facilita mensajería." "Controller"
            }
            database = container "Base de Datos" "Almacena historiales y consultas." "PostgreSQL" "Database"
        }

        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        webApp -> consultationController "Inicia consulta"
        webApp -> prescriptionController "Solicita prescripción"
        webApp -> videoController "Inicia video"
        webApp -> chatController "Envía mensajes"
        mobileApp -> consultationController "Inicia consulta"
        mobileApp -> prescriptionController "Solicita prescripción"
        mobileApp -> videoController "Inicia video"
        mobileApp -> chatController "Envía mensajes"
        webApp -> videoService "Usa video"
        webApp -> chatService "Usa chat"
        webApp -> prescriptionService "Gestiona prescripciones"
        mobileApp -> videoService "Usa video"
        mobileApp -> chatService "Usa chat"
        mobileApp -> prescriptionService "Gestiona prescripciones"
        consultationController -> database "Guarda consultas"
        prescriptionController -> prescriptionService "Emite recetas"
        videoController -> videoService "Coordina video"
        chatController -> chatService "Envía mensajes"
    }

    views {
        component api {
            include *
            include videoService
            include chatService
            include prescriptionService
            include webApp
            include mobileApp
            include database
            exclude telemedicine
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