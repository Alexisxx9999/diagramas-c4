workspace {

    model {
        developer = person "Desarrollador" "Usuario que gestiona código."

        codeRepository = softwareSystem "Repositorio de Código" "Plataforma para alojar y gestionar código fuente con control de versiones."

        versionControl = softwareSystem "Sistema de Control de Versiones" "Sistema para gestionar versiones de código." "External"
        ciCd = softwareSystem "Sistema CI/CD" "Sistema para integración y despliegue continuo." "External"

        developer -> codeRepository "Sube código"
        codeRepository -> versionControl "Gestiona versiones"
        codeRepository -> ciCd "Integra pipelines"
    }

    views {
        systemContext codeRepository {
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