workspace {

    model {
        user = person "Usuario" "Inversor que compra y vende acciones o criptomonedas."

        investmentPlatform = softwareSystem "Plataforma de Inversión" "Aplicación que permite comprar y vender acciones o criptomonedas." {
            webApp = container "Aplicación Web" "Interfaz web para inversiones." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para trading." "React Native" "Mobile App"
            api = container "API de Inversiones" "Maneja órdenes y portafolios." "Node.js" "Container"
            database = container "Base de Datos" "Almacena portafolios y transacciones." "PostgreSQL" "Database"
        }

        bankCore = softwareSystem "Sistema Bancario" "Sistema para transacciones financieras." "External"
        stockExchange = softwareSystem "Bolsa de Valores" "Plataforma para operaciones bursátiles." "External"

        user -> webApp "Invierte"
        user -> mobileApp "Opera"
        webApp -> api "Envía órdenes"
        mobileApp -> api "Envía órdenes"
        api -> database "Lee/escribe datos"
        api -> bankCore "Transfiere fondos"
        api -> stockExchange "Ejecuta órdenes"
    }

    views {
        container investmentPlatform {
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