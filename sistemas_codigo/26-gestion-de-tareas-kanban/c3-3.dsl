workspace {

    model {
        emailService = softwareSystem "Servicio de Email" "Sistema para notificaciones." "External"
        calendarService = softwareSystem "Servicio de Calendario" "Sistema para recordatorios." "External"

        taskManagement = softwareSystem "Gestión de Tareas (Kanban)" "Herramienta para organizar proyectos con tableros, tarjetas y asignaciones." {
            webApp = container "Aplicación Web" "Interfaz web para gestión de tareas." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para acceso rápido." "React Native" "Mobile App" {
                mobileKanban = component "Kanban Móvil" "Vista de tablero en móvil." "React Native Component"
                quickTask = component "Tarea Rápida" "Crea tareas simples." "React Native Component"
                teamView = component "Vista de Equipo" "Muestra miembros y asignaciones." "React Native Component"
                pushNotifications = component "Notificaciones Push" "Alertas en tiempo real." "React Native Component"
            }
            api = container "API de Tareas" "Maneja lógica de proyectos y tareas." "Node.js"
            database = container "Base de Datos" "Almacena proyectos y tareas." "PostgreSQL" "Database"
        }

        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        mobileKanban -> api "Carga tablero"
        quickTask -> api "Crea tarea"
        teamView -> api "Carga equipo"
        pushNotifications -> api "Configura notificaciones"
        api -> database "Lee/escribe datos"
        api -> emailService "Envía notificaciones"
        api -> calendarService "Integra fechas"
    }

    views {
        component mobileApp {
            include *
            include emailService
            include calendarService
            include webApp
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