//
//  ImagePicker.swift
//  sketch-book
//
//  Created by Odyssey Apps on 11/7/22.
//

import UIKit
import AVKit
import Photos
public protocol ImagePickerDelegate: class {
    func imagePickeSelect(image: UIImage?, actionType: ImagePicker.ActionType)
    func imagePickeCancle()
}

open class ImagePicker: NSObject {
    public  enum ActionType {
    case Background,Sticker
    }
    
    private let pickerController: UIImagePickerController
    private weak var presentationController: UIViewController?
    private weak var delegate: ImagePickerDelegate?
    public var isJpeg:Bool!
    var type:ActionType = .Background
    
    public init(presentationController: UIViewController, delegate: ImagePickerDelegate, isJpeg:Bool = true) {
        self.pickerController = UIImagePickerController()
        
        super.init()
        
        self.presentationController = presentationController
        self.delegate = delegate
        
        self.pickerController.delegate = self
        self.pickerController.allowsEditing = false
        self.pickerController.modalPresentationStyle = .overCurrentContext
        self.pickerController.mediaTypes = ["public.image"]
        self.isJpeg = isJpeg
      
        
        
        
    }
    
    private func action(for type: UIImagePickerController.SourceType, title: String) -> UIAlertAction? {
        guard UIImagePickerController.isSourceTypeAvailable(type) else {
            return nil
        }
        
        return UIAlertAction(title: title, style: .default) { [unowned self] _ in
            self.pickerController.sourceType = type
            self.presentationController?.present(self.pickerController, animated: true)
        }
    }
    
    
    public func presentAlbum() {

        
        self.pickerController.sourceType = .photoLibrary
        self.presentationController?.present(self.pickerController, animated: true)
        
    }
    
    
    
    func requestAuthorization(){
        
        if #available(iOS 14, *) {
            PHPhotoLibrary.requestAuthorization(for: .addOnly) { (status) in
                if status == .authorized{
                    DispatchQueue.main.async {
                        self.pickerController.sourceType = .photoLibrary
                        self.presentationController?.present(self.pickerController, animated: true)
                    }
                    
                }
                else {
                    DispatchQueue.main.async {
                        Alert.galleryPermission(vc: self.presentationController!)
                    }
                }
            }
        } else {
            PHPhotoLibrary.requestAuthorization({status in
                if status == .authorized{
                    DispatchQueue.main.async {
                        self.pickerController.sourceType = .photoLibrary
                        self.presentationController?.present(self.pickerController, animated: true)
                    }
                }
                else {
                    DispatchQueue.main.async {
                        Alert.galleryPermission(vc: self.presentationController!)
                    }
                    
                }
            })
        }
        
        
        
        
    }
    
    
    
    public func presentCamera() {
        
        
        if AVCaptureDevice.authorizationStatus(for: AVMediaType.video) ==  AVAuthorizationStatus.authorized {
            // Already Authorized
            if UIImagePickerController.isSourceTypeAvailable(.camera){
                DispatchQueue.main.async {
                    self.pickerController.sourceType = .camera
                    self.presentationController?.present(self.pickerController, animated: true)
                }
                
            }
            
            
        } else {
            AVCaptureDevice.requestAccess(for: AVMediaType.video, completionHandler: { (granted: Bool) -> Void in
                if granted == true {
                    
                    if UIImagePickerController.isSourceTypeAvailable(.camera){
                        DispatchQueue.main.async {
                            self.pickerController.sourceType = .camera
                            self.presentationController?.present(self.pickerController, animated: true)
                        }
                    }
                    
                } else {
                    DispatchQueue.main.async {
                        Alert.cameraPermission(vc: self.presentationController!)
                    }
                    
                }
            })
        }
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
    }
    
    public func present(from sourceView: UIView) {
        
        
        let alertController = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
        
        if let action = self.action(for: .camera, title: "Take photo".localize()) {
            alertController.addAction(action)
        }
        if let action = self.action(for: .savedPhotosAlbum, title: "Camera roll".localize()) {
            alertController.addAction(action)
        }
        if let action = self.action(for: .photoLibrary, title: "Photo library".localize()) {
            alertController.addAction(action)
        }
        
        alertController.addAction(UIAlertAction(title: "Cancel".localize(), style: .cancel, handler: nil))
        
        if UIDevice.current.userInterfaceIdiom == .pad {
            alertController.popoverPresentationController?.sourceView = sourceView
            alertController.popoverPresentationController?.sourceRect = sourceView.bounds
            alertController.popoverPresentationController?.permittedArrowDirections = [.down, .up]
        }
        
        self.presentationController?.present(alertController, animated: true)
    }
    
    private func pickerController(_ controller: UIImagePickerController, didSelect image: UIImage?) {
        controller.dismiss(animated: true) {
            guard let image = image else {
                self.delegate?.imagePickeCancle()
                return
            }
            
            if self.isJpeg{
                let jpgImage = UIImage(data: image.jpegData(compressionQuality: 0.7)!)
                self.delegate?.imagePickeSelect(image: jpgImage, actionType: self.type)
            }else{
                self.delegate?.imagePickeSelect(image: image, actionType: self.type)
            }
           
        }
       
       
    }
}

extension ImagePicker: UIImagePickerControllerDelegate {
    
    public func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        self.pickerController(picker, didSelect: nil)
    }
    
    public func imagePickerController(_ picker: UIImagePickerController,
                                      didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]) {
        
        
        guard let image = info[.originalImage] as? UIImage else {
            return self.pickerController(picker, didSelect: nil)
        }
        self.pickerController(picker, didSelect: image)
    }
}

extension ImagePicker: UINavigationControllerDelegate {
    
}

