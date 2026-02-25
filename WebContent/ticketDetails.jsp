<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
 <link rel="stylesheet" href="./Styles/Guwani/header3.css">
    <link rel="stylesheet" href="./Styles/Guwani/footer3.css">
<title>Ticket Table</title>
</head>
<body style="font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #e9f5ff; padding: 40px;">

<div id="header-placeholder"></div>

<div style="max-width: 1000px;
margin: auto; background-color: #ffffff; padding: 30px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.1);">

    
   <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
    <h2 style="color: #007BFF; margin: 0;">Ticket Table</h2>
    <a href="ticketInset.jsp">
        <button style="padding: 10px 20px; background-color: #17a2b8; color: white; border: none; border-radius: 4px; cursor: pointer;">
            Add New Ticket
        </button>
    </a>
</div>


   
    <table style="width: 100%; border-collapse: collapse;">
        <tr style="background-color: #007BFF; color: white;">
            <th style="padding: 12px; border: 1px solid #ddd;">ID</th>
            <th style="padding: 12px; border: 1px solid #ddd;">Student Name</th>
            <th style="padding: 12px; border: 1px solid #ddd;">Student ID</th>
            <th style="padding: 12px; border: 1px solid #ddd;">Faculty</th>
            <th style="padding: 12px; border: 1px solid #ddd;">Contact Number</th>
            <th style="padding: 12px; border: 1px solid #ddd;">Category</th>
            <th style="padding: 12px; border: 1px solid #ddd;">Subject</th>
            <th style="padding: 12px; border: 1px solid #ddd;">Message</th>
            <th style="padding: 12px; border: 1px solid #ddd; width:150px" >Action</th>            
                     
        </tr>
        
        <c:forEach var="ticket" items="${allTickets}">
            <tr style="text-align: center; background-color: #f9f9f9;">
                <td style="padding: 10px; border: 1px solid #ddd;">${ticket.id}</td>
                <td style="padding: 10px; border: 1px solid #ddd;">${ticket.student_name}</td>
                <td style="padding: 10px; border: 1px solid #ddd;">${ticket.student_id}</td>
                <td style="padding: 10px; border: 1px solid #ddd;">${ticket.faculty}</td>
                <td style="padding: 10px; border: 1px solid #ddd;">${ticket.contact_number}</td>
                                <td style="padding: 10px; border: 1px solid #ddd;">${ticket.category}</td>
                                <td style="padding: 10px; border: 1px solid #ddd;">${ticket.subject}</td>
                                <td style="padding: 10px; border: 1px solid #ddd;">${ticket.message}</td>
                
                <td style="padding: 10px; border: 1px solid #ddd;">
                    <!-- Update -->
                    <a href="updateG.jsp?id=${ticket.id}&student_name=${ticket.student_name}&student_id=${ticket.student_id}&faculty=${ticket.faculty}&contact_number=${ticket.contact_number}&category=${ticket.category}&subject=${ticket.subject}&message=${ticket.message}" 
                       style="text-decoration: none;">
                        <button style="padding: 6px 12px; margin-right: 5px; background-color: #28a745; color: white; border: none; border-radius: 4px; cursor: pointer;">Update</button>
                    </a>
                    

                    
                    <button type="button" onclick="openModal(${ticket.id})"
                        style="padding: 6px 12px; background-color: #dc3545; color: white; border: none; border-radius: 4px; cursor: pointer;">
                        Delete
                    </button>

                    
                    <div id="modal-${ticket.id}" class="modal" style="display:none; position:fixed; top:0; left:0; width:100%; height:100%; background-color:rgba(0,0,0,0.5); z-index:1000;">
                        <div style="background:white; padding:20px; border-radius:8px; width:300px; margin:150px auto; text-align:center;">
                            <p style="font-size: 16px; margin-bottom: 20px;">Are you sure you want to delete this ticket?</p>
                            <form action="DeleteServlet" method="post" style="display:inline;">
                                <input type="hidden" name="id" value="${ticket.id}">
                                <button type="submit" style="background-color:#dc3545; color:white; border:none; padding:8px 16px; border-radius:4px; cursor:pointer;">Delete</button>
                            </form>
                            <button onclick="closeModal(${ticket.id})"
                                style="margin-left:10px; background-color: #6c757d; color:white; border:none; padding:8px 16px; border-radius:4px; cursor:pointer;">
                                Cancel
                            </button>
                        </div>
                    </div>
                </td>
            </tr>
        </c:forEach>
    </table>
    
    
</div>
	
	
	
<!-- JavaScript-->
<script>
    function openModal(id) {
        document.getElementById('modal-' + id).style.display = 'block';
    }
    function closeModal(id) {
        document.getElementById('modal-' + id).style.display = 'none';
    }
</script>

<script>
    // Auto-resize textarea function
    function autoResize(textarea) {
        textarea.style.height = 'auto';
        textarea.style.height = textarea.scrollHeight + 'px';
    }

    // Load header
    fetch('./Styles/Guwani/Header3.html')
        .then(response => response.text())
        .then(data => {
            document.getElementById('header-placeholder').innerHTML = data;
            // Initialize mobile menu functionality
            const mobileMenuButton = document.getElementById('mobile-menu-button');
            const mobileMenu = document.getElementById('mobile-menu');
            
            mobileMenuButton.addEventListener('click', function() {
                mobileMenu.classList.toggle('hidden');
            });

            document.addEventListener('click', function(event) {
                if (!mobileMenu.contains(event.target) && !mobileMenuButton.contains(event.target)) {
                    mobileMenu.classList.add('hidden');
                }
            });
        });

    // Load footer
    window.addEventListener('load', function() {
        fetch('./Styles/Footer3.html')
            .then(response => response.text())
            .then(data => {
                document.getElementById('footer-placeholder').innerHTML = data;
                document.getElementById('footer-placeholder').offsetHeight;
            });
    });
    </script>

</body>
</html>
