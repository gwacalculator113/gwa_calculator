<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>GWA Calculator</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background: linear-gradient(120deg, #f3e7ff, #e2f0ff);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
        }
        
        .container {
            width: 100%;
            max-width: 650px;
            background-color: white;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.12);
            overflow: hidden;
            position: relative;
        }
        
        .header {
            background: linear-gradient(135deg, #2e7efa, #8e54e9);
            color: #fff;
            text-align: center;
            padding: 25px 20px;
            font-size: 26px;
            font-weight: bold;
            letter-spacing: 1.2px;
            position: relative;
            overflow: hidden;
        }
        
        .header::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.15) 0%, rgba(255,255,255,0) 70%);
            z-index: 1;
        }
        
        .content {
            padding: 25px;
        }
        
        .subject-row {
            display: flex;
            align-items: center;
            margin-bottom: 18px;
            gap: 12px;
            position: relative;
            padding: 16px;
            border-radius: 12px;
            background-color: #f7f7ff;
            transition: all 0.3s ease;
        }
        
        .subject-name {
            width: 110px;
            color: #6366f1;
            font-weight: 600;
            font-size: 16px;
            flex-shrink: 0;
        }
        
        input {
            width: 100px;
            padding: 12px;
            border: 1px solid #e0e0f0;
            border-radius: 10px;
            outline: none;
            transition: all 0.3s;
            font-size: 14px;
            background-color: white;
        }
        
        input:focus {
            border-color: #5e72e4;
            box-shadow: 0 0 0 3px rgba(94, 114, 228, 0.15);
        }
        
        .remove-btn {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background-color: #ff4757;
            color: white;
            border: none;
            display: flex;
            justify-content: center;
            align-items: center;
            cursor: pointer;
            font-size: 20px;
            font-weight: bold;
            transition: all 0.2s;
            flex-shrink: 0;
            box-shadow: 0 2px 4px rgba(255, 71, 87, 0.3);
        }
        
        .remove-btn:hover {
            background-color: #ff6b7a;
            transform: scale(1.05);
            box-shadow: 0 4px 8px rgba(255, 71, 87, 0.4);
        }
        
        .remove-btn:active {
            transform: scale(0.95);
            box-shadow: 0 2px 4px rgba(255, 71, 87, 0.3);
        }
        
        .buttons {
            display: flex;
            gap: 15px;
            margin-top: 25px;
            margin-bottom: 20px;
        }
        
        button:not(.remove-btn) {
            padding: 10px 18px;
            border: none;
            border-radius: 12px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s;
            flex: 1;
            letter-spacing: 0.5px;
            font-size: 14px;
        }
        
        .add-btn {
            background-color: #6366f1;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }
        
        .add-btn::before {
            content: '+';
            font-size: 18px;
            font-weight: bold;
        }
        
        .add-btn:hover {
            background-color: #5855eb;
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(99, 102, 241, 0.3);
        }
        
        .calculate-btn {
            background-color: #06b6d4;
            color: white;
        }
        
        .calculate-btn:hover {
            background-color: #0891b2;
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(6, 182, 212, 0.3);
        }
        
        .result {
            margin-top: 25px;
            padding: 25px 20px;
            background: linear-gradient(135deg, #f6f9ff, #f0f7ff);
            border-radius: 15px;
            text-align: center;
            display: none;
            border: 1px solid rgba(94, 114, 228, 0.1);
            transition: all 0.3s;
            position: relative;
        }
        
        .result-header {
            font-size: 18px;
            margin-bottom: 15px;
            color: #5e72e4;
            font-weight: 500;
        }
        
        .result-value {
            font-size: 42px;
            font-weight: bold;
            color: #2dce89;
            text-shadow: 0 2px 5px rgba(45, 206, 137, 0.2);
            margin-bottom: 5px;
        }
        
        .result::before {
            content: '✓';
            position: absolute;
            top: -15px;
            right: -15px;
            width: 40px;
            height: 40px;
            background-color: #2dce89;
            border-radius: 50%;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            box-shadow: 0 5px 15px rgba(45, 206, 137, 0.3);
        }
        
        @media (max-width: 550px) {
            .container {
                max-width: 100%;
            }
            
            .subject-row {
                flex-wrap: wrap;
                gap: 8px;
            }
            
            .subject-name {
                width: 100%;
                margin-bottom: 8px;
            }
            
            input {
                flex: 1;
                min-width: 80px;
            }
            
            .remove-btn {
                width: 40px;
                height: 40px;
                margin-top: 8px;
                align-self: center;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            ACADEMIC GRADE CALCULATOR
        </div>
        <div class="content">
            <div id="subjects-container">
                <!-- Subject rows will be added here -->
            </div>
            
            <div class="buttons">
                <button class="add-btn" id="add-subject">Add Subject</button>
                <button class="calculate-btn" id="calculate">Calculate GWA</button>
            </div>
            
            <div class="result" id="result">
                <div class="result-header">Your General Weighted Average is:</div>
                <div class="result-value" id="gwa-value">0.00</div>
            </div>
        </div>
    </div>
    
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            let subjectCount = 0;
            const subjectsContainer = document.getElementById('subjects-container');
            const addSubjectBtn = document.getElementById('add-subject');
            const calculateBtn = document.getElementById('calculate');
            const resultDiv = document.getElementById('result');
            const gwaValue = document.getElementById('gwa-value');
            
            // Add initial subjects
            addSubject();
            addSubject();
            
            addSubjectBtn.addEventListener('click', addSubject);
            calculateBtn.addEventListener('click', calculateGWA);
            
            function addSubject() {
                subjectCount++;
                const subjectRow = document.createElement('div');
                subjectRow.className = 'subject-row';
                subjectRow.innerHTML = `
                    <div class="subject-name">Subject ${subjectCount}</div>
                    <input type="number" class="units" placeholder="Units" min="1" max="6" step="0.5" value="">
                    <input type="number" class="grade" placeholder="Grade" min="1" max="5" step="0.01" value="">
                    <button class="remove-btn">×</button>
                `;
                
                subjectsContainer.appendChild(subjectRow);
                
                // Add event listener to remove button
                const removeBtn = subjectRow.querySelector('.remove-btn');
                removeBtn.addEventListener('click', function() {
                    if (document.querySelectorAll('.subject-row').length > 1) {
                        subjectRow.remove();
                        updateSubjectNames();
                    }
                });
            }
            
            function updateSubjectNames() {
                const subjectRows = document.querySelectorAll('.subject-row');
                subjectRows.forEach((row, index) => {
                    const subjectName = row.querySelector('.subject-name');
                    subjectName.textContent = `Subject ${index + 1}`;
                });
                subjectCount = subjectRows.length;
            }
            
            function calculateGWA() {
                const subjectRows = document.querySelectorAll('.subject-row');
                let totalWeightedGrade = 0;
                let totalUnits = 0;
                let isValid = true;
                
                subjectRows.forEach((row, index) => {
                    const unitsInput = row.querySelector('.units');
                    const gradeInput = row.querySelector('.grade');
                    
                    const units = parseFloat(unitsInput.value);
                    const grade = parseFloat(gradeInput.value);
                    
                    if (isNaN(units) || isNaN(grade)) {
                        alert(`Please fill in all fields for Subject ${index + 1}`);
                        isValid = false;
                        return;
                    }
                    
                    totalWeightedGrade += grade * units;
                    totalUnits += units;
                });
                
                if (!isValid) return;
                
                if (totalUnits === 0) {
                    alert("Total units cannot be zero");
                    return;
                }
                
                const gwa = totalWeightedGrade / totalUnits;
                gwaValue.textContent = gwa.toFixed(2);
                resultDiv.style.display = 'block';
                
                // Add animation to result
                resultDiv.style.transform = 'scale(0.95)';
                setTimeout(() => {
                    resultDiv.style.transform = 'scale(1)';
                }, 50);
                
                // Scroll to result
                resultDiv.scrollIntoView({ behavior: 'smooth', block: 'center' });
            }
        });
    </script>
</body>
</html>
