import UIKit

extension UIView {
    
    func dropShadow(radius: CGFloat = 8) {
        layer.masksToBounds = false
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.5
        layer.shadowOffset = CGSize(width: 5, height: 5)
        layer.shadowRadius = 10
        
        layer.shadowPath = UIBezierPath(roundedRect: bounds, cornerRadius: radius).cgPath
        layer.shouldRasterize = true
        
       
    
}


    
    func addGradient(){
        let gradient = CAGradientLayer()
        
        gradient.colors = [
            UIColor.lightGray.cgColor,
            UIColor.gray.cgColor,
            UIColor.darkGray.cgColor,
            UIColor.black.cgColor
        ]
        gradient.opacity = 0.8
        gradient.startPoint = CGPoint(x: 0.5, y: 0)
        gradient.endPoint = CGPoint(x: 0.5, y: 1)
        gradient.frame = bounds 
        layer.insertSublayer(gradient, at: 0)
    }
    
    
}


