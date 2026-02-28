package kr.co.sist.user.restarea;

public class RestAreaRangeDTO {
	private String field, keyword;// 검색필드 1,2 검색 값
	private String fieldStr;// 검색 필드값의 대응되는 컬럼명의 문자열
	private String url;// 이동할 url
	private String id;// 유저 id
	
	public String getFieldStr() {
		String[] fieldTitle = { "REST_AREA_NAME", "LINE"};
		int tempField = Integer.parseInt(field);
		if (!(tempField > 0 && tempField < 3)) {
			tempField = 1;
		} // end if
		fieldStr = fieldTitle[Integer.parseInt(field) - 1];
		return fieldStr;
	}
	

	public String getId() {
		return id;
	}

	public void setId(String id) {
		this.id = id;
	}


	public String getUrl() {
		return url;
	}

	public void setUrl(String url) {
		this.url = url;
	}

	public String getField() {
		return field;
	}

	public void setField(String field) {
		this.field = field;
	}

	public String getKeyword() {
		return keyword;
	}

	public void setKeyword(String keyword) {
		this.keyword = keyword;
	}


	@Override
	public String toString() {
		return "RestAreaRangeDTO [field=" + field + ", keyword=" + keyword + ", fieldStr=" + fieldStr + ", url=" + url
				+ ", id=" + id + "]";
	}
	
	

}
