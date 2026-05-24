package servlets;

import dao.VehicleDAO;
import dao.VehicleDAOImpl;
import models.Vehicle;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

public class VehicleManagerDashboardServlet extends HttpServlet {
    private final VehicleDAO vehicleDAO = new VehicleDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!RoleAccess.requireRole(request, response, RoleAccess.VEHICLE_MANAGER)) {
            return;
        }

        List<Vehicle> vehicles = vehicleDAO.getAll();
        request.setAttribute("vehicles", vehicles);
        request.setAttribute("totalVehicles", vehicles != null ? vehicles.size() : 0);
        request.getRequestDispatcher("/pages/vehicle-manager-dashboard.jsp").forward(request, response);
    }
}


