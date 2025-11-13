workspace {

    model {
        user = person "Usuario" "Persona que gestiona tareas."

        taskManagement = softwareSystem "Gestión de Tareas (Kanban)" "Herramienta para organizar proyectos con tableros, tarjetas y asignaciones."

        emailService = softwareSystem "Servicio de Email" "Sistema para notificaciones." "External"
        calendarService = softwareSystem "Servicio de Calendario" "Sistema para recordatorios." "External"

        user -> taskManagement "Gestiona tareas"
        taskManagement -> emailService "Envía notificaciones"
        taskManagement -> calendarService "Integra fechas"
    }

    views {
        systemContext taskManagement {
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