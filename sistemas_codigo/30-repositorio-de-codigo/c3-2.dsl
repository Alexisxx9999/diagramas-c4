workspace {

    model {
        versionControl = softwareSystem "Sistema de Control de Versiones" "Sistema para gestionar versiones de código." "External"
        ciCd = softwareSystem "Sistema CI/CD" "Sistema para integración y despliegue continuo." "External"

        codeRepository = softwareSystem "Repositorio de Código" "Plataforma para alojar y gestionar código fuente con control de versiones." {
            webApp = container "Aplicación Web" "Interfaz web para repositorios." "React" "Web Browser" {
                repoDashboard = component "Panel de Repositorio" "Muestra archivos y commits." "React Component"
                codeEditor = component "Editor de Código" "Edita archivos en línea." "React Component"
                pullRequestPanel = component "Panel de Pull Requests" "Gestiona solicitudes de fusión." "React Component"
                buildStatus = component "Estado de Builds" "Muestra resultados de CI." "React Component"
            }
            api = container "API de Repositorios" "Maneja código y colaboraciones." "Node.js"
            database = container "Base de Datos" "Almacena metadatos de repositorios." "PostgreSQL" "Database"
            repositoryStorage = container "Almacenamiento de Repositorios" "Guarda código fuente." "Git" "Database"
        }

        webApp -> api "Envía solicitudes"
        repoDashboard -> api "Carga repositorio"
        codeEditor -> api "Guarda cambios"
        pullRequestPanel -> api "Crea PRs"
        buildStatus -> api "Verifica builds"
        api -> database "Lee metadatos"
        api -> repositoryStorage "Almacena código"
        api -> versionControl "Gestiona versiones"
        api -> ciCd "Ejecuta pipelines"
    }

    views {
        component webApp {
            include *
            include versionControl
            include ciCd
            include database
            include repositoryStorage
            exclude codeRepository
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