package service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import model.Nganh;
import model.Truong;
import repository.RegistrationDTO;
import repository.StudentDAO;

@Service
public class StudentService {
	@Autowired 
    private StudentDAO studentDAO;
	public void registerGraduateInfo(RegistrationDTO form) {
        studentDAO.saveRegistrationInfo(form);
    }
    
    // Yêu cầu 2.2
    public List<Truong> getTruongList() {
        return studentDAO.getAllTruongs();
    }
    
    // Yêu cầu 2.2
    public List<Nganh> getNganhList() {
        return studentDAO.getAllNganhs();
    }
}
