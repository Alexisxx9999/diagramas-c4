workspace {

    model {
        bankCore = softwareSystem "Sistema Bancario" "Sistema para transacciones financieras." "External"
        stockExchange = softwareSystem "Bolsa de Valores" "Plataforma para operaciones bursátiles." "External"

        investmentPlatform = softwareSystem "Plataforma de Inversión" "Aplicación que permite comprar y vender acciones o criptomonedas." {
            webApp = container "Aplicación Web" "Interfaz web para inversiones." "React" "Web Browser" {
                portfolioDashboard = component "Panel de Portafolio" "Muestra activos y balances." "React Component"
                orderForm = component "Formulario de Órdenes" "Permite colocar órdenes de compra/venta." "React Component"
                marketChart = component "Gráfico de Mercado" "Muestra tendencias y precios." "React Component"
                performanceReport = component "Reporte de Rendimiento" "Analiza ganancias y pérdidas." "React Component"
            }
            mobileApp = container "Aplicación Móvil" "App móvil para trading." "React Native" "Mobile App"
            api = container "API de Inversiones" "Maneja órdenes y portafolios." "Node.js"
            database = container "Base de Datos" "Almacena portafolios y transacciones." "PostgreSQL" "Database"
        }

        webApp -> api "Envía órdenes"
        mobileApp -> api "Envía órdenes"
        portfolioDashboard -> api "Carga portafolio"
        orderForm -> api "Envía órdenes"
        marketChart -> api "Obtiene datos"
        performanceReport -> api "Genera reportes"
        api -> database "Lee/escribe datos"
        api -> bankCore "Transfiere fondos"
        api -> stockExchange "Ejecuta órdenes"
    }

    views {
        component webApp {
            include *
            include bankCore
            include stockExchange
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