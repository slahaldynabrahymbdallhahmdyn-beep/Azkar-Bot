#!/bin/bash

# Color matrix
RED='\e[1;31m'
GREEN='\e[1;32m'
YELLOW='\e[1;33m'
BLUE='\e[1;34m'
CYAN='\e[1;36m'
NC='\e[0m' # No Color

# Professional Banner Function (Fixed to AZKAR)
show_banner() {
    clear
    echo -e "${BLUE}==================================================${NC}"
    echo -e "${CYAN}  █████╗ ███████╗██╗  ██╗ █████╗ ██████╗       ${NC}"
    echo -e "${CYAN} ██╔══██╗╚══███╔╝██║ ██╔╝██╔══██╗██╔══██╗      ${NC}"
    echo -e "${CYAN} ███████║  ███╔╝ █████╔╝ ███████║██████╔╝      ${NC}"
    echo -e "${CYAN} ██╔══██║ ███╔╝  ██╔═██╗ ██╔══██║██╔══██╗      ${NC}"
    echo -e "${CYAN} ██║  ██║███████╗██║  ██╗██║  ██║██║  ██║      ${NC}"
    echo -e "${CYAN} ╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝      ${NC}"
    echo -e "${BLUE}==================================================${NC}"
    echo -e "${GREEN}          🚀 AZKAR TELEGRAM BOT MANAGER          ${NC}"
    echo -e "${BLUE}==================================================${NC}"
}

# 1. Check and install dependencies silently
show_banner
if [ -f "mk.txt" ]; then
    echo -e "${YELLOW}⏳ [1/2] Checking and updating libraries...${NC}"
    pip install -r mk.txt > /dev/null 2>&1
    echo -e "${GREEN}✅ Environment and requirements checked successfully.${NC}"
else
    echo -e "${RED}❌ Error: Requirements file 'mk.txt' not found!${NC}"
    exit 1
fi

echo -e "${BLUE}--------------------------------------------------${NC}"

# 2. Display options to the user
echo -e "${CYAN}📬 Select Bot Execution Mode:${NC}"
echo -e " ${GREEN}[1]${NC} Direct Mode (Show errors and live logs)"
echo -e " ${GREEN}[2]${NC} Background Mode / VPS (Runs 24/7 non-stop)"
echo -e " ${RED}[3]${NC} Stop Background Bot Process"
echo -e "${BLUE}--------------------------------------------------${NC}"
read -p "📥 Enter choice (1-3): " choice

case $choice in
    1)
        show_banner
        echo -e "${GREEN}🚀 Launching compiled core engine in Direct Mode...${NC}"
        echo -e "${BLUE}==================================================${NC}\n"
        if [ -f "core.pyc" ]; then
            python core.pyc
        else
            echo -e "${RED}❌ Error: Core engine file 'core.pyc' not found!${NC}"
            exit 1
        fi
        ;;
        
    2)
        show_banner
        echo -e "${GREEN}🚀 Launching bot in Background (VPS Mode)...${NC}"
        if [ -f "core.pyc" ]; then
            # Ensure screen tool is installed
            if ! command -v screen &> /dev/null; then
                echo -e "${YELLOW}⏳ 'screen' utility missing, installing now...${NC}"
                apt update && apt install screen -y > /dev/null 2>&1
            fi
            
            # Start the bot inside a screen session named azkar_bot
            screen -dmS azkar_bot python core.pyc
            
            echo -e "${BLUE}==================================================${NC}"
            echo -e "${GREEN}✅ Bot successfully deployed to background session!${NC}"
            echo -e "${CYAN}💡 The bot will remain online even if you close this terminal.${NC}"
            echo -e "${YELLOW}🔎 To monitor live logs, type: ${NC}screen -r azkar_bot"
            echo -e "${BLUE}==================================================${NC}"
        else
            echo -e "${RED}❌ Error: Core engine file 'core.pyc' not found!${NC}"
            exit 1
        fi
        ;;
        
    3)
        echo -e "${YELLOW}⏳ Stopping background bot processes...${NC}"
        # Kill the screen session and python instance
        screen -X -S azkar_bot quit > /dev/null 2>&1
        pkill -f core.pyc > /dev/null 2>&1
        echo -e "${GREEN}❌ Background bot has been completely stopped.${NC}"
        ;;
        
    *)
        echo -e "${RED}❌ Invalid selection! Operation cancelled.${NC}"
        exit 1
        ;;
esac
