workspace {

    model {
        user = person "Usuario" "Persona que gestiona tareas y proyectos."

        taskManagement = softwareSystem "Gestión de Tareas (Kanban)" "Herramienta para organizar proyectos con tableros, tarjetas y asignaciones." {
            webApp = container "Aplicación Web" "Interfaz web para gestión de tareas." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para acceso rápido." "React Native" "Mobile App"
            api = container "API de Tareas" "Maneja lógica de proyectos y tareas." "Node.js" "Container"
            database = container "Base de Datos" "Almacena proyectos y tareas." "PostgreSQL" "Database"
        }

        emailService = softwareSystem "Servicio de Email" "Sistema para notificaciones." "External"
        calendarService = softwareSystem "Servicio de Calendario" "Sistema para recordatorios." "External"

        user -> webApp "Gestiona tareas"
        user -> mobileApp "Acceso móvil"
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        api -> database "Lee/escribe datos"
        api -> emailService "Envía notificaciones"
        api -> calendarService "Integra fechas"
    }

    views {
        container taskManagement {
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