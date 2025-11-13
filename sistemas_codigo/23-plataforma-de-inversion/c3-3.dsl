workspace {

    model {
        bankCore = softwareSystem "Sistema Bancario" "Sistema para transacciones financieras." "External"
        stockExchange = softwareSystem "Bolsa de Valores" "Plataforma para operaciones bursátiles." "External"

        investmentPlatform = softwareSystem "Plataforma de Inversión" "Aplicación que permite comprar y vender acciones o criptomonedas." {
            webApp = container "Aplicación Web" "Interfaz web para inversiones." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para trading." "React Native" "Mobile App" {
                portfolioView = component "Vista de Portafolio" "Muestra activos en móvil." "React Native Component"
                quickOrder = component "Orden Rápida" "Coloca órdenes simples." "React Native Component"
                marketWatch = component "Observador de Mercado" "Monitorea precios en tiempo real." "React Native Component"
                performanceTracker = component "Rastreador de Rendimiento" "Muestra ganancias/pérdidas." "React Native Component"
            }
            api = container "API de Inversiones" "Maneja órdenes y portafolios." "Node.js"
            database = container "Base de Datos" "Almacena portafolios y transacciones." "PostgreSQL" "Database"
        }

        webApp -> api "Envía órdenes"
        mobileApp -> api "Envía órdenes"
        portfolioView -> api "Carga portafolio"
        quickOrder -> api "Envía órdenes"
        marketWatch -> api "Obtiene datos"
        performanceTracker -> api "Genera reportes"
        api -> database "Lee/escribe datos"
        api -> bankCore "Transfiere fondos"
        api -> stockExchange "Ejecuta órdenes"
    }

    views {
        component mobileApp {
            include *
            include bankCore
            include stockExchange
            include webApp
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