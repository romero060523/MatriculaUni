//
//  AlumnoCell.swift
//  MatriculaUni
//
//  Created by Jhonatan on 6/05/26.
//

import UIKit

class AlumnoCell: UITableViewCell {
    
    @IBOutlet weak var imgAlumno: UIImageView!
    @IBOutlet weak var lblNombre: UILabel!
    @IBOutlet weak var lblCodigo: UILabel!
    @IBOutlet weak var lblCarrera: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        imgAlumno.layer.cornerRadius = imgAlumno.frame.width / 2
        imgAlumno.clipsToBounds = true
        imgAlumno.contentMode = .scaleAspectFill
    }
    
    func configurar(con alumno: Alumno) {
        lblNombre.text = alumno.nombre
        lblCodigo.text = alumno.codigo
        lblCarrera.text = alumno.carrera
        imgAlumno.image = UIImage(named: alumno.imagenNombre)
    }
}
