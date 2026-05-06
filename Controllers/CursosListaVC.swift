//
//  CursosListaVC.swift
//  MatriculaUni
//
//  Created by Jhonatan on 6/05/26.
//

import UIKit

class CursosListaVC: UIViewController, UITableViewDataSource, UITableViewDelegate {

    @IBOutlet weak var tableView: UITableView!

    let cursos = DataManager.cursos
    var cursoSeleccionado: Curso?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Cursos"

        tableView.register(UINib(nibName: "CursosCell", bundle: nil), forCellReuseIdentifier: "CursosCell")
        tableView.dataSource = self
        tableView.delegate   = self
        tableView.rowHeight  = 80
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return cursos.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CursosCell", for: indexPath) as! CursosCell
        cell.configurar(con: cursos[indexPath.row])
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        cursoSeleccionado = cursos[indexPath.row]
        performSegue(withIdentifier: "irADetalleCurso", sender: nil)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "irADetalleCurso" {
            let destino = segue.destination as! CursoDetalleVC
            destino.curso = cursoSeleccionado
        }
    }
}
