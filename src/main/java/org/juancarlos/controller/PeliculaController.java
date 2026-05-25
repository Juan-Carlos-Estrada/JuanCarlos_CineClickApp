/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package org.juancarlos.controller;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import org.juancarlos.model.dao.PeliculaDAOImpl;
import org.juancarlos.view.MenuPrincipalView;
import org.juancarlos.model.Pelicula;
/**
 *
 * @author estra
 */
public class PeliculaController {
    private final MenuPrincipalView vista;
    
    public PeliculaController(MenuPrincipalView vista){
        this.vista = vista;
    
    }
    
    public void iniciar(){
        int opcion;
        do {
            opcion = vista.mostrarMenu();
            MenuPrincipalView menu = new MenuPrincipalView();
            PeliculaDAOImpl dao = new PeliculaDAOImpl();
            int id;
            String titulo;
            Date fechaEstreno;
            int clasificacionEdad;
            
            switch (opcion) {
                case 0:
                    menu.mostrarMensaje("Saliendo del sistema");
                    break;
                case 1:
                    List<Pelicula> listadoPeliculas =  dao.listar();
                    menu.mostrarPeliculas(listadoPeliculas);
                    break;
                case 2:
                    menu.mostrarMensaje("Ingrese un ID");
                    int idPelicula = menu.solicitarID();
                    Pelicula pelicula = dao.buscar(idPelicula);
                    menu.mostrarPelicula(pelicula);
                    break;
                case 3:
                    menu.mostrarMensaje("Ingrese un ID");
                    id = menu.solicitarID();
                    menu.mostrarMensaje("Ingrese el titulo de la pelicula");
                    titulo = menu.solicitarTitulo();
                    fechaEstreno = null;

                        while (fechaEstreno == null) {

                            menu.mostrarMensaje(
                                "Ingrese la fecha de estreno en formato dd/MM/yyyy"
                            );

                            String fecha_estreno = menu.solicitarFecha();

                            try {

                                SimpleDateFormat sdf =
                                    new SimpleDateFormat("dd/MM/yyyy");

                                sdf.setLenient(false);

                                fechaEstreno = sdf.parse(fecha_estreno);

                            } catch (Exception e) {

                                menu.mostrarMensaje(
                                    "Ocurrio un error con la fecha, " +
                                    "verifique el formato dd/MM/yyyy"+ e.getMessage()
                                );
                            }
                        }

                        menu.mostrarMensaje("Ingrese la Clasificacion Edad");
                        clasificacionEdad = menu.solicitarClasificacionEdad();

                        boolean respuesta = dao.insertar(new Pelicula(id,titulo,fechaEstreno,clasificacionEdad));
                        menu.guardaPelicula(respuesta);

                    break;
                case 4:
                    menu.mostrarMensaje("Ingrese un ID");
                    id = menu.solicitarID();
                    menu.mostrarMensaje("Ingrese el nuevo titulo de la pelicula");
                    titulo = menu.solicitarTitulo();
                    fechaEstreno = null;

                        while (fechaEstreno == null) {

                            menu.mostrarMensaje(
                                "Ingrese la nueva fecha de estreno en formato dd/MM/yyyy"
                            );

                            String fecha_estreno = menu.solicitarFecha();

                            try {

                                SimpleDateFormat sdf =
                                    new SimpleDateFormat("dd/MM/yyyy");

                                sdf.setLenient(false);

                                fechaEstreno = sdf.parse(fecha_estreno);

                            } catch (Exception e) {

                                menu.mostrarMensaje(
                                    "Ocurrio un error con la fecha, " +
                                    "verifique el formato dd/MM/yyyy"+ e.getMessage()
                                );
                            }
                        }

                        menu.mostrarMensaje("Ingrese la nueva Clasificacion Edad");
                        clasificacionEdad = menu.solicitarClasificacionEdad();

                        boolean actualizar = dao.actualizar(new Pelicula(id,titulo,fechaEstreno,clasificacionEdad));
                        menu.actualizarPelicula(actualizar);

                        break;
                case 5:
                    menu.mostrarMensaje("Ingrese un ID");
                    id = menu.solicitarID();
                    boolean eliminar = dao.eliminar(id);
                    menu.eliminarPelicula(eliminar);
                    break;
                default:
                    menu.mostrarMensaje("Opcion ingresada no es valida, por favor verifique");
                    break;
            }
        } while (opcion != 0);       
    }
    
}
