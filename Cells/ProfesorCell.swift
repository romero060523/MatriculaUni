//
//  ProfesorCell.swift
//  MatriculaUni
//
//  Created by Jhonatan on 6/05/26.
//

import UIKit

class ProfesorCell: UITableViewCell {

    @IBOutlet weak var imgProfesor: UIImageView!
    @IBOutlet weak var lblNombre: UILabel!
    @IBOutlet weak var lblEspecialidad: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()

        // Imagen circular
        imgProfesor.layer.cornerRadius = imgProfesor.frame.width / 2
        imgProfesor.clipsToBounds = true
        imgProfesor.contentMode = .scaleAspectFill
    }

    func configurar(con profesor: Profesor) {
        lblNombre.text        = profesor.nombre
        lblEspecialidad.text  = profesor.especialidad
        imgProfesor.image     = UIImage(named: profesor.imagenNombre)
    }
    
}
