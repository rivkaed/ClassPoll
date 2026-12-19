<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" dir="ltr">
<head>
    <meta charset="UTF-8">
    <title>Class Poll - Live Web Service</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background-image: url('bg.jpg');
            background-size: cover;
            background-position: center;
        }
        .card {
            background: rgba(255, 255, 255, 0.94);
            max-width: 560px;
            width: 90%;
            padding: 36px;
            border-radius: 18px;
            box-shadow: 0 12px 35px rgba(0, 0, 0, 0.25);
            text-align: center;
        }
        .badge {
            display: inline-block;
            background-color: #fef08a;
            color: #854d0e;
            font-weight: bold;
            font-size: 13px;
            padding: 5px 14px;
            border-radius: 20px;
            margin-bottom: 14px;
        }
        h2 {
            color: #0f172a;
            margin-top: 0;
            margin-bottom: 26px;
            font-size: 24px;
        }
        .buttons {
            display: flex;
            flex-direction: column;
            gap: 12px;
        }
        button {
            width: 100%;
            padding: 15px 20px;
            font-size: 16px;
            font-weight: 600;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            color: white;
            transition: transform 0.15s, opacity 0.2s;
        }
        button:hover {
            transform: translateY(-2px);
            opacity: 0.92;
        }
        .btn-a { background-color: #0284c7; }
        .btn-b { background-color: #059669; }
        .results {
            margin-top: 28px;
            text-align: left;
            background: #f8fafc;
            padding: 18px;
            border-radius: 12px;
            border: 1px solid #e2e8f0;
        }
        .result-row { margin-bottom: 14px; }
        .result-row:last-child { margin-bottom: 0; }
        .label-row {
            display: flex;
            justify-content: space-between;
            font-size: 14px;
            font-weight: 600;
            color: #334155;
            margin-bottom: 6px;
        }
        .bar-bg {
            background-color: #e2e8f0;
            height: 12px;
            border-radius: 6px;
            overflow: hidden;
        }
        .bar-fill {
            height: 100%;
            width: 0%;
            transition: width 0.4s ease;
        }
        .fill-a { background-color: #0284c7; }
        .fill-b { background-color: #059669; }
        .debug-box {
            margin-top: 20px;
            padding: 10px;
            background-color: #fefce8;
            border: 1px dashed #eab308;
            border-radius: 8px;
            font-family: monospace;
            font-size: 13px;
            color: #713f12;
        }
    </style>
</head>
<body>

    <div class="card">
        <span class="badge">Live REST Web Service Demo</span>
        <h2 id="question">Loading question from server...</h2>

        <div class="buttons">
            <button id="btnA" class="btn-a" onclick="vote('A')">Loading...</button>
            <button id="btnB" class="btn-b" onclick="vote('B')">Loading...</button>
        </div>

        <div class="results">
            <div class="result-row">
                <div class="label-row">
                    <span>Option A</span>
                    <span id="statsA">0% (0 votes)</span>
                </div>
                <div class="bar-bg"><div id="barA" class="bar-fill fill-a"></div></div>
            </div>

            <div class="result-row">
                <div class="label-row">
                    <span>Option B</span>
                    <span id="statsB">0% (0 votes)</span>
                </div>
                <div class="bar-bg"><div id="barB" class="bar-fill fill-b"></div></div>
            </div>
        </div>

        <div id="debug-url" class="debug-box">Waiting for action...</div>
    </div>

    <script>
        function loadPoll() {
    fetch('webresources/poll')
        .then(response => response.text())
        .then(xmlText => {
            const xml = new DOMParser().parseFromString(xmlText, "text/xml");

          
            document.getElementById('question').innerText = xml.getElementsByTagName('question')[0].textContent;
            document.getElementById('btnA').innerText = xml.getElementsByTagName('answer1')[0].textContent;
            document.getElementById('btnB').innerText = xml.getElementsByTagName('answer2')[0].textContent;

           
            const votesA = Number(xml.getElementsByTagName('votesA')[0].textContent);
            const votesB = Number(xml.getElementsByTagName('votesB')[0].textContent);
            const total = votesA + votesB;

            // 3. חישוב אחוזים (כולל הגנה מחלוקה באפס כשאין עדיין קולות)
            const percentA = total === 0 ? 0 : Math.round((votesA / total) * 100);
            const percentB = total === 0 ? 0 : Math.round((votesB / total) * 100);

            
            document.getElementById('statsA').innerText = percentA + '% (' + votesA + ' votes)';
            document.getElementById('statsB').innerText = percentB + '% (' + votesB + ' votes)';
            document.getElementById('barA').style.width = percentA + '%';
            document.getElementById('barB').style.width = percentB + '%';
        });
}

function vote(choice) {
    const url = 'webresources/poll/vote/' + choice;
    
    
    document.getElementById('debug-url').innerText = 'HTTP Request Sent: GET ' + url;

 
    fetch(url)
        .then(() => loadPoll());
}


loadPoll();
    </script>

</body>
</html>