package kr.co.sist.admin.dashboard;

public class JoinUserDTO {
	private String quarter;
	private int joinCnt;

	public String getQuarter() {
		return quarter;
	}

	public void setQuarter(String quarter) {
		this.quarter = quarter;
	}

	public int getJoinCnt() {
		return joinCnt;
	}

	public void setJoinCnt(int joinCnt) {
		this.joinCnt = joinCnt;
	}

	@Override
	public String toString() {
		return "JoinUserDTO [quarter=" + quarter + ", joinCnt=" + joinCnt + "]";
	}
}
