workspace {

    model {
        calendarService = softwareSystem "Servicio de Calendario" "Sistema para gestionar horarios." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para recordatorios." "External"

        medicalScheduling = softwareSystem "Agendamiento Médico" "Sistema para reservar citas médicas con doctores y clínicas." {
            webApp = container "Aplicación Web" "Interfaz web para agendamiento." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para citas." "React Native" "Mobile App"
            api = container "API de Agendamiento" "Maneja reservas y horarios." "Node.js" {
                appointmentController = component "Controlador de Citas" "Gestiona reservas y cancelaciones." "Controller"
                doctorController = component "Controlador de Doctores" "Maneja perfiles de médicos." "Controller"
                patientController = component "Controlador de Pacientes" "Gestiona datos de pacientes." "Controller"
                notificationController = component "Controlador de Notificaciones" "Envía recordatorios." "Controller"
            }
            database = container "Base de Datos" "Almacena citas y perfiles." "PostgreSQL" "Database"
        }

        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        webApp -> appointmentController "Reserva citas"
        webApp -> doctorController "Ve doctores"
        webApp -> patientController "Gestiona perfil"
        webApp -> notificationController "Configura notificaciones"
        mobileApp -> appointmentController "Reserva citas"
        mobileApp -> doctorController "Ve doctores"
        mobileApp -> patientController "Gestiona perfil"
        mobileApp -> notificationController "Configura notificaciones"
        webApp -> calendarService "Integra calendarios"
        webApp -> notificationService "Envía recordatorios"
        mobileApp -> calendarService "Integra calendarios"
        mobileApp -> notificationService "Envía recordatorios"
        appointmentController -> database "Guarda citas"
        doctorController -> database "Lee doctores"
        patientController -> database "Lee pacientes"
        notificationController -> notificationService "Envía notificaciones"
    }

    views {
        component api {
            include *
            include calendarService
            include notificationService
            include webApp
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