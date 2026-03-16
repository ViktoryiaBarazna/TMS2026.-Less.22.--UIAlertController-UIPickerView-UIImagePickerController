//
//  ViewController.swift
//  Less.22. UIAlertController
//
//  Created by Виктория Дисбаланс on 14.03.26.
//


import UIKit
import Photos
import AVFoundation

class ViewController: UIViewController {
    // MARK: - Properties
    private let showMessageButton = UIButton(type: .system)
    
    private let cityImages = ["mappin", "globe", "building", "car", "airplane", "house"]
    private let cities = ["Moscow", "London", "Berlin", "Tokyo", "New York", "Muhosransk"]
    private let pickerView = UIPickerView()
    private let cityLabel = UILabel()
    
    private let textLabel = UILabel()
    private let uploadImageButton = UIButton(type: .system)
    private let imageView = UIImageView()
    
    // MARK: - Lifecycles
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewProperties()
        setupSubViews()
        setupConstraints()
    }
    
    // MARK: - Layout
    private func setupViewProperties() {
        view.backgroundColor = .black
    }
    
    private func setupSubViews() {
        showMessageButton.setTitle("Show message", for: .normal)
        showMessageButton.setTitleColor(.white, for: .normal)
        showMessageButton.tintColor = .black
        showMessageButton.layer.cornerRadius = 20
        showMessageButton.layer.borderWidth = 1
        showMessageButton.layer.borderColor = UIColor.systemGreen.cgColor
        showMessageButton.addTarget(self, action: #selector(showMessageButtonTapped), for: .touchUpInside)
        
        cityLabel.text = "Choose the city for next trip"
        cityLabel.font = .systemFont(ofSize: 24)
        cityLabel.textAlignment = .center
        cityLabel.textColor = .systemPurple
        cityLabel.numberOfLines = 1
        
        pickerView.delegate = self
        pickerView.dataSource = self
        
        textLabel.text = "Upload your passport photo"
        textLabel.font = .systemFont(ofSize: 24)
        textLabel.textAlignment = .center
        textLabel.textColor = .systemOrange
        
        uploadImageButton.setTitle("Upload image", for: .normal)
        uploadImageButton.setTitleColor(.white, for: .normal)
        uploadImageButton.tintColor = .black
        uploadImageButton.layer.cornerRadius = 20
        uploadImageButton.layer.borderWidth = 1
        uploadImageButton.layer.borderColor = UIColor.systemOrange.cgColor
        uploadImageButton.addTarget(self, action: #selector(uploadImageButtonTapped), for: .touchUpInside)
        
        imageView.backgroundColor = .systemOrange
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 10
        imageView.layer.borderWidth = 1
        imageView.layer.borderColor = UIColor.systemOrange.cgColor
        
        [showMessageButton, cityLabel, pickerView, textLabel, uploadImageButton, imageView].forEach {
            view.addSubview($0)
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            showMessageButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            showMessageButton.widthAnchor.constraint(equalToConstant: 150),
            showMessageButton.heightAnchor.constraint(equalToConstant: 50),
            showMessageButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            
            cityLabel.topAnchor.constraint(equalTo: showMessageButton.bottomAnchor, constant: 60),
            cityLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            cityLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
            cityLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            cityLabel.heightAnchor.constraint(equalToConstant: 50),
            
            pickerView.topAnchor.constraint(equalTo: cityLabel.bottomAnchor, constant: 20),
            pickerView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            pickerView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            pickerView.heightAnchor.constraint(equalToConstant: 100),
            
            textLabel.topAnchor.constraint(equalTo: pickerView.bottomAnchor, constant: 30),
            textLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            textLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
            textLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            textLabel.heightAnchor.constraint(equalToConstant: 50),
            
            imageView.topAnchor.constraint(equalTo: textLabel.bottomAnchor, constant: 30),
            imageView.widthAnchor.constraint(equalToConstant: 300),
            imageView.heightAnchor.constraint(equalToConstant: 100),
            imageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            uploadImageButton.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 40),
            uploadImageButton.widthAnchor.constraint(equalToConstant: 150),
            uploadImageButton.heightAnchor.constraint(equalToConstant: 50),
            uploadImageButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            uploadImageButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
            
        ])
    }
    
    // MARK: - Actions. Simple alert
    
    @objc private func showMessageButtonTapped() {
        let alert = UIAlertController(
            title: "Important message",
            message: "Thank you for choosing our app!",
            preferredStyle: .alert
        )
        
        let okAction = UIAlertAction(title: "OK", style: .default) { _ in
            let thankYouAlert = UIAlertController(
                title: nil,
                message: "Thank you!",
                preferredStyle: .alert
            )
            thankYouAlert.addAction(UIAlertAction(title: "Ok", style: .default))
            self.present(thankYouAlert, animated: true)
        }
        
        let cancelAction = UIAlertAction(title: "Cancel", style: .destructive)
        
        alert.addAction(okAction)
        alert.addAction(cancelAction)
        
        present(alert, animated: true)
    }
    
    
    // MARK: - Actions. Upload image
    @objc private func uploadImageButtonTapped() {
        let alert = UIAlertController(
            title: "Choose image source",
            message: "Where do you want to upload the image from",
            preferredStyle: .alert
        )
        
        let cameraAction = UIAlertAction(title: "Camera", style: .default) { [weak self] _ in
            self?.checkCameraPermission { granted in
                if granted {
                    self?.openImagePicker(source: .camera)
                }
            }
        }
        
        let photoGalleryAction = UIAlertAction(title: "Photo gallery", style: .default) { [weak self] _ in
            self?.checkPhotoLibraryPermission { granted in
                if granted {
                    self?.openImagePicker(source: .photoLibrary)
                }
            }
        }
        
        let cancelAction = UIAlertAction(title: "Cancel", style: .destructive)
        
        alert.addAction(cameraAction)
        alert.addAction(photoGalleryAction)
        alert.addAction(cancelAction)
        
        present(alert, animated: true)
    }
    
    
    private func openImagePicker(source: UIImagePickerController.SourceType) {
        let imagePicker = UIImagePickerController()
        imagePicker.sourceType = source
        imagePicker.delegate = self
        imagePicker.allowsEditing = true
        
        present(imagePicker, animated: true)
    }
    
    
    // MARK: - Upload image. Permission Checks
    private func checkCameraPermission(completion: @escaping (Bool) -> Void) {
        let cameraStatus = AVCaptureDevice.authorizationStatus(for: .video)
        
        switch cameraStatus {
        case .authorized:
            completion(true)
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { granted in
                DispatchQueue.main.async {
                    completion(granted)
                }
            }
        case .denied, .restricted:
            showPermissionDeniedAlert(for: "Camera")
            completion(false)
        default:
            completion(false)
        }
    }
    
    private func checkPhotoLibraryPermission(completion: @escaping (Bool) -> Void) {
        let photoStatus = PHPhotoLibrary.authorizationStatus()
        
        switch photoStatus {
        case .authorized, .limited:
            completion(true)
        case .notDetermined:
            PHPhotoLibrary.requestAuthorization { status in
                DispatchQueue.main.async {
                    completion(status == .authorized || status == .limited)
                }
            }
        case .denied, .restricted:
            showPermissionDeniedAlert(for: "Photo galery")
            completion(false)
        default:
            completion(false)
        }
    }
    
    private func showPermissionDeniedAlert(for source: String) {
        let alert = UIAlertController(
            title: "Permission prohibited",
            message: "Allow access to \(source) in Settings to use this feature",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}



// MARK: - EXTENSIONS
extension ViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let editingImage = info[.editedImage] as? UIImage {
            imageView.image = editingImage
        }
        dismiss(animated: true)
    }
}


extension ViewController: UIPickerViewDataSource {
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        cities.count
    }
}


extension ViewController: UIPickerViewDelegate {
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        cityLabel.text = "You choose \(cities[row])"
        pickerView.reloadComponent(component)
    }
    
    
    func pickerView(_ pickerView: UIPickerView, rowHeightForComponent component: Int) -> CGFloat {
        70
    }
    
        
    func pickerView(_ pickerView: UIPickerView, viewForRow row: Int, forComponent component: Int, reusing view: UIView?) -> UIView {

        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.distribution = .fill
        stackView.spacing = 8
        stackView.isLayoutMarginsRelativeArrangement = true
        stackView.layoutMargins = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
        
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.image = UIImage(systemName: cityImages[row])
        imageView.tintColor = .systemIndigo
        imageView.widthAnchor.constraint(equalToConstant: 30).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: 30).isActive = true
        
        let label = UILabel()
        label.text = cities[row]
        label.font = .systemFont(ofSize: 24, weight: .bold)
        label.textColor = .systemIndigo
        
        stackView.addArrangedSubview(imageView)
        stackView.addArrangedSubview(label)
        
        let selectedRow = pickerView.selectedRow(inComponent: component)
        if row == selectedRow {
            stackView.backgroundColor = .systemGray4
            stackView.layer.cornerRadius = 20
            label.textColor = .systemPurple
            imageView.tintColor = .systemPurple
        }
        
        return stackView
    }
}






#Preview {
    ViewController()
}
