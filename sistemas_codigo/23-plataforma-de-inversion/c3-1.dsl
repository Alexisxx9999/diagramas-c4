workspace {

    model {
        bankCore = softwareSystem "Sistema Bancario" "Sistema para transacciones financieras." "External"
        stockExchange = softwareSystem "Bolsa de Valores" "Plataforma para operaciones bursátiles." "External"

        investmentPlatform = softwareSystem "Plataforma de Inversión" "Aplicación que permite comprar y vender acciones o criptomonedas." {
            webApp = container "Aplicación Web" "Interfaz web para inversiones." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para trading." "React Native" "Mobile App"
            api = container "API de Inversiones" "Maneja órdenes y portafolios." "Node.js" {
                portfolioController = component "Controlador de Portafolios" "Gestiona activos del usuario." "Controller"
                orderController = component "Controlador de Órdenes" "Ejecuta compras y ventas." "Controller"
                marketController = component "Controlador de Mercado" "Proporciona datos de mercado." "Controller"
                reportController = component "Controlador de Reportes" "Genera análisis de rendimiento." "Controller"
            }
            database = container "Base de Datos" "Almacena portafolios y transacciones." "PostgreSQL" "Database"
        }

        webApp -> api "Envía órdenes"
        mobileApp -> api "Envía órdenes"
        webApp -> portfolioController "Gestiona portafolios"
        webApp -> orderController "Ejecuta órdenes"
        webApp -> marketController "Ve mercado"
        webApp -> reportController "Ve reportes"
        mobileApp -> portfolioController "Gestiona portafolios"
        mobileApp -> orderController "Ejecuta órdenes"
        mobileApp -> marketController "Ve mercado"
        mobileApp -> reportController "Ve reportes"
        webApp -> bankCore "Transfiere fondos"
        webApp -> stockExchange "Opera"
        mobileApp -> bankCore "Transfiere fondos"
        mobileApp -> stockExchange "Opera"
        portfolioController -> database "Lee portafolios"
        orderController -> database "Guarda órdenes"
        orderController -> stockExchange "Ejecuta órdenes"
        marketController -> stockExchange "Obtiene datos"
        reportController -> database "Genera reportes"
    }

    views {
        component api {
            include *
            include bankCore
            include stockExchange
            include webApp
            include mobileApp
            include database
            exclude investmentPlatform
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