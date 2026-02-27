//
//  ViewController.swift
//  TestSDK
//

import UIKit

class ViewController: UIViewController {

    private let viewModel = SDKViewModel()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "OBDIQ Ultra SDK"
        label.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        label.textAlignment = .center
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let startButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Start SDK", for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 12
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
        startButton.addTarget(self, action: #selector(startSDKTapped), for: .touchUpInside)
    }

    private func setupUI() {

        view.backgroundColor = .white

        view.addSubview(titleLabel)
        view.addSubview(startButton)

        NSLayoutConstraint.activate([

            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -40),

            startButton.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 20),
            startButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            startButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            startButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }

    @objc private func startSDKTapped() {
        viewModel.startSDK()
    }
}

