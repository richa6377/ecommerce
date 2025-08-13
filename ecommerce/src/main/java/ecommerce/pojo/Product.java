package ecommerce.pojo;

public  class Product {
	private String productId;
	private String productName;
	private String productDisc;
	private int productPrice;
	private int productStock;
	private String productImage;
	private String category;
	
	
	
	public String getCategory() {
		return category;
	}



	public void setCategory(String category) {
		this.category = category;
	}
	private static int  kitterecord=4;    
	
	public static int getkitterecord() {
		return kitterecord;
	}
	
	
	
	public String getProductId() {
		return productId;
	}
	public void setProductId(String productId) {
		this.productId = productId;
	}
	public String getProductName() {
		return productName;
	}
	public void setProductName(String productName) {
		this.productName = productName;
	}
	public String getProductDisc() {
		return productDisc;
	}
	public void setProductDisc(String productDisc) {
		this.productDisc = productDisc;
	}
	
	public int getProductPrice() {
		return productPrice;
	}
	public void setProductPrice(int productPrice) {
		this.productPrice = productPrice;
	}
	public int getProductStock() {
		return productStock;
	}
	public void setProductStock(int productStock) {
		this.productStock = productStock;
	}
	public String getProductImage() {
		return productImage;
	}
	public void setProductImage(String productImage) {
		this.productImage = productImage;
	}

}
