//
//  ViewController.swift
//  test25090402
//
//  Created by 黃庭璋 on 2025/9/4.
//

import UIKit

class ViewController: UIViewController {

    private let alertButton: UIButton = {
        let b = UIButton(type: .system)
        b.translatesAutoresizingMaskIntoConstraints = false
        b.setTitle("顯示提示", for: .normal)
        return b
    }()

    // 按鈕顯示提示時的 Activity Indicator（先顯示 1 秒再顯示 alert）
    private let activityIndicator: UIActivityIndicatorView = {
        let v = UIActivityIndicatorView(style: .medium)
        v.translatesAutoresizingMaskIntoConstraints = false
        v.hidesWhenStopped = true
        return v
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupUI()
        alertButton.addTarget(self, action: #selector(showAlert), for: .touchUpInside)
    }

    private func setupUI() {
        // 加入並設定 Auto Layout
        [alertButton, activityIndicator].forEach { view.addSubview($0) }

        NSLayoutConstraint.activate([
            // alertButton 置中
            alertButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            alertButton.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -40),

            // activityIndicator 放在畫面正中
            activityIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: view.centerYAnchor),
        ])
    }

    @objc private func showAlert() {
        // 按鈕先顯示 1 秒 activity indicator，再顯示 alert
        alertButton.isEnabled = false
        activityIndicator.startAnimating()

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self] in
            guard let self = self else { return }
            self.activityIndicator.stopAnimating()
            self.alertButton.isEnabled = true

            let ac = UIAlertController(title: "提示", message: "這是一個提示 dialog", preferredStyle: .alert)
            ac.addAction(UIAlertAction(title: "確定", style: .default, handler: nil))
            self.present(ac, animated: true, completion: nil)
        }
    }
}

