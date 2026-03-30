<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="/">

<html>
<head>
    <title>Railway Concession</title>

   <style>
    body {
        font-family: 'Segoe UI', sans-serif;
        margin: 0;
        padding: 0;
        background: linear-gradient(135deg, #667eea, #764ba2);
        height: 100vh;
    }

    h2 {
        text-align: center;
        color: white;
        margin-top: 30px;
        letter-spacing: 1px;
    }

    table {
        border-collapse: collapse;
        width: 80%;
        margin: 40px auto;
        background: rgba(255, 255, 255, 0.95);
        border-radius: 12px;
        overflow: hidden;
        backdrop-filter: blur(10px);
        box-shadow: 0 8px 25px rgba(0,0,0,0.3);
    }

    th {
        background: linear-gradient(to right, #4facfe, #00c6ff);
        color: white;
        padding: 14px;
        font-weight: 600;
        text-transform: uppercase;
        font-size: 14px;
    }

    td {
        padding: 12px;
        text-align: center;
        color: #333;
    }

    tr:nth-child(even) {
        background-color: #f3f6ff;
    }

    tr:hover {
        background-color: #dbe4ff;
        transform: scale(1.01);
        transition: 0.2s;
    }
</style>
</head>

<body>

<h2>🚆 Railway Concession Students</h2>

<table>
<tr>
    <th>Name</th>
    <th>Roll No</th>
    <th>Branch</th>
    <th>Email</th>
    <th>From</th>
    <th>To</th>
</tr>

<xsl:for-each select="/students/student">
<tr>
    <td><xsl:value-of select="name"/></td>
    <td><xsl:value-of select="roll"/></td>
    <td><xsl:value-of select="branch"/></td>
    <td><xsl:value-of select="email"/></td>
    <td><xsl:value-of select="source"/></td>
    <td><xsl:value-of select="destination"/></td>
</tr>
</xsl:for-each>

</table>

</body>
</html>

</xsl:template>

</xsl:stylesheet>