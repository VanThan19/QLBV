package com.entity;

public class TinTuc {
	
	private int maTin;
    private String tieuDe;
    private String anhDaiDien;
    private String moTaNgan;
    private String noiDung;
	public TinTuc() {
		super();
		// TODO Auto-generated constructor stub
	}
	public TinTuc(int maTin, String tieuDe, String anhDaiDien, String moTaNgan, String noiDung) {
		super();
		this.maTin = maTin;
		this.tieuDe = tieuDe;
		this.anhDaiDien = anhDaiDien;
		this.moTaNgan = moTaNgan;
		this.noiDung = noiDung;
	}
	public int getMaTin() {
		return maTin;
	}
	public void setMaTin(int maTin) {
		this.maTin = maTin;
	}
	public String getTieuDe() {
		return tieuDe;
	}
	public void setTieuDe(String tieuDe) {
		this.tieuDe = tieuDe;
	}
	public String getAnhDaiDien() {
		return anhDaiDien;
	}
	public void setAnhDaiDien(String anhDaiDien) {
		this.anhDaiDien = anhDaiDien;
	}
	public String getMoTaNgan() {
		return moTaNgan;
	}
	public void setMoTaNgan(String moTaNgan) {
		this.moTaNgan = moTaNgan;
	}
	public String getNoiDung() {
		return noiDung;
	}
	public void setNoiDung(String noiDung) {
		this.noiDung = noiDung;
	}
    
    

}
