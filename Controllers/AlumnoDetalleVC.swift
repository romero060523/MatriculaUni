//
//  AlumnoDetalleVC.swift
//  MatriculaUni
//
//  Created by Jhonatan on 6/05/26.
//

import UIKit

class AlumnoDetalleVC: UIViewController {

    @IBOutlet weak var imgAlumno: UIImageView!
    @IBOutlet weak var lblNombre: UILabel!
    @IBOutlet weak var lblCodigo: UILabel!
    @IBOutlet weak var lblCarrera: UILabel!
    @IBOutlet weak var lblCiclo: UILabel!
    
    var alumno: Alumno?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configurarVista()
    }
    

    func configurarVista() {
        guard let alumno = alumno else { return }

        title = alumno.nombre
        lblNombre.text  = alumno.nombre
        lblCodigo.text  = alumno.codigo
        lblCarrera.text = alumno.carrera
        lblCiclo.text   = "\(alumno.ciclo)"
        imgAlumno.image = UIImage(named: alumno.imagenNombre)

        imgAlumno.layer.cornerRadius = 12
        imgAlumno.clipsToBounds = true
        imgAlumno.contentMode = .scaleAspectFill
    }

}
