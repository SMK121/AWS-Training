# Tic Tac Toe App Deployment on AWS EC2

---

## Step 1: Create EC2 Instance
<!-- Created a new EC2 instance in AWS -->

- OS: Ubuntu 22.04 LTS
- Instance type: t2.micro
- Security Group rules:
  - SSH (22) → My IP (secure access)
  - Custom TCP (3000) → 0.0.0.0/0 (public access)

---

## Step 2: Connect to EC2 via SSH
<!-- Connected from VS Code Git Bash terminal -->

```bash
ssh -i your-key.pem ubuntu@YOUR_PUBLIC_IP
```

---

## Step 3: Update Server Packages
<!-- Updated Linux system packages -->

```bash
sudo apt update && sudo apt upgrade -y
```

---

## Step 4: Install Node.js
<!-- Installed Node runtime and npm -->

```bash
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt install nodejs -y
```

Check installation:

```bash
node -v
npm -v
```

---

## Step 5: Upload Project to EC2
<!-- Transferred project from local machine using SCP -->

```bash
scp -i your-key.pem tic-tac-toe.zip ubuntu@YOUR_PUBLIC_IP:/home/ubuntu/
```

---

## Step 6: Extract Project Files
<!-- Unzipped project on server -->

```bash
sudo apt install unzip -y
unzip tic-tac-toe.zip
cd tic-tac-toe
```

---

## Step 7: Install Dependencies
<!-- Installed required npm packages -->

```bash
npm install
```

---

## Step 8: Run Application
<!-- Started Node.js server -->

```bash
node app.js
```

OR

```bash
npm start
```

---

## Step 9: Access Application
<!-- Opened in browser -->

```
http://YOUR_PUBLIC_IP:3000
```

---

## Optional: Keep App Running
<!-- Prevent app from stopping when SSH closes -->

```bash
sudo npm install -g pm2
pm2 start app.js
```

---

## Deployment Summary
<!-- Final result -->

- EC2 instance created successfully
- Node.js installed
- Application deployed and running
- Accessible via public IP on port 3000
```