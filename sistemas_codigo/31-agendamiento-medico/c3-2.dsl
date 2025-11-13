workspace {

    model {
        calendarService = softwareSystem "Servicio de Calendario" "Sistema para gestionar horarios." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para recordatorios." "External"

        medicalScheduling = softwareSystem "Agendamiento Médico" "Sistema para reservar citas médicas con doctores y clínicas." {
            webApp = container "Aplicación Web" "Interfaz web para agendamiento." "React" "Web Browser" {
                appointmentScheduler = component "Programador de Citas" "Selecciona fecha y hora." "React Component"
                doctorSearch = component "Búsqueda de Doctores" "Filtra por especialidad." "React Component"
                patientDashboard = component "Panel de Paciente" "Muestra citas y historial." "React Component"
                reminderSettings = component "Configuración de Recordatorios" "Gestiona notificaciones." "React Component"
            }
            mobileApp = container "Aplicación Móvil" "App móvil para citas." "React Native" "Mobile App"
            api = container "API de Agendamiento" "Maneja reservas y horarios." "Node.js"
            database = container "Base de Datos" "Almacena citas y perfiles." "PostgreSQL" "Database"
        }

        webApp -> api "Envía solicitudes"
        appointmentScheduler -> api "Reserva citas"
        doctorSearch -> api "Busca doctores"
        patientDashboard -> api "Carga datos"
        reminderSettings -> api "Configura notificaciones"
        mobileApp -> api "Envía solicitudes"
        api -> database "Lee/escribe datos"
        api -> calendarService "Integra calendarios"
        api -> notificationService "Envía notificaciones"
    }

    views {
        component webApp {
            include *
            include calendarService
            include notificationService
            include mobileApp
            include database
            exclude medicalScheduling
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