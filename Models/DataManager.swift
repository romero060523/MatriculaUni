//
//  DataManager.swift
//  MatriculaUni
//
//  Created by Jhonatan on 5/05/26.
//

struct DataManager {

    static let alumnos: [Alumno] = [
        Alumno(nombre: "Andrea Quispe", codigo: "2021001", carrera: "Ingeniería de Sistemas", ciclo: 5, imagenNombre: "alumno"),
        Alumno(nombre: "Carlos Mendoza", codigo: "2021002", carrera: "Administración", ciclo: 3, imagenNombre: "alumno"),
        Alumno(nombre: "Lucía Torres", codigo: "2022003", carrera: "Contabilidad", ciclo: 2, imagenNombre: "alumno"),
        Alumno(nombre: "Diego Flores", codigo: "2020004", carrera: "Ingeniería Civil", ciclo: 7, imagenNombre: "alumno"),
        Alumno(nombre: "Valeria Ramos", codigo: "2023005", carrera: "Medicina", ciclo: 1, imagenNombre: "alumno")
    ]

    static let cursos: [Curso] = [
        Curso(nombre: "Programación Móvil", creditos: 4, ciclo: 5, profesor: "Dr. Luis Paredes", descripcion: "Desarrollo de aplicaciones iOS y Android con enfoque práctico.", imagenNombre: "curso"),
        Curso(nombre: "Base de Datos", creditos: 3, ciclo: 4, profesor: "Mg. Ana Céspedes", descripcion: "Diseño y administración de bases de datos relacionales y no relacionales.", imagenNombre: "curso"),
        Curso(nombre: "Cálculo Diferencial", creditos: 5, ciclo: 2, profesor: "Dr. Roberto Huanca", descripcion: "Fundamentos del cálculo aplicado a la ingeniería.", imagenNombre: "curso"),
        Curso(nombre: "Contabilidad General", creditos: 3, ciclo: 1, profesor: "Mg. Patricia Vega", descripcion: "Principios básicos de contabilidad empresarial.", imagenNombre: "curso"),
        Curso(nombre: "Estructuras de Datos", creditos: 4, ciclo: 3, profesor: "Dr. Luis Paredes", descripcion: "Algoritmos y estructuras de datos fundamentales para el desarrollo de software.", imagenNombre: "curso")
    ]

    static let profesores: [Profesor] = [
        Profesor(nombre: "Dr. Luis Paredes", especialidad: "Ingeniería de Software", biografia: "Doctor en Ciencias de la Computación con 15 años de experiencia en desarrollo móvil y arquitectura de software.", imagenNombre: "profesor"),
        Profesor(nombre: "Mg. Ana Céspedes", especialidad: "Base de Datos", biografia: "Magíster en Sistemas de Información con amplia experiencia en Oracle y PostgreSQL.", imagenNombre: "profesor"),
        Profesor(nombre: "Dr. Roberto Huanca", especialidad: "Matemáticas", biografia: "Doctor en Matemáticas Aplicadas, investigador en modelamiento numérico.", imagenNombre: "profesor"),
        Profesor(nombre: "Mg. Patricia Vega", especialidad: "Contabilidad", biografia: "Magíster en Finanzas con experiencia en auditoría y consultoría empresarial.", imagenNombre: "profesor")
    ]

    static let carreras: [Carrera] = [
        Carrera(nombre: "Ingeniería de Sistemas", facultad: "Facultad de Ingeniería", duracion: 5, descripcion: "Forma profesionales capaces de diseñar y gestionar sistemas de información y software.", imagenNombre: "carrera"),
        Carrera(nombre: "Administración", facultad: "Facultad de Ciencias Empresariales", duracion: 5, descripcion: "Prepara líderes empresariales con visión estratégica y habilidades de gestión.", imagenNombre: "carrera"),
        Carrera(nombre: "Contabilidad", facultad: "Facultad de Ciencias Empresariales", duracion: 5, descripcion: "Forma contadores con sólidos conocimientos en finanzas, auditoría y tributación.", imagenNombre: "carrera"),
        Carrera(nombre: "Ingeniería Civil", facultad: "Facultad de Ingeniería", duracion: 5, descripcion: "Prepara ingenieros para el diseño y construcción de infraestructura y obras civiles.", imagenNombre: "carrera"),
        Carrera(nombre: "Medicina", facultad: "Facultad de Ciencias de la Salud", duracion: 7, descripcion: "Forma médicos con sólida base científica y vocación de servicio a la salud.", imagenNombre: "carrera")
    ]
}
