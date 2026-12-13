//
//  MapCanvasView.swift
//  Geranium
//
//  Created by Codex on 22.05.2024.
//

import SwiftUI
import MapKit
import UIKit

struct MapCanvasView: UIViewRepresentable {
    @Binding var region: MKCoordinateRegion
    var selectedCoordinate: CLLocationCoordinate2D?
    var activeCoordinate: CLLocationCoordinate2D?
    var realLocationCoordinate: CLLocationCoordinate2D?
    var onTap: (CLLocationCoordinate2D) -> Void
    var onRegionChange: (CLLocationCoordinate2D) -> Void

    func makeUIView(context: Context) -> MKMapView {
        let mapView = MKMapView()
        mapView.delegate = context.coordinator
        mapView.showsUserLocation = true
        mapView.pointOfInterestFilter = .includingAll
        mapView.setRegion(region, animated: false)

        let tapRecognizer = UITapGestureRecognizer(target: context.coordinator, action: #selector(Coordinator.handleTap(_:)))
        mapView.addGestureRecognizer(tapRecognizer)
        context.coordinator.mapView = mapView
        context.coordinator.syncAnnotations(selected: selectedCoordinate, active: activeCoordinate, real: realLocationCoordinate)
        return mapView
    }

    func updateUIView(_ uiView: MKMapView, context: Context) {
        if !context.coordinator.isUserInteracting {
            uiView.setRegion(region, animated: true)
        }
        context.coordinator.syncAnnotations(selected: selectedCoordinate, active: activeCoordinate, real: realLocationCoordinate)
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(parent: self)
    }

    final class Coordinator: NSObject, MKMapViewDelegate {
        var parent: MapCanvasView
        weak var mapView: MKMapView?
        var isUserInteracting = false

        init(parent: MapCanvasView) {
            self.parent = parent
        }

        func syncAnnotations(selected: CLLocationCoordinate2D?, active: CLLocationCoordinate2D?, real: CLLocationCoordinate2D?) {
            guard let mapView else { return }
            mapView.removeAnnotations(mapView.annotations.filter { !($0 is MKUserLocation) })

            if let selected {
                let annotation = MKPointAnnotation()
                annotation.title = "已选择"
                annotation.coordinate = selected
                mapView.addAnnotation(annotation)
            }

            // 非模拟时画真实位置圆点；模拟时不画（系统蓝点已被模拟位置替换）。
            if active == nil, let real {
                let annotation = MKPointAnnotation()
                annotation.title = "真实位置"
                annotation.coordinate = real
                mapView.addAnnotation(annotation)
            }

            // 后添加“正在模拟”，使其定位圆点显示在“已选择”图钉上层。
            if let active {
                let annotation = MKPointAnnotation()
                annotation.title = "正在模拟"
                annotation.coordinate = active
                mapView.addAnnotation(annotation)
            }
        }

        @objc
        func handleTap(_ gesture: UITapGestureRecognizer) {
            guard let mapView = gesture.view as? MKMapView else { return }
            let point = gesture.location(in: mapView)
            let coordinate = mapView.convert(point, toCoordinateFrom: mapView)
            parent.onTap(coordinate)
        }

        func mapView(_ mapView: MKMapView, regionWillChangeAnimated animated: Bool) {
            isUserInteracting = true
        }

        func mapView(_ mapView: MKMapView, regionDidChangeAnimated animated: Bool) {
            isUserInteracting = false
            parent.region = mapView.region
            parent.onRegionChange(mapView.centerCoordinate)
        }

        func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
            guard !(annotation is MKUserLocation) else { return nil }

            // “正在模拟”和“真实位置”都渲染成系统定位圆点样式，二者互斥出现。
            let isDot = annotation.title??.contains("正在模拟") == true || annotation.title??.contains("真实位置") == true
            if isDot {
                let identifier = "LocationDot"
                let view = mapView.dequeueReusableAnnotationView(withIdentifier: identifier) ?? MKAnnotationView(annotation: annotation, reuseIdentifier: identifier)
                view.annotation = annotation
                view.image = Self.locationDotImage()
                view.centerOffset = CGPoint(x: 0, y: 0)
                view.canShowCallout = true
                return view
            }

            let identifier = "MapAnnotation"
            var annotationView = mapView.dequeueReusableAnnotationView(withIdentifier: identifier) as? MKMarkerAnnotationView
            if annotationView == nil {
                annotationView = MKMarkerAnnotationView(annotation: annotation, reuseIdentifier: identifier)
            }
            annotationView?.annotation = annotation
            annotationView?.glyphImage = UIImage(systemName: "mappin")
            annotationView?.markerTintColor = UIColor.systemBlue
            return annotationView
        }

        /// 生成一个类似系统定位点的蓝色圆点（带半透明光晕）。
        private static func locationDotImage() -> UIImage {
            let size: CGFloat = 44
            let renderer = UIGraphicsImageRenderer(size: CGSize(width: size, height: size))
            return renderer.image { ctx in
                let rect = CGRect(x: 0, y: 0, width: size, height: size)
                // 光晕
                UIColor.systemBlue.withAlphaComponent(0.18).setFill()
                UIBezierPath(ovalIn: rect).fill()
                // 白色描边
                let inner = rect.insetBy(dx: 6, dy: 6)
                UIColor.white.setFill()
                UIBezierPath(ovalIn: inner).fill()
                // 蓝色实心圆
                let core = rect.insetBy(dx: 10, dy: 10)
                UIColor.systemBlue.setFill()
                UIBezierPath(ovalIn: core).fill()
            }
        }
    }
}
