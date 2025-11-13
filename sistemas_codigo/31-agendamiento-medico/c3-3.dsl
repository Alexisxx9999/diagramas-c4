workspace {

    model {
        calendarService = softwareSystem "Servicio de Calendario" "Sistema para gestionar horarios." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para recordatorios." "External"

        medicalScheduling = softwareSystem "Agendamiento Médico" "Sistema para reservar citas médicas con doctores y clínicas." {
            webApp = container "Aplicación Web" "Interfaz web para agendamiento." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para citas." "React Native" "Mobile App" {
                mobileScheduler = component "Programador Móvil" "Reserva citas desde móvil." "React Native Component"
                doctorFinder = component "Buscador de Doctores" "Encuentra médicos cercanos." "React Native Component"
                appointmentHistory = component "Historial de Citas" "Lista citas pasadas." "React Native Component"
                notificationManager = component "Gestor de Notificaciones" "Configura alertas." "React Native Component"
            }
            api = container "API de Agendamiento" "Maneja reservas y horarios." "Node.js"
            database = container "Base de Datos" "Almacena citas y perfiles." "PostgreSQL" "Database"
        }

        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        mobileScheduler -> api "Reserva citas"
        doctorFinder -> api "Busca doctores"
        appointmentHistory -> api "Carga historial"
        notificationManager -> api "Configura notificaciones"
        api -> database "Lee/escribe datos"
        api -> calendarService "Integra calendarios"
        api -> notificationService "Envía notificaciones"
    }

    views {
        component mobileApp {
            include *
            include calendarService
            include notificationService
            include webApp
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