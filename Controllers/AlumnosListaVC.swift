//
//  AlumnosListaVC.swift
//  MatriculaUni
//
//  Created by Jhonatan on 6/05/26.
//

import UIKit

class AlumnosListaVC: UIViewController, UITableViewDataSource, UITableViewDelegate {

    
    @IBOutlet weak var tableView: UITableView!
    
    let alumnos = DataManager.alumnos
    var alumnoSeleccionado: Alumno?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Alumnos"

        // Registrar celda XIB
        tableView.register(UINib(nibName: "AlumnoCell", bundle: nil), forCellReuseIdentifier: "AlumnoCell")
        tableView.dataSource = self
        tableView.delegate   = self
        tableView.rowHeight  = 90
    }

    // MARK: - TableView DataSource
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return alumnos.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "AlumnoCell", for: indexPath) as! AlumnoCell
        cell.configurar(con: alumnos[indexPath.row])
        return cell
    }

    // MARK: - TableView Delegate
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        alumnoSeleccionado = alumnos[indexPath.row]
        performSegue(withIdentifier: "irADetalleAlumno", sender: nil)
    }

    // MARK: - Navegación
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "irADetalleAlumno" {
            let destino = segue.destination as! AlumnoDetalleVC
            destino.alumno = alumnoSeleccionado
        }
    }

}
