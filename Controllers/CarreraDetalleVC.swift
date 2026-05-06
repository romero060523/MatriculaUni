//
//  CarreraDetalleVC.swift
//  MatriculaUni
//
//  Created by Jhonatan on 6/05/26.
//

import UIKit

class CarreraDetalleVC: UIViewController {

    @IBOutlet weak var imgCarrera: UIImageView!
    @IBOutlet weak var lblNombre: UILabel!
    @IBOutlet weak var lblFacultad: UILabel!
    @IBOutlet weak var lblDuracion: UILabel!
    @IBOutlet weak var lbtDescripcion: UITextView!
    
    var carrera: Carrera?

    override func viewDidLoad() {
        super.viewDidLoad()
        configurarVista()
    }

    func configurarVista() {
        guard let carrera = carrera else { return }

        title                = carrera.nombre
        lblNombre.text       = carrera.nombre
        lblFacultad.text     = carrera.facultad
        lblDuracion.text     = "\(carrera.duracion) años"
        lbtDescripcion.text  = carrera.descripcion
        imgCarrera.image     = UIImage(named: carrera.imagenNombre)

        imgCarrera.layer.cornerRadius = 12
        imgCarrera.clipsToBounds = true
        imgCarrera.contentMode = .scaleAspectFill
    }
}
