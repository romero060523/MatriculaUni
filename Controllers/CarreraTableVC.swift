//
//  CarreraTableVC.swift
//  MatriculaUni
//
//  Created by Jhonatan on 6/05/26.
//

import UIKit

class CarrerasTableVC: UITableViewController {

    let carreras = DataManager.carreras
    var carreraSeleccionada: Carrera?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Carreras"
        tableView.rowHeight = 70
        
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "CarreraCell")
    }

    // MARK: - TableView
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return carreras.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CarreraCell", for: indexPath)
        let carrera = carreras[indexPath.row]

        var config = cell.defaultContentConfiguration()
        config.text           = carrera.nombre
        config.secondaryText  = carrera.facultad
        config.image          = UIImage(systemName: "building.columns.fill")
        config.imageProperties.tintColor = .systemIndigo
        cell.contentConfiguration = config
        cell.accessoryType = .disclosureIndicator

        return cell
    }

    // MARK: - Navegación
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        carreraSeleccionada = carreras[indexPath.row]
        performSegue(withIdentifier: "irADetalleCarrera", sender: nil)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "irADetalleCarrera" {
            let destino = segue.destination as! CarreraDetalleVC
            destino.carrera = carreraSeleccionada
        }
    }
}
