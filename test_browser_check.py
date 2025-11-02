import subprocess
import sys

def check_browser_availability():
    """Check if browsers are available in the system"""
    browsers = {
        'chrome': ['google-chrome', 'chrome', 'chromium-browser', 'chromium'],
        'firefox': ['firefox', 'firefox-esr']
    }
    
    available_browsers = {}
    
    for browser, possible_names in browsers.items():
        for name in possible_names:
            try:
                result = subprocess.run(['which', name], capture_output=True, text=True)
                if result.returncode == 0:
                    available_browsers[browser] = name
                    break
            except:
                continue
    
    return available_browsers

if __name__ == "__main__":
    available = check_browser_availability()
    print(f"Available browsers: {available}")