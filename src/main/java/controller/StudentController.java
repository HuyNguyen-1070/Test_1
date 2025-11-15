package controller;

import java.util.Date;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import repository.RegistrationDTO;
import service.StudentService;

@Controller
public class StudentController {
	@Autowired
    private StudentService studentService;
    
    private String returnToForm(Model model) {
        model.addAttribute("truongs", studentService.getTruongList());
        model.addAttribute("nganhs", studentService.getNganhList());
        return "registrationForm";
    }

    @GetMapping("/register")
    public String showRegistrationForm(Model model) {
        model.addAttribute("registrationDTO", new RegistrationDTO());
        return returnToForm(model); 
    }
    @PostMapping("/register")
    public String registerStudent(@ModelAttribute("registrationDTO") RegistrationDTO form, 
                                  BindingResult result, Model model) {

        // --- Yêu cầu 2.3: KIỂM TRA BẮT BUỘC NHẬP THỦ CÔNG ---
        boolean hasError = false;
        
        if (form.getSoCMND() == null || form.getSoCMND().trim().isEmpty()) {
            result.rejectValue("soCMND", "error.soCMND", "Số CMND là bắt buộc nhập.");
            hasError = true;
        }

        if (form.getMaTruong() == null || form.getMaTruong().trim().isEmpty()) {
            result.rejectValue("maTruong", "error.maTruong", "Mã Trường là bắt buộc nhập.");
            hasError = true;
        }

        if (form.getMaNganh() == null || form.getMaNganh().trim().isEmpty()) {
            result.rejectValue("maNganh", "error.maNganh", "Mã Ngành là bắt buộc nhập.");
            hasError = true;
        }

        if (form.getNgayTN() == null) {
            result.rejectValue("ngayTN", "error.ngayTN", "Ngày tốt nghiệp là bắt buộc nhập.");
            hasError = true;
        }

        if (hasError) {
            return returnToForm(model); // Quay lại form nếu có lỗi bắt buộc nhập
        }
        
        // --- Yêu cầu 2.4: KIỂM TRA DỮ LIỆU HỢP LỆ NGÀY TỐT NGHIỆP ---
        if (form.getNgayTN().after(new Date())) {
             result.rejectValue("ngayTN", "ngayTN.future", "Ngày tốt nghiệp không được là ngày trong tương lai.");
             return returnToForm(model); // Quay lại form nếu lỗi logic ngày
        }

        studentService.registerGraduateInfo(form);

        return "redirect:/register?success";
    }
}
