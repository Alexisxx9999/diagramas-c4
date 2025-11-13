workspace {

    model {
        patient = person "Paciente" "Usuario que reserva citas."

        medicalScheduling = softwareSystem "Agendamiento Médico" "Sistema para reservar citas médicas con doctores y clínicas."

        calendarService = softwareSystem "Servicio de Calendario" "Sistema para gestionar horarios." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para recordatorios." "External"

        patient -> medicalScheduling "Reserva citas"
        medicalScheduling -> calendarService "Gestiona horarios"
        medicalScheduling -> notificationService "Envía recordatorios"
    }

    views {
        systemContext medicalScheduling {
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