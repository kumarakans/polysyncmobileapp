from pathlib import Path

import fitz


SOURCE = Path(r"C:\Users\anshu\OneDrive\Documents\final1project.pdf")
OUTPUT = Path(r"C:\Users\anshu\AndroidStudioProjects\polysync\final1project_edited.pdf")


CONTENTS = [
    (
        "Chapter 1",
        "Introduction",
        [
            "1.1 Introduction to the Project",
            "1.2 Background of the System",
            "1.3 Problem Statement",
            "1.4 Objectives of the Project",
            "1.5 Scope of the Project",
            "1.6 Advantages of the System",
        ],
        "1-10",
    ),
    (
        "Chapter 2",
        "Literature Review",
        [
            "2.1 Existing School Management Systems",
            "2.2 Traditional Administrative Methods",
            "2.3 Drawbacks of Manual Systems",
            "2.4 Need for Automation",
            "2.5 Review of Modern Dashboard Systems",
        ],
        "11-14",
    ),
    (
        "Chapter 3",
        "Proposed System",
        [
            "3.1 Overview of PolySync Dashboard",
            "3.2 System Features",
            "3.3 Role-Based Access Control",
            "3.4 Admin Dashboard Functions",
            "3.5 Data Management System",
        ],
        "15-19",
    ),
    (
        "Chapter 4",
        "Requirement Analysis",
        [
            "4.1 Functional Requirements",
            "4.2 Non-Functional Requirements",
            "4.3 Hardware Requirements",
            "4.4 Software Requirements",
            "4.5 Security Requirements",
        ],
        "20-26",
    ),
    (
        "Chapter 5",
        "System Design",
        [
            "5.1 Overall Architecture",
            "5.2 Frontend Design",
            "5.3 Backend Design",
            "5.4 Database Design",
            "5.5 UI/UX Structure",
        ],
        "27-32",
    ),
    (
        "Chapter 6",
        "Database Design",
        [
            "6.1 Introduction to Database",
            "6.2 Student Document Structure",
            "6.3 Teacher Document Structure",
            "6.4 Class Document Structure",
            "6.5 Relationship Mapping",
        ],
        "33-38",
    ),
    (
        "Chapter 7",
        "Technology Stack",
        [
            "7.1 Frontend Technologies",
            "7.2 Backend Technologies",
            "7.3 Database Technologies",
            "7.4 Authentication Technologies",
            "7.5 Deployment Tools",
        ],
        "39-43",
    ),
    (
        "Chapter 8",
        "Frontend Implementation",
        [
            "8.1 Authentication Page (index.html)",
            "8.2 CSS Design Tokens (styles.css)",
            "8.3 Authentication Flow (script.js)",
            "8.4 Session Management (script.js)",
            "8.5 Sidebar Navigation and Responsive Layout",
        ],
        "44-52",
    ),
    (
        "Chapter 9",
        "Backend Implementation",
        [
            "9.1 Server Setup and Database Connection",
            "9.2 Authentication API Endpoint",
            "9.3 Teacher Management",
            "9.4 CRUD Operations",
            "9.5 Session Management",
        ],
        "53-60",
    ),
    (
        "Chapter 10",
        "Authentication and Security",
        [
            "10.1 Admin Login System",
            "10.2 Password Security",
            "10.3 Session Handling",
            "10.4 Protected Routes",
            "10.5 Data Protection",
        ],
        "61-65",
    ),
    (
        "Chapter 11",
        "Dashboard Features",
        [
            "11.1 Student Management",
            "11.2 Teacher Management",
            "11.3 Class Management",
            "11.4 Analytics Dashboard",
            "11.5 Notifications System",
        ],
        "66-70",
    ),
    (
        "Chapter 12",
        "Flutter Mobile Application",
        [
            "12.1 Overview",
            "12.2 Login Screen",
            "12.3 API Service",
            "12.4 Color Palette",
        ],
        "71-75",
    ),
    (
        "Chapter 13",
        "Testing and Validation",
        [
            "13.1 Unit Testing",
            "13.2 Integration Testing",
            "13.3 UI Testing",
            "13.4 Performance Testing",
            "13.5 Security Testing",
        ],
        "76-82",
    ),
    (
        "Chapter 14",
        "Results and Outcomes",
        [
            "14.1 Login Page",
            "14.2 Dashboard Interface",
            "14.3 Student Section",
            "14.4 Teacher Section",
            "14.5 Analytics Overview",
        ],
        "83-86",
    ),
    (
        "Chapter 15",
        "Future Scope",
        [
            "15.1 Mobile App Integration",
            "15.2 Cloud Storage Support",
            "15.3 AI-Based Analytics",
            "15.4 Smart Notifications",
            "15.5 Advanced Reporting System",
        ],
        "87-90",
    ),
    (
        "Chapter 16",
        "Conclusion and References",
        [
            "16.1 Project Summary",
            "16.2 Learning Outcomes",
            "16.3 Advantages of the System",
            "16.4 References",
            "16.5 Websites and Documentation Consulted",
        ],
        "91-96",
    ),
]


PAGE_GROUPS = [
    CONTENTS[:6],
    CONTENTS[6:11],
    CONTENTS[11:],
]


def add_box(page, rect, text, size=10, font="Times-Roman", align=0, bold=False):
    fontname = "Times-Bold" if bold else font
    page.insert_textbox(rect, text, fontsize=size, fontname=fontname, align=align, color=(0, 0, 0))


def draw_contents_page(page, roman, rows):
    w, h = page.rect.width, page.rect.height
    page.insert_text((72, 32), roman, fontsize=12, fontname="Times-Roman")
    add_box(page, fitz.Rect(0, 48, w, 75), "CONTENTS", size=14, bold=True, align=1)

    left, right = 44, w - 44
    top, bottom = 90, h - 52
    col_sr = left + 42
    col_title = left + 145
    col_section = right - 80
    col_pages = right

    row_count = len(rows)
    header_h = 28
    usable_h = bottom - top - header_h
    row_h = usable_h / row_count

    page.draw_rect(fitz.Rect(left, top, right, bottom), color=(0, 0, 0), width=0.7)
    for x in (col_sr, col_title, col_section, col_pages):
        page.draw_line((x, top), (x, bottom), color=(0, 0, 0), width=0.7)
    page.draw_line((left, top + header_h), (right, top + header_h), color=(0, 0, 0), width=0.7)

    add_box(page, fitz.Rect(left + 3, top + 7, col_sr - 3, top + header_h), "Sr. No.", size=9, bold=True, align=1)
    add_box(page, fitz.Rect(col_sr + 3, top + 7, col_title - 3, top + header_h), "Title", size=9, bold=True, align=1)
    add_box(page, fitz.Rect(col_title + 3, top + 7, col_section - 3, top + header_h), "Section", size=9, bold=True, align=1)
    add_box(page, fitz.Rect(col_section + 3, top + 7, col_pages - 3, top + header_h), "Pages", size=9, bold=True, align=1)

    y = top + header_h
    for index, (chapter, title, sections, pages) in enumerate(rows, start=1):
        y2 = y + row_h
        page.draw_line((left, y2), (right, y2), color=(0, 0, 0), width=0.7)

        absolute_index = CONTENTS.index((chapter, title, sections, pages)) + 1
        add_box(page, fitz.Rect(left + 3, y + 8, col_sr - 3, y2 - 4), f"{absolute_index}.", size=9, align=1)
        add_box(page, fitz.Rect(col_sr + 5, y + 8, col_title - 5, y2 - 4), f"{chapter}\n{title}", size=9, bold=True, align=1)
        add_box(page, fitz.Rect(col_title + 8, y + 6, col_section - 8, y2 - 4), "\n".join(sections), size=8.4)
        add_box(page, fitz.Rect(col_section + 3, y + 8, col_pages - 3, y2 - 4), pages, size=9, align=1)
        y = y2


def main():
    doc = fitz.open(SOURCE)
    width, height = doc[5].rect.width, doc[5].rect.height

    doc.delete_pages(5, 7)
    for offset in range(3):
        doc.new_page(pno=5 + offset, width=width, height=height)

    for page_index, roman, rows in zip(range(5, 8), ("vi", "vii", "viii"), PAGE_GROUPS):
        draw_contents_page(doc[page_index], roman, rows)

    doc.save(OUTPUT, garbage=4, deflate=True)
    doc.close()
    print(OUTPUT)


if __name__ == "__main__":
    main()
