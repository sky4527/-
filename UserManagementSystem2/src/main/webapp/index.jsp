<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
  <head>
    <title>用户综合管理系统 - 主界面</title>
    <style>
      body {
        font-family: Arial, sans-serif;
        background-color: #f5f5f5;
        margin: 0;
        padding: 20px;
      }
      .container {
        max-width: 800px;
        margin: 0 auto;
        background-color: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.1);
      }
      h1 {
        text-align: center;
        color: #333;
        margin-bottom: 30px;
      }
      .nav-grid {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 20px;
        margin-top: 20px;
      }
      .nav-item {
        padding: 20px;
        background-color: #4CAF50;
        color: white;
        text-decoration: none;
        border-radius: 8px;
        text-align: center;
        font-size: 16px;
        font-weight: bold;
        transition: background-color 0.3s;
      }
      .nav-item:hover {
        background-color: #45a049;
      }
      .nav-item.insert {
        background-color: #2196F3;
      }
      .nav-item.insert:hover {
        background-color: #1976D2;
      }
      .nav-item.update {
        background-color: #FF9800;
      }
      .nav-item.update:hover {
        background-color: #F57C00;
      }
      .nav-item.delete {
        background-color: #f44336;
      }
      .nav-item.delete:hover {
        background-color: #d32f2f;
      }
      .nav-item.search {
        background-color: #9C27B0;
      }
      .nav-item.search:hover {
        background-color: #7B1FA2;
      }
      .footer {
        text-align: center;
        margin-top: 30px;
        color: #666;
        font-size: 14px;
      }
    </style>
  </head>
  
  <body>
    <div class="container">
      <h1>👤 用户综合管理系统</h1>
      <p style="text-align: center; color: #666; margin-bottom: 20px;">
        请选择要执行的操作：
      </p>
      
      <div class="nav-grid">
        <a href="insert.jsp" class="nav-item insert">
          ➕ 添加用户
        </a>
        
        <a href="allShow.jsp" class="nav-item">
          👥 显示所有用户
        </a>
        
        <a href="update.jsp" class="nav-item update">
          ✏️ 更新用户信息
        </a>
        
        <a href="search.jsp" class="nav-item search">
          🔍 查询用户
        </a>
        
        <a href="dele.jsp" class="nav-item delete">
          🗑️ 删除用户
        </a>
      </div>
      
      <div class="footer">
        <p>面向对象软件案例分析与开发 - 实验五</p>
        <p>技术栈：JSP + JDBC + MySQL</p>
      </div>
    </div>
  </body>
</html>