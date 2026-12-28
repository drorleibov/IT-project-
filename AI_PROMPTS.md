## AI Assistance – Homework 3

We used ChatGPT to help us understand the assignment, work with the data sources, organize the information in SOURCE.md, and troubleshoot issues during the project.

**Prompt:**

"אנחנו סטודנטיות בקורס יסודות טכנולוגיית מידע וצריכות עזרה בתרגיל 3, בעיקר בחלק של הפרויקט. תעזור לנו להבין את דרישות התרגיל ואת חוזה הפרויקט, לאסוף דגימות מידע ממקורות הנתונים שבחרנו ולארגן את המידע בקבצים המתאימים. בנוסף, תעזור לנו להבין איך לבנות את SOURCE.md בהתאם להוראות המרצה. אנחנו רוצות לעבוד צעד אחר צעד, לקבל הסברים על הפקודות ולבצע את הפעולות בעצמנו. נשלח לך את התוצאות כדי שתעזור לנו לבדוק אותן ולתקן בעיות במידת הצורך. חשוב לנו להיצמד לחומר שנלמד בקורס."

We executed the commands ourselves, collected and checked the data samples, and reviewed the documentation before submitting the project.

---

## AI Assistance – Homework 4

We used ChatGPT to understand the commands, develop and test the data collection script, and troubleshoot errors encountered during the assignment.

**Prompt:**

"אנחנו צריכות עזרה בתרגיל 4 בקורס יסודות טכנולוגיית מידע, בעיקר בכתיבת הסקריפט collect.sh עבור הפרויקט שלנו. תעזור לנו להתקדם שלב אחר שלב ולהבין כיצד להשתמש בפקודות curl, jq ו־IO Redirection כדי לאסוף נתונים באופן אוטומטי ולשמור אותם בתיקיות ובקבצים המתאימים לפי חוזה הפרויקט. אנחנו רוצות להבין כל פקודה לפני שאנחנו משתמשות בה ולבצע את הפעולות בעצמנו. נשלח לך את הפלטים ואת השגיאות שנקבל כדי שתעזור לנו להבין ולתקן אותן. חשוב לנו לשמור על מבנה הנתונים הקיים ולהיצמד להוראות המרצה ולחומר הנלמד."

We wrote and ran the commands, tested the script, checked the JSON output, resolved errors, and uploaded the completed script to GitHub.
---

## AI Assistance – Homework 5

We used ChatGPT to understand the assignment, transfer the project to the course server, configure automatic data collection using cron, and troubleshoot connection issues.

**Prompt:**

"אני צריכה שתעזור לי לבצע את תרגיל 5 בקורס יסודות טכנולוגיית מידע. תסביר לי את כל השלבים בצורה מפורטת וברמה של סטודנטית, בלי לדלג על שום דבר. בחלק של הפרויקט תעזור לי להבין איך להעביר את הפרויקט לשרת הקורס באמצעות rsync, להתחבר באמצעות ssh ולהגדיר הרצה אוטומטית של collect.sh כל חמש דקות בהתאם לתכנון שלנו. תעזור לי לבדוק את התוצאות ולהבין איך להתמודד עם תקלות, תוך היצמדות לחומר שנלמד בקורס."

We executed the commands ourselves, checked the transferred files, tested the collection script manually on the server, and configured the scheduled execution.

---
## AI Assistance – Homework 6
We used Claude (Anthropic) to understand the curl options required in the assignment and to add response-code and data-validation checks to collect.sh.

**Prompt:**
"I need help with the project question of Homework 6. Update collect.sh so every curl runs with --retry, --retry-delay, --max-time and --user-agent, the script checks that the response code is 200, and the file is first saved outside raw/, validated, and only then moved with mv. Keep the existing structure and use only tools from the course."

We tested the script, checked the JSON output, and uploaded it to GitHub.
---

## AI Assistance – Homework 7

We used ChatGPT to understand the assignment requirements, develop the normalization and missing-snapshot detection scripts, and troubleshoot issues during the project.

**Prompt (summary of our requests):**

"אנחנו צריכות עזרה בתרגיל 7 בקורס יסודות טכנולוגיית מידע, בעיקר בחלק של הפרויקט. תעזור לנו להבין כיצד לבנות את הסקריפט normalise.sh באמצעות Bash, jq ו־sort, כדי לאחד את כל קובצי הנתונים שאספנו לקובץ CSV אחד בהתאם לסכמה שהגדרנו ב־SOURCE.md. בנוסף, תעזור לנו לבנות את הסקריפט gaps.sh לזיהוי דגימות חסרות בהתאם לתדירות האיסוף שהגדרנו ב־cron. אנחנו רוצות להתקדם צעד אחר צעד, להבין את הפקודות ולבצע את הפעולות בעצמנו. נשלח לך את הפלטים כדי שתעזור לנו לבדוק את תקינות התוצאות ולפתור בעיות במידת הצורך. חשוב לנו לשמור על מבנה הפרויקט הקיים ולהיצמד להוראות המרצה ולחומר שנלמד בקורס."

We executed the commands ourselves, reviewed the scripts, checked the CSV structure and row count, and verified that repeated executions produced identical results. ChatGPT also assisted in updating `normalise.sh` to skip invalid snapshots, print a warning, and continue processing without modifying the original raw data. Following the correction, both scripts were successfully tested on the course server, producing the expected results.

---

## AI Assistance - Homework 8

We used ChatGPT to understand the assignment requirements, develop the analysis script, select relevant metrics for our research question, and troubleshoot technical issues.

**Prompt (summary of our requests):**

"אנחנו צריכות עזרה בשאלה 3 בתרגיל 8 בקורס יסודות טכנולוגיות מידע. תעזור לנו לבנות סקריפט analyse.sh באמצעות Bash ו-jq שינתח את הנתונים שאספנו בהתאם לשאלת המחקר שלנו. אנחנו רוצות לבדוק את פערי מחירי הקנייה והמכירה בין Kraken ו-Bitstamp לאורך שעות היום ואת הקשר שלהם למרווחי המחירים ולכמויות הביטקוין בחמש רמות המחיר. תעזור לנו ליצור קובץ findings.csv שיתאים גם להצגת הממצאים בהמשך הפרויקט. תסביר לנו את הקוד שלב אחרי שלב ותעזור לנו לבדוק את התוצאות."

ChatGPT suggested the analysis approach and generated code for the script, including the hourly averages and the comparison between high and low price gaps. We entered and executed the code on the course server, reviewed the output, and verified that all 5,795 valid snapshots were included in the analysis. We also checked the structure of findings.csv and examined the results in relation to our research question.

## Homework 9 - Docker

Tool: ChatGPT

We used ChatGPT to understand the Docker requirements,
identify the required packages, assist with writing the
Dockerfile and explain the Docker commands.

We also used it to review the build and execution results.
The Docker image was built and tested in our Ubuntu
environment.
