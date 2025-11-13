workspace {

    model {
        patient = person "Paciente" "Usuario que consulta remotamente."

        telemedicine = softwareSystem "Telemedicina" "Plataforma para consultas médicas remotas con video, chat y prescripciones."

        videoService = softwareSystem "Servicio de Video" "Sistema para video llamadas médicas." "External"
        chatService = softwareSystem "Servicio de Chat" "Sistema para mensajería médica." "External"
        prescriptionService = softwareSystem "Servicio de Prescripciones" "Sistema para gestionar recetas." "External"

        patient -> telemedicine "Consulta remotamente"
        telemedicine -> videoService "Facilita video"
        telemedicine -> chatService "Permite chat"
        telemedicine -> prescriptionService "Gestiona prescripciones"
    }

    views {
        systemContext telemedicine {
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