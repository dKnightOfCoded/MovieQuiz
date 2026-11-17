//
//  AlertPresenter.swift
//  MovieQuiz
//
//  Created by S D on 31.10.2026.
//

import Foundation
import UIKit

final class AlertPresenter {
    
    
    // weak var delegate: UIViewController?
    
    func show(in vc: UIViewController, model: AlertModel) {
        
        let alert = UIAlertController(
            title: model.title,
            message: model.message,
            preferredStyle: .alert)

        let action = UIAlertAction(title: model.buttonText, style: .default) { _ in
            model.completion()
        }

        alert.addAction(action)

        vc.present(alert, animated: true, completion: nil)
    }
}
