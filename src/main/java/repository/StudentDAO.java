package repository;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import model.Nganh;
import model.Truong;

@Repository
public class StudentDAO {
	@Autowired
	private JdbcTemplate jdbcTemplate;

	// Yêu cầu 2.1: Lưu thông tin sinh viên và tốt nghiệp
	public void saveRegistrationInfo(RegistrationDTO form) {
		String sqlSV = "INSERT INTO SINHVIEN (SoCMND, HoTen, Email, SoDT, DiaChi) VALUES (?, ?, ?, ?, ?) ON DUPLICATE KEY UPDATE HoTen=VALUES(HoTen)";
		jdbcTemplate.update(sqlSV, form.getSoCMND(), form.getHoTen(), form.getEmail(), form.getSoDT(),
				form.getDiaChi());

		String sqlTN = "INSERT INTO TOT_NGHIEP (SoCMND, MaTruong, MaNganh, HeTN, NgayTN, LoaiTN) VALUES (?, ?, ?, ?, ?, ?)";
		jdbcTemplate.update(sqlTN, form.getSoCMND(), form.getMaTruong(), form.getMaNganh(), form.getHeTN(),
				form.getNgayTN(), form.getLoaiTN());
	}

	// Yêu cầu 2.2: Lấy danh sách Trường cho ComboBox
	public List<Truong> getAllTruongs() {
		return jdbcTemplate.query("SELECT MaTruong, TenTruong FROM TRUONG", (rs, rowNum) -> {
			Truong t = new Truong();
			t.setMaTruong(rs.getString("MaTruong"));
			t.setTenTruong(rs.getString("TenTruong"));
			return t;
		});
	}

	// Yêu cầu 2.2: Lấy danh sách Ngành cho ComboBox
	public List<Nganh> getAllNganhs() {
		return jdbcTemplate.query("SELECT MaNganh, TenNganh FROM NGANH", (rs, rowNum) -> {
			Nganh n = new Nganh();
			n.setMaNganh(rs.getString("MaNganh"));
			n.setTenNganh(rs.getString("TenNganh"));
			return n;
		});
	}
}
