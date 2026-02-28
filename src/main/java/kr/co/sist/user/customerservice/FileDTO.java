package kr.co.sist.user.customerservice;

public class FileDTO {
	
	private int fileNum;
	private String fileName;
	
	public FileDTO() {
		super();
	}
	public FileDTO(int fileNum, String fileName) {
		super();
		this.fileNum = fileNum;
		this.fileName = fileName;
	}
	public int getFileNum() {
		return fileNum;
	}
	public void setFileNum(int fileNum) {
		this.fileNum = fileNum;
	}
	public String getFileName() {
		return fileName;
	}
	public void setFileName(String fileName) {
		this.fileName = fileName;
	}
	@Override
	public String toString() {
		return "FileDTO [fileNum=" + fileNum + ", fileName=" + fileName + "]";
	}
	
	

}
