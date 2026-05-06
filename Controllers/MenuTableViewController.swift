//
//  MenuTableViewController.swift
//  MatriculaUni
//
//  Created by Jhonatan on 5/05/26.
//

import UIKit

class MenuTableViewController: UITableViewController {
    
    // MARK: - Datos del menu
    let opciones = ["Alumnos", "Cursos", "Profesores", "Carreras"]
    let iconos = ["person.2.fill", "book.fill", "person.crop.circle.fill", "building.columns.fill"]

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Matricula Uni"
        tableView.rowHeight = 65
    }

    // MARK: - Table view data source

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return opciones.count
    }

    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MenuCell", for: indexPath)

        var config = cell.defaultContentConfiguration()
        config.text = opciones[indexPath.row]
        config.image = UIImage(systemName: iconos[indexPath.row])
        config.imageProperties.tintColor = .systemBlue
        cell.contentConfiguration = config
        cell.accessoryType = .disclosureIndicator

        return cell
    }


    /*
    // Override to support conditional editing of the table view.
    override func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        // Return false if you do not want the specified item to be editable.
        return true
    }
    */

    /*
    // Override to support editing the table view.
    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            // Delete the row from the data source
            tableView.deleteRows(at: [indexPath], with: .fade)
        } else if editingStyle == .insert {
            // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view
        }    
    }
    */

    /*
    // Override to support rearranging the table view.
    override func tableView(_ tableView: UITableView, moveRowAt fromIndexPath: IndexPath, to: IndexPath) {

    }
    */

    /*
    // Override to support conditional rearranging of the table view.
    override func tableView(_ tableView: UITableView, canMoveRowAt indexPath: IndexPath) -> Bool {
        // Return false if you do not want the item to be re-orderable.
        return true
    }
    */


    // MARK: - Navigation
     
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        switch indexPath.row {
        case 0: performSegue(withIdentifier: "irAAlumnos", sender: nil)
        case 1: performSegue(withIdentifier: "irACursos", sender: nil)
        case 2: performSegue(withIdentifier: "irAProfesores", sender: nil)
        case 3: performSegue(withIdentifier: "irACarreras", sender: nil)
        default: break
        }
    }

}
