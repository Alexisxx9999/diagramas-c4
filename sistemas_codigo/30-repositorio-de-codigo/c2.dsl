workspace {

    model {
        developer = person "Desarrollador" "Usuario que sube y gestiona código."

        codeRepository = softwareSystem "Repositorio de Código" "Plataforma para alojar y gestionar código fuente con control de versiones." {
            webApp = container "Aplicación Web" "Interfaz web para repositorios." "React" "Web Browser"
            api = container "API de Repositorios" "Maneja código y colaboraciones." "Node.js" "Container"
            database = container "Base de Datos" "Almacena metadatos de repositorios." "PostgreSQL" "Database"
            repositoryStorage = container "Almacenamiento de Repositorios" "Guarda código fuente." "Git" "Database"
        }

        versionControl = softwareSystem "Sistema de Control de Versiones" "Sistema para gestionar versiones de código." "External"
        ciCd = softwareSystem "Sistema CI/CD" "Sistema para integración y despliegue continuo." "External"

        developer -> webApp "Gestiona código"
        webApp -> api "Envía solicitudes"
        api -> database "Lee metadatos"
        api -> repositoryStorage "Almacena código"
        api -> versionControl "Gestiona versiones"
        api -> ciCd "Ejecuta pipelines"
    }

    views {
        container codeRepository {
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