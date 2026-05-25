/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package org.juancarlos.model.dao;
import java.util.List;
import org.juancarlos.model.Pelicula;
/**
 *
 * @author estra
 */
public interface PeliculaDAO {
    
    boolean insertar(Pelicula pelicula);     
    List<Pelicula> listar();
    Pelicula buscar(int id);
    boolean actualizar(Pelicula pelicula);
    boolean eliminar(int id);
}
