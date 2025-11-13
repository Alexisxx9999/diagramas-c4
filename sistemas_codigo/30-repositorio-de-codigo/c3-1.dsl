workspace {

    model {
        versionControl = softwareSystem "Sistema de Control de Versiones" "Sistema para gestionar versiones de código." "External"
        ciCd = softwareSystem "Sistema CI/CD" "Sistema para integración y despliegue continuo." "External"

        codeRepository = softwareSystem "Repositorio de Código" "Plataforma para alojar y gestionar código fuente con control de versiones." {
            webApp = container "Aplicación Web" "Interfaz web para repositorios." "React" "Web Browser"
            api = container "API de Repositorios" "Maneja código y colaboraciones." "Node.js" {
                repoController = component "Controlador de Repositorios" "Gestiona creación y configuración." "Controller"
                commitController = component "Controlador de Commits" "Maneja cambios y versiones." "Controller"
                collaborationController = component "Controlador de Colaboración" "Gestiona pull requests y issues." "Controller"
                ciController = component "Controlador de CI" "Integra pipelines de CI/CD." "Controller"
            }
            database = container "Base de Datos" "Almacena metadatos de repositorios." "PostgreSQL" "Database"
            repositoryStorage = container "Almacenamiento de Repositorios" "Guarda código fuente." "Git" "Database"
        }

        webApp -> api "Envía solicitudes"
        webApp -> repoController "Crea repositorios"
        webApp -> commitController "Hace commits"
        webApp -> collaborationController "Colabora"
        webApp -> ciController "Configura CI"
        webApp -> versionControl "Gestiona versiones"
        webApp -> ciCd "Ejecuta pipelines"
        repoController -> database "Guarda repositorios"
        repoController -> repositoryStorage "Almacena código"
        commitController -> repositoryStorage "Guarda commits"
        collaborationController -> database "Gestiona issues"
        ciController -> ciCd "Lanza builds"
    }

    views {
        component api {
            include *
            include versionControl
            include ciCd
            include webApp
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