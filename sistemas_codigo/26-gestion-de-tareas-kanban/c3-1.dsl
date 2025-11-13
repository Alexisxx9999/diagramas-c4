workspace {

    model {
        emailService = softwareSystem "Servicio de Email" "Sistema para notificaciones." "External"
        calendarService = softwareSystem "Servicio de Calendario" "Sistema para recordatorios." "External"

        taskManagement = softwareSystem "Gestión de Tareas (Kanban)" "Herramienta para organizar proyectos con tableros, tarjetas y asignaciones." {
            webApp = container "Aplicación Web" "Interfaz web para gestión de tareas." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para acceso rápido." "React Native" "Mobile App"
            api = container "API de Tareas" "Maneja lógica de proyectos y tareas." "Node.js" {
                projectController = component "Controlador de Proyectos" "Gestiona creación y edición de proyectos." "Controller"
                taskController = component "Controlador de Tareas" "Maneja tarjetas y asignaciones." "Controller"
                userController = component "Controlador de Usuarios" "Gestiona perfiles y equipos." "Controller"
                notificationController = component "Controlador de Notificaciones" "Envía alertas." "Controller"
            }
            database = container "Base de Datos" "Almacena proyectos y tareas." "PostgreSQL" "Database"
        }

        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        webApp -> projectController "Gestiona proyectos"
        webApp -> taskController "Maneja tareas"
        webApp -> userController "Edita perfil"
        webApp -> notificationController "Configura notificaciones"
        mobileApp -> projectController "Gestiona proyectos"
        mobileApp -> taskController "Maneja tareas"
        mobileApp -> userController "Edita perfil"
        mobileApp -> notificationController "Configura notificaciones"
        webApp -> emailService "Envía notificaciones"
        webApp -> calendarService "Integra fechas"
        mobileApp -> emailService "Envía notificaciones"
        mobileApp -> calendarService "Integra fechas"
        projectController -> database "Lee proyectos"
        taskController -> database "Guarda tareas"
        userController -> database "Lee usuarios"
        notificationController -> database "Lee notificaciones"
        notificationController -> emailService "Envía emails"
    }

    views {
        component api {
            include *
            include emailService
            include calendarService
            include webApp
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