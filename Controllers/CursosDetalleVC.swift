//
//  CursosDetalleVC.swift
//  MatriculaUni
//
//  Created by Jhonatan on 6/05/26.
//

import UIKit

class CursoDetalleVC: UIViewController {

    @IBOutlet weak var imgCurso: UIImageView!
    @IBOutlet weak var lblNombre: UILabel!
    @IBOutlet weak var lblProfesor: UILabel!
    @IBOutlet weak var lblCreditos: UILabel!
    @IBOutlet weak var lblCiclo: UILabel!
    @IBOutlet weak var lbtDescripcion: UITextView!
    
    

    var curso: Curso?

    override func viewDidLoad() {
        super.viewDidLoad()
        configurarVista()
    }

    func configurarVista() {
        guard let curso = curso else { return }

        title                = curso.nombre
        lblNombre.text       = curso.nombre
        lblProfesor.text     = curso.profesor
        lblCreditos.text     = "\(curso.creditos)"
        lblCiclo.text        = "\(curso.ciclo)"
        lbtDescripcion.text  = curso.descripcion
        imgCurso.image       = UIImage(named: curso.imagenNombre)
    }
}
