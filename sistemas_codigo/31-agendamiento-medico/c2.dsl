workspace {

    model {
        patient = person "Paciente" "Usuario que reserva citas."
        doctor = person "Doctor" "Profesional que ofrece citas."

        medicalScheduling = softwareSystem "Agendamiento Médico" "Sistema para reservar citas médicas con doctores y clínicas." {
            webApp = container "Aplicación Web" "Interfaz web para agendamiento." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para citas." "React Native" "Mobile App"
            api = container "API de Agendamiento" "Maneja reservas y horarios." "Node.js" "Container"
            database = container "Base de Datos" "Almacena citas y perfiles." "PostgreSQL" "Database"
        }

        calendarService = softwareSystem "Servicio de Calendario" "Sistema para gestionar horarios." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para recordatorios." "External"

        patient -> webApp "Reserva citas"
        patient -> mobileApp "Acceso móvil"
        doctor -> webApp "Gestiona horarios"
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        api -> database "Lee/escribe datos"
        api -> calendarService "Integra calendarios"
        api -> notificationService "Envía notificaciones"
    }

    views {
        container medicalScheduling {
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