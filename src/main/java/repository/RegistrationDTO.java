package repository;

import java.sql.Date;

import org.springframework.format.annotation.DateTimeFormat;

public class RegistrationDTO {
	private String soCMND;
	private String hoTen;
	private String email;
	private String soDT;
	private String diaChi;

	// Trường TOT_NGHIEP
	private String maTruong;
	private String maNganh;
	private String heTN;

	// Yêu cầu 2.4: Ngày tốt nghiệp
	@DateTimeFormat(pattern = "yyyy-MM-dd") // Giữ lại để Spring ánh xạ Date
	private Date ngayTN;

	private String loaiTN;

	public RegistrationDTO() {
	}

	public String getSoCMND() {
		return soCMND;
	}

	public void setSoCMND(String soCMND) {
		this.soCMND = soCMND;
	}

	public String getHoTen() {
		return hoTen;
	}

	public void setHoTen(String hoTen) {
		this.hoTen = hoTen;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getSoDT() {
		return soDT;
	}

	public void setSoDT(String soDT) {
		this.soDT = soDT;
	}

	public String getDiaChi() {
		return diaChi;
	}

	public void setDiaChi(String diaChi) {
		this.diaChi = diaChi;
	}

	public String getMaTruong() {
		return maTruong;
	}

	public void setMaTruong(String maTruong) {
		this.maTruong = maTruong;
	}

	public String getMaNganh() {
		return maNganh;
	}

	public void setMaNganh(String maNganh) {
		this.maNganh = maNganh;
	}

	public String getHeTN() {
		return heTN;
	}

	public void setHeTN(String heTN) {
		this.heTN = heTN;
	}

	public Date getNgayTN() {
		return ngayTN;
	}

	public void setNgayTN(Date ngayTN) {
		this.ngayTN = ngayTN;
	}

	public String getLoaiTN() {
		return loaiTN;
	}

	public void setLoaiTN(String loaiTN) {
		this.loaiTN = loaiTN;
	}
}
