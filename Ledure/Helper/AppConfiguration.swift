//
//  AppConfiguration.swift
//
//  Created by Pawan Joshi on 07/04/17.
//  Copyright © 2019 Hobbyer. All rights reserved.
//

import UIKit

var appConfiguration: EnvironmentOld = .development

enum EnvironmentOld: String {
    
    case development
    case staging
    case production
    case test
    /**
     Returns application selected build configuration/environment
     - returns: An application selected build configuration/environment. Default is Development.
     */
    static func currentEnvironment() -> EnvironmentOld {
        switch appConfiguration {
        case .development:
            return EnvironmentOld.development
        case .staging:
            return EnvironmentOld.staging
        case .production:
            return EnvironmentOld.production
        case .test:
            return EnvironmentOld.test
        }
    }
    
    static func currentEnvironmentString() -> String {
        switch appConfiguration {
        case .development:
            return "dev"
        case .staging:
            return "staging"
        case .production:
            return "production"
        case .test:
            return "test"
        }
    }
    
}

final class AppConfiguration {
    func apiURL(_ methodName: String) -> String {
        let BASE_URL = AppConfiguration.shared.activeConfiguration.apiEndPoint
        return BASE_URL + methodName
    }
    
    
    //MARK:- @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@  App Configuration @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
    /**
     * Application Configuration
     */
    struct Configuration {
        
        var environment: EnvironmentOld
        var environmentString: String
        var serverSSLAdded: Bool
        
        var serverEndPoint: String {
            return (serverSSLAdded ? "" : "") + environmentString
        }
        
        var apiEndPoint: String {
            return serverEndPoint
        }
        //@@@@@@@@@@@@@@@@@@@@@ DEVELOPMENT @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
        fileprivate static func debugConfiguration() -> Configuration {
            return Configuration(environment: .development,
                                environmentString: "",
                                serverSSLAdded: false)
                        
            
        }
        
        //@@@@@@@@@@@@@@@@@@@@@ TEST @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
        fileprivate static func testConfiguration() -> Configuration {
            return Configuration(environment: .test,
                                environmentString: "",
                                serverSSLAdded: false)
                        
            
        }
      
        fileprivate static func stagingConfiguration() -> Configuration {
            return Configuration(environment: .staging,
                                 environmentString:"473138c7731f.ngrok.io/api/v2/",
                                 serverSSLAdded: false)
        }
        
        //@@@@@@@@@@@@@@@@@@@@@ PRODUCTION @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
        fileprivate static func productionConfiguration() -> Configuration {
            return Configuration(environment: .production,
                                 environmentString: "",
                              serverSSLAdded: false)
        }
    }
    
    
    //MARK:- @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@  Wowza Configuration @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@

    struct WowzaConfiguration {
    
        var licenseKey: String
        let hostAddress: String
        let portNumber: UInt
        let applicationName: String
        let userName: String
        let password: String
        let streamName: String
        let sslEnabled: Bool
        var environment: EnvironmentOld
        
        var wowzaLicenseKey: String {
            return licenseKey
        }
        
        //@@@@@@@@@@@@@@@@@@@@@ DEVELOPMENT @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
        fileprivate static func debugConfiguration() -> WowzaConfiguration {
            return WowzaConfiguration (
                licenseKey: "GOSK-7446-010C-AC74-4348-5F73",
                hostAddress: "172.16.16.239",
                portNumber: 1935,
                applicationName: "live",
                userName: "yellow",
                password: "root",
                streamName: "myStream",
                sslEnabled: false,
                environment: .development)
        }
        
        //@@@@@@@@@@@@@@@@@@@@@ test @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
        fileprivate static func testConfiguration() -> WowzaConfiguration {
            return WowzaConfiguration (
                licenseKey: "GOSK-7446-010C-AC74-4348-5F73",
                hostAddress: "172.16.16.239",
                portNumber: 1935,
                applicationName: "live",
                userName: "yellow",
                password: "root",
                streamName: "myStream",
                sslEnabled: false,
                environment: .test)
        }
        
        
        //@@@@@@@@@@@@@@@@@@@@@ STAGING @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
        fileprivate static func stagingConfiguration() -> WowzaConfiguration {
            return WowzaConfiguration (
                licenseKey: "GOSK-7446-010C-AC74-4348-5F73",
                hostAddress: "38.100.110.116",
                portNumber: 1935,
                applicationName: "live",
                userName: "yellow",
                password: "root",
                streamName: "myStream",
                sslEnabled: false,
                environment: .staging)
        }
        
        //@@@@@@@@@@@@@@@@@@@@@ PRODUCTION @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
        fileprivate static func productionConfiguration() -> WowzaConfiguration {
            return WowzaConfiguration (
                licenseKey: "GOSK-7446-010C-AC74-4348-5F73",
                hostAddress: "38.100.110.116",
                portNumber: 1935,
                applicationName: "live",
                userName: "yellow",
                password: "root",
                streamName: "myStream",
                sslEnabled: false,
                environment: .production)
        }
    }
    
    
    //MARK:- @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@  QuickBlox Configuration @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
    
    struct QuickBloxConfiguration {
        
        var environment: EnvironmentOld
        var authorizationKey: String
        var secretKey: String
        var accountKey: String
        var applicationId: String
        
        //@@@@@@@@@@@@@@@@@@@@@ DEVELOPMENT @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
        fileprivate static func debugConfiguration() -> QuickBloxConfiguration {
            return QuickBloxConfiguration(
                environment: .development,
                authorizationKey: "rJcjKycX4Rt6LeT",
                secretKey: "qkQkUWn6JjETTvV",
                accountKey: "m7sWsVSfDhAue7K2yMp1",
                applicationId: "77210")
        }
     
        //@@@@@@@@@@@@@@@@@@@@@ test @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
        fileprivate static func testConfiguration() -> QuickBloxConfiguration {
            return QuickBloxConfiguration(
                environment: .test,
                authorizationKey: "rJcjKycX4Rt6LeT",
                secretKey: "qkQkUWn6JjETTvV",
                accountKey: "m7sWsVSfDhAue7K2yMp1",
                applicationId: "77210")
        }
        
        //@@@@@@@@@@@@@@@@@@@@@ STAGING @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
        fileprivate static func stagingConfiguration() -> QuickBloxConfiguration {
            return QuickBloxConfiguration(
                environment: .staging,
                authorizationKey: "yOMaO2r6PqWRQ49",
                secretKey: "hVj4gPta8MNuFC-",
                accountKey: "JMi5hpuzeHH3UroDsKVi",
                applicationId: "76758")
        }
        
        //@@@@@@@@@@@@@@@@@@@@@ PRODUCTION @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
        fileprivate static func productionConfiguration() -> QuickBloxConfiguration {
            return QuickBloxConfiguration (
                environment: .production,
                authorizationKey: "ThDw39R7UAxUZSO",
                secretKey: "m2H4T-Bg76Jcd8s",
                accountKey: "oqd6UVUCG1gUapmudmo3",
                applicationId: "72527")
        }
    }
    
    
    //MARK:- @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@  Web Socket Configuration @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
    
    struct SocketConfiguration {
        
        var environment: EnvironmentOld
        var chatSocketURL: String
        var liveSocketURL: String
        var anonymousSocketURL: String
        
        
        // By final edits under development
        
        fileprivate static func debugConfiguration() -> SocketConfiguration {
            return SocketConfiguration(
                environment: .development,
                chatSocketURL: "ws://yellowseed-uat.ddns.net/cable",
                liveSocketURL: "http://172.16.16.242:9293",
                anonymousSocketURL: "ws://yellowseed-uat.ddns.net/cable")
        }
        
        
        fileprivate static func testConfiguration() -> SocketConfiguration {
            return SocketConfiguration(
                environment: .test,
                chatSocketURL: "ws://yellowseed-uat.ddns.net/cable",
                liveSocketURL: "http://172.16.16.242:9293",
                anonymousSocketURL: "ws://yellowseed-uat.ddns.net/cable")
        }
        
        
        //@@@@@@@@@@@@@@@@@@@@@ STAGING @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
        fileprivate static func stagingConfiguration() -> SocketConfiguration {
            
            return SocketConfiguration(
                environment: .staging,
                chatSocketURL: "ws://yellowseed-uat.ddns.net/cable",
                liveSocketURL: "http://172.16.16.242:9293",
                anonymousSocketURL: "ws://yellowseed-uat.ddns.net/cable")
 
          
        }
        
        //@@@@@@@@@@@@@@@@@@@@@ PRODUCTION @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
        fileprivate static func productionConfiguration() -> SocketConfiguration {
            return SocketConfiguration(
                environment: .production,
                chatSocketURL: "ws://yellowseed-uat.ddns.net/cable",
                liveSocketURL: "ws://38.100.110.116:9293",
                anonymousSocketURL: "ws://yellowseed-uat.ddns.net/cable")
        }
        
        
        
    }
    
    
    // MARK: - Singleton Instance
    
    class var shared: AppConfiguration {
        struct Singleton {
            static let instance = AppConfiguration()
        }
        return Singleton.instance
    }
    
    
    public private(set) var activeConfiguration: Configuration!
    public private(set) var wowzaConfiguration: WowzaConfiguration!
    public private(set) var quickBloxConfiguration: QuickBloxConfiguration!
    public private(set) var socketConfiguration: SocketConfiguration!

    private init() {
        // Load application selected environment and its configuration
        activeConfiguration = configurationForEnvironment(EnvironmentOld.currentEnvironment())
        wowzaConfiguration = wowzaConfigurationForEnvironment(EnvironmentOld.currentEnvironment())
        quickBloxConfiguration = quickBloxonfigurationForEnvironment(EnvironmentOld.currentEnvironment())
        socketConfiguration = socketConfigurationForEnvironment(EnvironmentOld.currentEnvironment())
    }
    
    
    /**
     Returns application active configuration
     - parameter environment: An application selected environment
     - returns: An application configuration structure based on selected environment
     */
    private func configurationForEnvironment(_ environment: EnvironmentOld) -> Configuration {
        switch environment {
        case .development:
            return Configuration.debugConfiguration()
        case .staging:
            return Configuration.stagingConfiguration()
        case .production:
            return Configuration.productionConfiguration()
            
        case .test:
            return Configuration.testConfiguration()
        }
    }
    
    private func wowzaConfigurationForEnvironment(_ environment: EnvironmentOld) -> WowzaConfiguration {
        switch environment {
        case .development:
            return WowzaConfiguration.debugConfiguration()
        case .staging:
            return WowzaConfiguration.stagingConfiguration()
        case .production:
            return WowzaConfiguration.productionConfiguration()
            
        case .test:
            return WowzaConfiguration.testConfiguration()
        }
    }
    
    private func quickBloxonfigurationForEnvironment(_ environment: EnvironmentOld) -> QuickBloxConfiguration {
        switch environment {
        case .development:
            return QuickBloxConfiguration.debugConfiguration()
        case .staging:
            return QuickBloxConfiguration.stagingConfiguration()
        case .production:
            return QuickBloxConfiguration.productionConfiguration()
        case .test:
            return QuickBloxConfiguration.testConfiguration()
        }
    }
    
    private func socketConfigurationForEnvironment(_ environment: EnvironmentOld) -> SocketConfiguration {
        switch environment {
        case .development:
            return SocketConfiguration.debugConfiguration()
        case .staging:
            return SocketConfiguration.stagingConfiguration()
        case .production:
            return SocketConfiguration.productionConfiguration()
        case .test:
            return SocketConfiguration.testConfiguration()
        }
    }
}
