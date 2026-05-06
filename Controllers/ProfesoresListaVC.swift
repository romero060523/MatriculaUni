//
//  ProfesoresListaVC.swift
//  MatriculaUni
//
//  Created by Jhonatan on 6/05/26.
//

import UIKit

class ProfesoresListaVC: UIViewController, UITableViewDataSource, UITableViewDelegate {

    @IBOutlet weak var tableView: UITableView!
    
    let profesores = DataManager.profesores
    var profesorSeleccionado: Profesor?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Profesores"

        tableView.register(UINib(nibName: "ProfesorCell", bundle: nil), forCellReuseIdentifier: "ProfesorCell")
        tableView.dataSource = self
        tableView.delegate   = self
        tableView.rowHeight  = 90
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return profesores.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ProfesorCell", for: indexPath) as! ProfesorCell
        cell.configurar(con: profesores[indexPath.row])
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        profesorSeleccionado = profesores[indexPath.row]
        performSegue(withIdentifier: "irADetalleProfesor", sender: nil)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "irADetalleProfesor" {
            let destino = segue.destination as! ProfesoresDetalleVC
            destino.profesor = profesorSeleccionado
        }
    }
}
