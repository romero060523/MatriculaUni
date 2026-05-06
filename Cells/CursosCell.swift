//
//  CursosCell.swift
//  MatriculaUni
//
//  Created by Jhonatan on 6/05/26.
//

import UIKit

class CursosCell: UITableViewCell {

    @IBOutlet weak var imgCurso: UIImageView!
    @IBOutlet weak var lblCurso: UILabel!
    @IBOutlet weak var lblProfesor: UILabel!
    @IBOutlet weak var lblCreditos: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    func configurar(con curso: Curso) {
        lblCurso.text   = curso.nombre
        lblProfesor.text = "Prof: \(curso.profesor)"
        lblCreditos.text = "Créditos: \(curso.creditos) | Ciclo: \(curso.ciclo)"
        imgCurso.image = UIImage(named: curso.imagenNombre)
    }
    
}
