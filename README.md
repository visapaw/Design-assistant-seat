# Design-assistant-seat
<img width="1278" height="460" alt="image" src="https://github.com/user-attachments/assets/62c2f628-5f89-4f9f-b8c5-d4d4ef619603" />

## 1. Estimate Sit-to-stand & Stand-to-sit motion
<img width="1058" height="978" alt="image" src="https://github.com/user-attachments/assets/115ef78f-4d75-46c9-b990-ec1432919d32" />
<img width="1434" height="972" alt="image" src="https://github.com/user-attachments/assets/af39b322-dd29-4862-837f-8d03295f1ad4" />
  หาtorqueที่ต้องใช้ทำหรับช่วยให้คนท้องลุก
  
  Case 1: ช่วยลุก (ไม่ได้พิจารณา)  
   
  tau_up = ((M*g*cosd(theta))*(L/2)) + ((m*g + Cu)*(L/2).*cosd(theta + 5))  
  
  Case 2: ช่วยนั่ง  
  
  tau_down = ((M*g*cosd(theta))*(L/2)) + ((m*g - Cd)*(L/2).*cosd(theta + 5))
  ### Result
  <img width="1116" height="842" alt="image" src="https://github.com/user-attachments/assets/7eb3d528-fdcf-4413-940e-96f3e42e6e1f" />

## 2. Estimate Gas spring needed
<img width="1320" height="998" alt="image" src="https://github.com/user-attachments/assets/55b491de-61dd-4e1d-a685-00ef7a230252" />
  ### Result
  <img width="894" height="196" alt="image" src="https://github.com/user-attachments/assets/c6e4a456-8028-422c-80df-de85b998e9c2" />

## 3. Comparing Torque expected with created แล้วแต่ จะใช้ไม่ใช้ก็ได้
<img width="1648" height="990" alt="image" src="https://github.com/user-attachments/assets/e11ca070-2d53-417a-9048-17609f3b3fc2" />
  ### Result
  
  ยังไม่ได้gas spring ที่จะใช้
   
  
