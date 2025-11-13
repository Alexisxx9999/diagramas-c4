workspace {

    model {
        videoService = softwareSystem "Servicio de Video" "Sistema para video llamadas médicas." "External"
        chatService = softwareSystem "Servicio de Chat" "Sistema para mensajería médica." "External"
        prescriptionService = softwareSystem "Servicio de Prescripciones" "Sistema para gestionar recetas." "External"

        telemedicine = softwareSystem "Telemedicina" "Plataforma para consultas médicas remotas con video, chat y prescripciones." {
            webApp = container "Aplicación Web" "Interfaz web para consultas." "React" "Web Browser" {
                consultationInterface = component "Interfaz de Consulta" "Pantalla principal de la consulta." "React Component"
                videoCall = component "Llamada de Video" "Componente para video en tiempo real." "React Component"
                chatWindow = component "Ventana de Chat" "Mensajería durante consulta." "React Component"
                prescriptionViewer = component "Visor de Prescripciones" "Muestra recetas emitidas." "React Component"
            }
            mobileApp = container "Aplicación Móvil" "App móvil para telemedicina." "React Native" "Mobile App"
            api = container "API de Telemedicina" "Maneja consultas y datos médicos." "Node.js"
            database = container "Base de Datos" "Almacena historiales y consultas." "PostgreSQL" "Database"
        }

        webApp -> api "Envía solicitudes"
        consultationInterface -> api "Inicia consulta"
        videoCall -> api "Transmite video"
        chatWindow -> api "Envía mensajes"
        prescriptionViewer -> api "Ve prescripciones"
        mobileApp -> api "Envía solicitudes"
        api -> database "Lee/escribe datos"
        api -> videoService "Facilita video"
        api -> chatService "Permite chat"
        api -> prescriptionService "Gestiona prescripciones"
    }

    views {
        component webApp {
            include *
            include videoService
            include chatService
            include prescriptionService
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