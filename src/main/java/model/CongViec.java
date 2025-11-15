package model;

import java.sql.Date;

public class CongViec {
	private String soCMND;
	private Date ngayVaoCongTy;
	private String maNganh;
	private String tenCongViec;
	private String tenCongTy;
	private String diaChiCongTy;
	private Integer thoiGianLamViec;

	public CongViec() {
	}

	public CongViec(String soCMND, Date ngayVaoCongTy, String maNganh, String tenCongViec, String tenCongTy,
			String diaChiCongTy, Integer thoiGianLamViec) {
		this.soCMND = soCMND;
		this.ngayVaoCongTy = ngayVaoCongTy;
		this.maNganh = maNganh;
		this.tenCongViec = tenCongViec;
		this.tenCongTy = tenCongTy;
		this.diaChiCongTy = diaChiCongTy;
		this.thoiGianLamViec = thoiGianLamViec;
	}

	public String getSoCMND() {
		return soCMND;
	}

	public void setSoCMND(String soCMND) {
		this.soCMND = soCMND;
	}

	public Date getNgayVaoCongTy() {
		return ngayVaoCongTy;
	}

	public void setNgayVaoCongTy(Date ngayVaoCongTy) {
		this.ngayVaoCongTy = ngayVaoCongTy;
	}

	public String getMaNganh() {
		return maNganh;
	}

	public void setMaNganh(String maNganh) {
		this.maNganh = maNganh;
	}

	public String getTenCongViec() {
		return tenCongViec;
	}

	public void setTenCongViec(String tenCongViec) {
		this.tenCongViec = tenCongViec;
	}

	public String getTenCongTy() {
		return tenCongTy;
	}

	public void setTenCongTy(String tenCongTy) {
		this.tenCongTy = tenCongTy;
	}

	public String getDiaChiCongTy() {
		return diaChiCongTy;
	}

	public void setDiaChiCongTy(String diaChiCongTy) {
		this.diaChiCongTy = diaChiCongTy;
	}

	public Integer getThoiGianLamViec() {
		return thoiGianLamViec;
	}

	public void setThoiGianLamViec(Integer thoiGianLamViec) {
		this.thoiGianLamViec = thoiGianLamViec;
	}

}
