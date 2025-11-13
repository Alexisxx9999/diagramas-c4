workspace {

    model {
        patient = person "Paciente" "Usuario que consulta remotamente."
        doctor = person "Doctor" "Profesional que atiende consultas."

        telemedicine = softwareSystem "Telemedicina" "Plataforma para consultas médicas remotas con video, chat y prescripciones." {
            webApp = container "Aplicación Web" "Interfaz web para consultas." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para telemedicina." "React Native" "Mobile App"
            api = container "API de Telemedicina" "Maneja consultas y datos médicos." "Node.js" "Container"
            database = container "Base de Datos" "Almacena historiales y consultas." "PostgreSQL" "Database"
        }

        videoService = softwareSystem "Servicio de Video" "Sistema para video llamadas médicas." "External"
        chatService = softwareSystem "Servicio de Chat" "Sistema para mensajería médica." "External"
        prescriptionService = softwareSystem "Servicio de Prescripciones" "Sistema para gestionar recetas." "External"

        patient -> webApp "Inicia consulta"
        patient -> mobileApp "Acceso móvil"
        doctor -> webApp "Atiende consultas"
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        api -> database "Lee/escribe datos"
        api -> videoService "Facilita video"
        api -> chatService "Permite chat"
        api -> prescriptionService "Gestiona prescripciones"
    }

    views {
        container telemedicine {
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