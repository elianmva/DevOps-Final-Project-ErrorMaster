<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String issue = request.getParameter("issue");
    String title = "";
    String explanation = "";
    String action = "";
    String error = "";

    if (issue != null) {
        issue = issue.trim();
        if (issue.isEmpty()) {
            error = "יש להזין קוד שגיאה או שם שירות.";
        } else if (issue.equals("502")) {
            title = "502 - Bad Gateway";
            explanation = "שרת התיווך קיבל תשובה לא תקינה מהשירות שאליו פנה.";
            action = "בדקו אם השירות מגיב בכתובת ובפורט שהוגדרו בשרת התיווך.";
        } else if (issue.equals("404")) {
            title = "404 - Not Found";
            explanation = "השרת לא מצא את הדף המבוקש.";
            action = "בדקו שהכתובת תואמת לשם התיקייה ולמיקום הקובץ ב־Tomcat.";
        } else if (issue.equalsIgnoreCase("OOM")) {
            title = "OOM - Out of Memory";
            explanation = "לתהליך חסר זיכרון להמשך הפעולה.";
            action = "בדקו ביומן השגיאות איזה סוג זיכרון אזל ומה הייתה צריכת הזיכרון לפני התקלה.";
        } else if (issue.equalsIgnoreCase("Jenkins")) {
            title = "Jenkins";
            explanation = "כשל בבנייה יכול להתרחש בכל אחד משלבי העבודה ב־Jenkins.";
            action = "פתחו את Console Output וחפשו את השגיאה הראשונה בשלב שנכשל.";
        } else if (issue.equals("300")) {
            title = "300 - Multiple Choices";
            explanation = "לבקשה יש יותר מתגובה או מכתובת יעד אפשרית אחת.";
            action = "בדקו את הגדרות הניתוב בשרת וודאו שמוגדר נתיב ברירת מחדל ברור.";  
        } else {
            error = "הערך לא מוכר. נסו אחת מהדוגמאות שמעל שדה הקלט.";
        }
    }
%>
<!DOCTYPE html>
<html lang="he" dir="rtl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>ErrorMaster</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<main>
    <h1>ErrorMaster</h1>
    <% if ("runbook".equals(request.getParameter("view"))) { %>
        <h2>מדריך פתרון תקלות (Runbook)</h2>
        <ul>
            <li><b>502</b> – בדקו אם השירות מגיב ישירות והשוו בין יומן השירות ליומן שרת התיווך בזמן התקלה.</li>
            <li><b>404</b> – בדקו את שם התיקייה ואת האותיות הגדולות והקטנות בנתיב. נסו לפתוח את הקובץ ישירות.</li>
            <li><b>OOM</b> – השוו את צריכת הזיכרון למגבלה שהוגדרה לתהליך ובדקו אם הצריכה ירדה כשהעומס פחת.</li>
            <li><b>Jenkins</b> – השוו את ההרצה שנכשלה להרצה האחרונה שהצליחה ובדקו מה השתנה בקוד ובהגדרות הבנייה.</li>
            <li><b>300</b> – בדקו אם מוגדרות הפניות כפולות או כמה גרסאות לאותו משאב בהגדרות השרת.</li>
        </ul>
        <a href="index.jsp">חזרה לאבחון</a>
    <% } else { %>
        <form action="index.jsp" method="get">
            <label for="issue">הזינו קוד שגיאה או שם שירות</label>
            <p>לדוגמה <bdi>502, 404, 300, OOM, Jenkins</bdi></p>
            <input type="text" id="issue" name="issue" dir="ltr" maxlength="64">
            <button type="submit" id="diagnose">אבחן תקלה</button>
        </form>

        <% if (!error.isEmpty()) { %>
            <p role="alert"><%= error %></p>
        <% } else if (!title.isEmpty()) { %>
            <section id="diagnosis">
                <h2><bdi><%= title %></bdi></h2>
                <p><%= explanation %></p>
                <p id="action"><b>פעולה מומלצת:</b> <%= action %></p>
            </section>
        <% } %>
        <a id="runbook" href="index.jsp?view=runbook">מדריך פתרון תקלות (Runbook)</a>
    <% } %>
</main>
</body>
</html>
