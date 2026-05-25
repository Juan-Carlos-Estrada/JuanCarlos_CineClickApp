/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package org.juancarlos.model.dao;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import org.juancarlos.model.Pelicula;
import org.juancarlos.model.conexion.Conexion;

/**
 *
 * @author estra
 */
public class PeliculaDAOImpl implements PeliculaDAO{
    
    @Override
    public boolean insertar(Pelicula pelicula) {

    boolean respuesta = false;
    String query = "{call sp_crear_pelicula(?,?,?,?)}";

    try (
        Connection conexion = Conexion.conectar();
        CallableStatement stmt = conexion.prepareCall(query)
    ) {

        int i = 1;

        stmt.setInt(i++, pelicula.getId());
        stmt.setString(i++, pelicula.getTitulo());

        stmt.setDate(i++,
            new java.sql.Date(
                pelicula.getFechaEstreno().getTime()
            )
        );

        stmt.setInt(i++, pelicula.getClasificacionEdad());

        stmt.execute();
        respuesta = true;
    } catch (SQLException e) {

        System.out.println("Ocurrio un error SQL: " + e.getMessage());
        respuesta = false;

    }

    return respuesta;
}

    @Override
    public List<Pelicula> listar() {
        List<Pelicula> respuesta = new ArrayList<>();
        String query = "{call sp_listar_peliculas()}";
        try(Connection conexion = Conexion.conectar();
            CallableStatement call = conexion.prepareCall(query);
            ResultSet resultado = call.executeQuery()
                )
        {
            while(resultado.next()){
                Pelicula pelicula = new Pelicula();
                pelicula.setId(resultado.getInt("id"));
                pelicula.setTitulo(resultado.getString("titulo"));
                pelicula.setFechaEstreno(resultado.getDate("fecha_estreno"));
                pelicula.setClasificacionEdad(resultado.getInt("clasificacion_edad"));
                respuesta.add(pelicula);
                
            }
            
        }catch(SQLException e){
             System.out.println("Ocurrio un error SQL: " + e.getMessage());
        }
        return respuesta;
    }

@Override
public Pelicula buscar(int id) {

    Pelicula respuesta = null;

    String query = "{call sp_buscar_pelicula(?)}";

    try (
        Connection conexion = Conexion.conectar();
        CallableStatement call = conexion.prepareCall(query)
    ) {

        call.setInt(1, id);

        try (ResultSet resultado = call.executeQuery()) {

            if (resultado.next()) {

                respuesta = new Pelicula();

                respuesta.setId(
                    resultado.getInt("id")
                );

                respuesta.setTitulo(
                    resultado.getString("titulo")
                );

                respuesta.setFechaEstreno(
                    resultado.getDate("fecha_estreno")
                );

                respuesta.setClasificacionEdad(
                    resultado.getInt("clasificacion_edad")
                );
            }
        }

    } catch (Exception e) {

        System.out.println(
            "No se pudo encontrar la pelicula: "
            + e.getMessage()
        );
    }

    return respuesta;
}

    @Override
    public boolean actualizar(Pelicula pelicula) {
        boolean respuesta = false;
        String query = "{call sp_actualizar_pelicula(?,?,?,?)}";

        try (
            Connection conexion = Conexion.conectar();
            CallableStatement stmt = conexion.prepareCall(query)
        ) {

            int i = 1;

            stmt.setInt(i++, pelicula.getId());
            stmt.setString(i++, pelicula.getTitulo());

            stmt.setDate(i++,
                new java.sql.Date(
                    pelicula.getFechaEstreno().getTime()
                )
            );

            stmt.setInt(i++, pelicula.getClasificacionEdad());

            stmt.execute();
            respuesta = true;
        } catch (SQLException e) {

            System.out.println("Ocurrio un error SQL: " + e.getMessage());
            respuesta = false;

        }

        return respuesta;
    }

    @Override
    public boolean eliminar(int id) {
        boolean respuesta = false;
        String query = "{call sp_eliminar_pelicula(?)}";

        try (
            Connection conexion = Conexion.conectar();
            CallableStatement stmt = conexion.prepareCall(query)
        ) {

            int i = 1;

            stmt.setInt(i++, id);
            stmt.execute();
            respuesta = true;
        } catch (SQLException e) {

            System.out.println("Ocurrio un error SQL: " + e.getMessage());
            respuesta = false;

        }
        return respuesta;
    }
    
    
}
