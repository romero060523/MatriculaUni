//
//  ProfesoresDetalleVC.swift
//  MatriculaUni
//
//  Created by Jhonatan on 6/05/26.
//

import UIKit

class ProfesoresDetalleVC: UIViewController {
    
    @IBOutlet weak var imgProfesor: UIImageView!
    @IBOutlet weak var lblNombre: UILabel!
    @IBOutlet weak var lblEspecialidad: UILabel!
    @IBOutlet weak var lbtBiografia: UITextView!
    
    var profesor: Profesor?

    override func viewDidLoad() {
        super.viewDidLoad()
        configurarVista()
    }

    func configurarVista() {
        guard let profesor = profesor else { return }

        title                = profesor.nombre
        lblNombre.text       = profesor.nombre
        lblEspecialidad.text = profesor.especialidad
        lbtBiografia.text    = profesor.biografia
        imgProfesor.image    = UIImage(named: profesor.imagenNombre)

        imgProfesor.layer.cornerRadius = 12
        imgProfesor.clipsToBounds = true
        imgProfesor.contentMode = .scaleAspectFill
    }

}
