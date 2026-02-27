//
//  SDKViewModel.swift
//  TestSDK
//

import Foundation
import CoreBluetooth
import OBDIQIosSdk
import RepairClubSDK
import Combine



final class SDKViewModel: NSObject, ObservableObject {

    private var connectionManager: CarDrConnectionApi?
    private var centralManager: CBCentralManager!
    private var vin: String = ""

    override init() {
        super.init()
       // centralManager = CBCentralManager(delegate: self, queue: .main)
    }
// accut6390c3141f
    func startSDK() {
        connectionManager = CarDrConnectionApi()
        connectionManager?.initialize(
            partnerID: "accut6390c3141f",
            isProductionReady: false,
            listener: self
        )
    }
}


extension SDKViewModel: CBCentralManagerDelegate {

    func centralManagerDidUpdateState(_ central: CBCentralManager) {

        switch central.state {

        case .poweredOn:
            print("Bluetooth Ready")

        case .poweredOff:
            print("Bluetooth OFF")

        case .unauthorized:
            print("Bluetooth Unauthorized")

        case .unsupported:
            print("Bluetooth Unsupported")

        default:
            print("Bluetooth Unknown")
        }
    }
}
extension SDKViewModel: ConnectionListener {
    func didFetchVehicleInfo(vehicleEntry: OBDIQIosSdk.VehicleEntries) {
        Task { @MainActor in
            print("didFetchVehicleInfo:", vehicleEntry)
            vin = vehicleEntry.VIN
        }
    }
    
        
    
    

    

    func didDevicesFetch(foundedDevices: [DeviceItem]?) {
        Task { @MainActor in
            print("didDevicesFetch:", foundedDevices ?? [])
        }
    }

    func didCheckScanStatus(status: String) {
        print("didCheckScanStatus:", status)
    }

  
    func didFetchMil(mil: Bool) {}
    func isReadyForScan(status: Bool, isGeneric: Bool) {
        print("isReadyForScan:", status)

        guard let cnn = connectionManager else { return }

        cnn.stopAdvanceScan()
        cnn.startScan()
    }

   

    func didUpdateProgress(progressStatus: String, percent: String) {
        print("Progress == \(percent)", progressStatus)
    }

    func didReceivedCode(model: [DTCResponseModel]?) {

        Task { [weak self] in
            guard let self = self else { return }

            // Initial 5 second delay
            try? await Task.sleep(nanoseconds: 5_000_000_000)

            if let model = model {
                
                connectionManager?.getEmissionMonitors { emissions in
                    print("emission==\(emissions.count)")
                }

                // Add delay between the two calls (e.g., 2 seconds)
                try? await Task.sleep(nanoseconds: 2_000_000_000)

                connectionManager?.getRepairCostSummary(
                    vinNumber: self.vin,
                    dtcErrorCodeArray: model
                )
            }
        }

    }

    func didReceivedRepairCost(jsonString: String) {}

    func didScanForDevice(startScan: Bool) {
        if startScan {
            connectionManager?.scanForDevice()
        }
    }

    func didReadyForRepairInfo(isReady: Bool) {}

    func didReceiveRepairCost(result: [String : Any]?) {}
}

