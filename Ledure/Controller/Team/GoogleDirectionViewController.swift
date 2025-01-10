//
//  GoogleDirectionViewController.swift
//  ledure
//
//  Created by Abhay on 18/11/24.
//

import UIKit
import GoogleMaps
import MapKit
import CoreLocation

class GoogleDirectionViewController: UIViewController , GMSMapViewDelegate, UINavigationControllerDelegate{

    var nav: UINavigationController?
    var locationData: String?
    let marker = GMSMarker()
    var coordinates : [[String: Double]] = []
    
    @IBOutlet weak var gmsmapview: GMSMapView!

    
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setUI()
        drawPolyline()
        
        print(coordinates)
    }
    
    @IBAction func crossBtnAction(_ sender: Any) {
        print("dismiss btn clicked")
        self.nav?.dismiss(animated: true)
    }
    //MARK: --location button enabled functionality--
    func setUI() {
        print(coordinates)
        gmsmapview.delegate = self
        self.gmsmapview.settings.myLocationButton = true
        self.gmsmapview.isMyLocationEnabled = true
        gmsmapview.settings.zoomGestures = true
        gmsmapview.settings.scrollGestures = true
        if let firstDictionary = coordinates.first {
            self.gmsmapview.camera = GMSCameraPosition(target: CLLocationCoordinate2D(latitude:  firstDictionary["latitude"] ?? 0.0, longitude:  firstDictionary["longitude"] ?? 0.0), zoom: 6, bearing: 0, viewingAngle: 0)
            
            self.addMarker(latitude: firstDictionary["latitude"] ?? 0.0, longitude: firstDictionary["longitude"] ?? 0.0, title: "noida", snippet: "Cinntra")
            
        }
        self.addMarkers(locations: coordinates)
       
    }
    func addMarkers(locations: [[String: Any]]) {
            for location in locations {
                if
                   let lat = location["latitude"] as? CLLocationDegrees,
                   let lng = location["longitude"] as? CLLocationDegrees {
                    let marker = GMSMarker()
                    marker.position = CLLocationCoordinate2D(latitude: lat, longitude: lng)
                   // marker.title = title
                    marker.map = gmsmapview
                }
            }
        }
    func addMarker(latitude: CLLocationDegrees, longitude: CLLocationDegrees, title: String, snippet: String) {
            let marker = GMSMarker()
            marker.position = CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
            marker.title = title
            marker.snippet = snippet
            marker.map = gmsmapview
        }
    func drawPolyline() {
        let origin = CLLocationCoordinate2D(latitude: 26.8467, longitude: 80.9462) // San Francisco
        let destination = CLLocationCoordinate2D(latitude: 26.8467, longitude: 80.9462) // Los Angeles
        let waypoints = [
                CLLocationCoordinate2D(latitude: 37.7833, longitude: -122.4342),
                CLLocationCoordinate2D(latitude: 37.7876, longitude: -122.4026)
            ]
        
       
            
        // Fetch directions and draw polyline
        fetchDirections(from: origin, to: destination, waypoints: waypoints) { [weak self] polyline in
            guard let polyline = polyline else {
                print("Failed to retrieve polyline.")
                return
            }
            DispatchQueue.main.async {
                self?.drawPolyline(encodedPath: polyline)
            }
        }
        
       
        
    }
    func drawPolyline(encodedPath: String) {
        if let path = GMSPath(fromEncodedPath: encodedPath) {
            let polyline = GMSPolyline(path: path)
            polyline.strokeWidth = 4.0
            polyline.strokeColor = .blue
            polyline.map = gmsmapview
        }
    }
     
    private func getDirectionsUrl(origin: CLLocationCoordinate2D, destination: CLLocationCoordinate2D) -> String {
        // Building the URL to the web service
        let strOrigin = "origin=\(origin.latitude),\(origin.longitude)"
        let strDest = "destination=\(destination.latitude),\(destination.longitude)"
        let sensor = "sensor=false"
        let mode = "mode=driving"
        let key =  googleMapApiKey
        let parameters = "\(strOrigin)&\(strDest)&\(sensor)&\(mode)&key=\(key)"
        return "https://maps.googleapis.com/maps/api/directions/json?\(parameters)"
    }
        
    func fetchDirections(from origin: CLLocationCoordinate2D, to destination: CLLocationCoordinate2D, waypoints: [CLLocationCoordinate2D], completion: @escaping (String?) -> Void) {
        
        
        var waypointsString = waypoints.map { "\($0.latitude),\($0.longitude)" }.joined(separator: "")
        //&waypoints=\(waypointsString
        
        
        let urlString = "https://maps.googleapis.com/maps/api/directions/json?origin=\(origin.latitude),\(origin.longitude)&destination=\(destination.latitude),\(destination.longitude)&key=\(googleMapApiKey)"
        
        guard let url = URL(string: urlString) else {
            print("Invalid URL")
            completion(nil)
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else {
                print("Error fetching directions: \(error?.localizedDescription ?? "Unknown error")")
                completion(nil)
                return
            }
            
            do {
                if let json = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] {
                    //                        if let routes = json["routes"] as? [[String: Any]], let route = routes.first {
                    if let overviewPolyline = json["geocoded_waypoints"] as? [[String: Any]], let route = overviewPolyline.first {
                        if let polyline = route["place_id"] as? String {
                            completion(polyline)
                        }
                        //  }
                    } else {
                        print("No polyline found in the response.")
                        completion(nil)
                    }
                } else {
                    print("No routes found.")
                    completion(nil)
                }
            } catch {
                print("Error parsing JSON: \(error.localizedDescription)")
                completion(nil)
            }
        }.resume()
    }
        
        
        func mapView(_ mapView: GMSMapView, didChange position: GMSCameraPosition) {
            marker.position = position.target
            print(marker.position)
            
        }
        
        
    }
