workspace {

    model {
        videoService = softwareSystem "Servicio de Video" "Sistema para video llamadas médicas." "External"
        chatService = softwareSystem "Servicio de Chat" "Sistema para mensajería médica." "External"
        prescriptionService = softwareSystem "Servicio de Prescripciones" "Sistema para gestionar recetas." "External"

        telemedicine = softwareSystem "Telemedicina" "Plataforma para consultas médicas remotas con video, chat y prescripciones." {
            webApp = container "Aplicación Web" "Interfaz web para consultas." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para telemedicina." "React Native" "Mobile App" {
                mobileConsultation = component "Consulta Móvil" "Interfaz de consulta en móvil." "React Native Component"
                videoStream = component "Transmisión de Video" "Video en tiempo real desde móvil." "React Native Component"
                chatInterface = component "Interfaz de Chat" "Mensajería en móvil." "React Native Component"
                prescriptionAccess = component "Acceso a Prescripciones" "Ve recetas en móvil." "React Native Component"
            }
            api = container "API de Telemedicina" "Maneja consultas y datos médicos." "Node.js"
            database = container "Base de Datos" "Almacena historiales y consultas." "PostgreSQL" "Database"
        }

        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        mobileConsultation -> api "Inicia consulta"
        videoStream -> api "Transmite video"
        chatInterface -> api "Envía mensajes"
        prescriptionAccess -> api "Accede prescripciones"
        api -> database "Lee/escribe datos"
        api -> videoService "Facilita video"
        api -> chatService "Permite chat"
        api -> prescriptionService "Gestiona prescripciones"
    }

    views {
        component mobileApp {
            include *
            include videoService
            include chatService
            include prescriptionService
            include webApp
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