package dbutil;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class Dbconn {
	
	private Connection conn;
	
	public Connection getConnection() throws SQLException{
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			
			String url = "jdbc:mysql://localhost:3306/mydatabase?" +
			             "useUnicode=true&" +
			             "characterEncoding=UTF-8&" +
			             "serverTimezone=Asia/Shanghai&" +
			             "useSSL=false&" +
			             "allowPublicKeyRetrieval=true";
			
			conn = DriverManager.getConnection(url, "root", "cwj161214@");
			
			System.out.println("数据库连接成功！");
			
		} catch (ClassNotFoundException e) {
			System.out.println("错误：找不到MySQL驱动程序！");
			e.printStackTrace();
			throw new SQLException("MySQL Driver not found", e);
		} catch (SQLException e) {
			System.out.println("错误：数据库连接失败！请检查：");
			System.out.println("1. MySQL服务是否启动？");
			System.out.println("2. 数据库mydatabase是否存在？");
			System.out.println("3. 用户名密码是否正确？");
			e.printStackTrace();
			throw e;
		}
		return conn;
	}
	
	public void closeAll(Connection conn, Statement stat, ResultSet rs){
		if(rs!=null){
			try {
				rs.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}finally{
				if(stat!=null){
					try {
						stat.close();
					} catch (SQLException e) {
						e.printStackTrace();
					}finally{
						if(conn!=null){
							try {
								conn.close();
							} catch (SQLException e) {
								e.printStackTrace();
							}
						}
					}
				}
			}
		}
	}
	
}