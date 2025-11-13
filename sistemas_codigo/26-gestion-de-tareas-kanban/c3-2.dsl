workspace {

    model {
        emailService = softwareSystem "Servicio de Email" "Sistema para notificaciones." "External"
        calendarService = softwareSystem "Servicio de Calendario" "Sistema para recordatorios." "External"

        taskManagement = softwareSystem "Gestión de Tareas (Kanban)" "Herramienta para organizar proyectos con tableros, tarjetas y asignaciones." {
            webApp = container "Aplicación Web" "Interfaz web para gestión de tareas." "React" "Web Browser" {
                kanbanBoard = component "Tablero Kanban" "Muestra columnas y tarjetas." "React Component"
                taskCard = component "Tarjeta de Tarea" "Detalles de tarea editable." "React Component"
                userDashboard = component "Panel de Usuario" "Muestra proyectos y estadísticas." "React Component"
                notificationSettings = component "Configuración de Notificaciones" "Gestiona alertas." "React Component"
            }
            mobileApp = container "Aplicación Móvil" "App móvil para acceso rápido." "React Native" "Mobile App"
            api = container "API de Tareas" "Maneja lógica de proyectos y tareas." "Node.js"
            database = container "Base de Datos" "Almacena proyectos y tareas." "PostgreSQL" "Database"
        }

        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        kanbanBoard -> api "Carga tablero"
        taskCard -> api "Actualiza tarea"
        userDashboard -> api "Carga datos"
        notificationSettings -> api "Configura notificaciones"
        mobileApp -> emailService "Envía notificaciones"
        mobileApp -> calendarService "Integra fechas"
        api -> database "Lee/escribe datos"
        api -> emailService "Envía notificaciones"
        api -> calendarService "Integra fechas"
    }

    views {
        component webApp {
            include *
            include emailService
            include calendarService
            include mobileApp
            include database
            exclude taskManagement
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