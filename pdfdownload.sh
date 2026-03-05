from reportlab.platypus import (
    SimpleDocTemplate, Paragraph, Spacer,
    Table, TableStyle, KeepTogether
)
from reportlab.lib import colors
from reportlab.lib.styles import ParagraphStyle, getSampleStyleSheet
from reportlab.lib import pagesizes
from reportlab.lib.units import inch
import os

# ===============================
# FILE SAVE LOCATION
# ===============================
file_path = os.path.join(os.getcwd(), "Camera_Storage_Professional_Reportfinal.pdf")

doc = SimpleDocTemplate(
    file_path,
    pagesize=pagesizes.A4,
    rightMargin=30,
    leftMargin=30,
    topMargin=40,
    bottomMargin=40
)

elements = []
styles = getSampleStyleSheet()

# ===============================
# CUSTOM STYLES
# ===============================
title_style = styles["Title"]

section_style = ParagraphStyle(
    'section',
    parent=styles['Heading2'],
    textColor=colors.white,
    backColor=colors.HexColor("#2E4053"),
    spaceBefore=12,
    spaceAfter=12,
    leftIndent=6,
    padding=6
)

# ===============================
# TITLE
# ===============================
elements.append(Paragraph("CAMERA STORAGE ANALYSIS REPORT", title_style))
elements.append(Spacer(1, 0.3 * inch))

# ===============================
# TABLE FUNCTION
# ===============================
def create_table(data):
    table = Table(data, repeatRows=1)
    table.setStyle(TableStyle([
        ('BACKGROUND', (0, 0), (-1, 0), colors.HexColor("#D5D8DC")),
        ('TEXTCOLOR', (0, 0), (-1, 0), colors.black),
        ('GRID', (0, 0), (-1, -1), 0.5, colors.grey),
        ('ALIGN', (1, 1), (-1, -1), 'CENTER'),
        ('FONTNAME', (0, 0), (-1, -1), 'Helvetica'),
        ('FONTSIZE', (0, 0), (-1, -1), 9),
        ('BOTTOMPADDING', (0, 0), (-1, 0), 8),
    ]))
    return table


# ==========================================================
# FUNCTION TO ADD SECTION (Heading + Table Together)
# ==========================================================
def add_section(title, data):
    section = []
    section.append(Paragraph(title, section_style))
    section.append(Spacer(1, 0.2 * inch))
    section.append(create_table(data))
    elements.append(KeepTogether(section))
    elements.append(Spacer(1, 0.4 * inch))


# ==========================================================
# 1️⃣ VSPL CLOUD
# ==========================================================
vspl_cloud = [
    ["Stream", "Resolution", "Bitrate", "FPS", "1 Hr (MB)", "24 Hr (GB)" , "30 Days (GB)" , "45 Days (GB)"],
    ["Main", "1280x720", "512", "25", "209", "4.90" , "147" , "220.5"],
    ["Main", "1280x720", "100", "10", "165", "3.87" , "116.1" , "174.15"],
    ["Main", "1280x720", "50", "5", "145", "3.40" , "102" , "153"],
    ["Main", "1280x720", "20", "2", "103", "2.41" , "72.3" , "108.45"],
    ["Sub", "640x360", "256", "25", "117", "2.74" , "82.2" , "123.3"],
    ["Sub", "640x360", "100", "10", "52", "1.22" , "36.6" , "54.9"],
    ["Sub", "640x360", "50", "5", "44", "1.03" , "30.9" , "46.35"],
    ["Sub", "640x360", "20", "2", "33", "0.77" , "23.1" , "34.65"],
]
add_section("VSPL - CLOUD STORAGE DATA", vspl_cloud)


# ==========================================================
# 2️⃣ ATPL CLOUD
# ==========================================================
atpl_cloud = [
    ["Stream", "Resolution", "Bitrate", "FPS", "1 Hr (MB)", "24 Hr (GB)" , "30 Days (GB)" , "45 Days (GB)"],
    ["Main", "1280x720", "512", "20", "190", "4.45" , "133.5" , "200"],
    ["Main", "1280x720", "100", "10", "125", "2.93" , "87.9" , "131.8"],
    ["Main", "1280x720", "50", "5", "116", "2.72" , "81.6" , "122.4"],
    ["Main", "1280x720", "20", "2", "60", "1.41" , "42.3" , "63.4"],
    ["Sub", "640x360", "256", "20", "75", "1.76" , "52.8" , "79.2"],
    ["Sub", "640x360", "100", "10", "55", "1.29" , "38.7" , "58.05"],
    ["Sub", "640x360", "50", "5", "45", "1.05" , "31.5" , "47.2"],
    ["Sub", "640x360", "20", "2", "45", "1.05" , "31.5" , "47.2"],
]
add_section("ATPL - CLOUD STORAGE DATA", atpl_cloud)


# ==========================================================
# 3️⃣ ANYK CLOUD
# ==========================================================
anyk_cloud = [
    ["Stream", "Resolution", "Bitrate", "FPS", "1 Hr (MB)", "24 Hr (GB)" , "30 Days (GB)" , "45 Days (GB)"],
    ["Sub", "640x360", "256", "25", "86", "2.02" , "60.6" , "90.9"],
    ["Sub", "640x360", "100", "10", "46", "1.08" , "32.4" , "48.6"],
    ["Sub", "640x360", "50", "5", "42", "0.98" , "29.4" , "44.1"],
    ["Sub", "640x360", "20", "2", "38", "0.89" , "26.7" , "40.05"],
]
add_section("ANYK - CLOUD STORAGE DATA", anyk_cloud)


# ==========================================================
# 4️⃣ VSPL SD CARD
# ==========================================================
vspl_sd = [
    ["Resolution", "FPS", "Storage / Day (GB)", "With 10% Buffer" ,"30 Days (GB)" , "45 Days (GB)"],
    ["1920x1080", "20", "5.42", "6.0", "180" , "270"],
    ["1920x1080", "15", "4.07", "4.5" , "135" ,"202.5"],
    ["1280x720", "20", "5.25", "5.8" , "174" , "261"],
    ["1280x720", "15", "3.94", "4.3" , "129" , "193.5"],
    ["1280x720", "12", "4.88", "5.4" , "162" , "243"],
    ["1280x720", "5", "3.53", "3.9" , "117" , "175.5"],
]
add_section("VSPL - SD CARD STORAGE DATA", vspl_sd)


# ==========================================================
# 5️⃣ ATPL SD CARD
# ==========================================================
atpl_sd = [
    ["Scenario", "Bitrate", "Resolution", "FPS", "24 Hr Usage" ,"30 Days (GB)" , "45 Days (GB)"],
    ["Scenario 1", "512 kbps", "1280x720", "20", "≈ 5.5 GB" , "165" , "247.5"],
    ["Scenario 2", "256 kbps", "1280x720", "20", "≈ 5.2 GB" , "156" , "234"],
    ["Scenario 3", "256 kbps", "1280x720", "15", "≈ 5 GB" , "150" , "225"],
]
add_section("ATPL - SD CARD STORAGE DATA", atpl_sd)

# ==========================================================
# 6️⃣ ANYK & KKKK SD CARD STORAGE DATA
# ==========================================================
anyk_sd = [
    ["Resolution", "FPS", "24 Hour Size", "30 Days Storage (GB)", "45 Days (GB)"],
    ["1920x1080", "10", "~6.5 GB", "195", "292.5"],
    ["1920x1080", "5", "~6.2 GB", "186", "279"],
    ["1920x1080", "2", "~6 GB", "180", "270"],
    ["1280x720", "15", "~4.2 GB", "126", "189"],
    ["640x360", "5", "~1.2 GB", "36", "54"],
]

add_section("ANYK & KKKK - SD CARD STORAGE DATA", anyk_sd)

# ===============================
# BUILD PDF
# ===============================
doc.build(elements)

print("\nProfessional PDF Generated Successfully!")
print("Saved at:", file_path)
