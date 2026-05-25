/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 */

package org.juancarlos.cineclick;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import org.juancarlos.controller.PeliculaController;
import org.juancarlos.model.dao.PeliculaDAOImpl;
import org.juancarlos.view.MenuPrincipalView;
import org.juancarlos.model.Pelicula;
/**
 *
 * @author estra
 */
public class Cineclick {

    public static void main(String[] args) {
        MenuPrincipalView menu = new MenuPrincipalView();
        PeliculaController control = new PeliculaController(menu);
        control.iniciar();
        
    }
    
}
