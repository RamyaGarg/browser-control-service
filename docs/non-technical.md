# What This Website Does (Simple Explanation)

## Easy Summary
This is a web tool that can open a web browser (Chrome or Firefox) and go to any website you tell it to. It then tells you what website the browser is showing, lets you close the browser, and cleans up everything so the next person can use it fresh.

## How It Works (Step by Step)
1. **You tell it a website** – for example `https://example.com`
2. **It starts a browser** in the background (no Selenium, just Chrome’s own developer tools)
3. **It waits for the page to load** and asks the browser for the current URL
4. **You can see the URL** in the UI or via a simple API call
5. **When you’re done**, you click “Stop Browser” – it closes the browser cleanly
6. **It cleans up** all temporary files so the next request starts fresh

## Who Might Use It
- Developers testing web pages without installing anything on their machine
- People who need to quickly fetch a page’s current URL from a script
- Anyone who wants a simple “open browser → get URL → close” tool they can run in the cloud

## Live Demo
You can try it right now at: **https://browser-control-service.onrender.com**

- Open that link in your browser
- Enter a website URL (like `https://example.com`) and click “Launch Browser”
- The UI will show the browser opening and the page loading
- Click “Get Active Tab URL” to see the current website
- When done, click “Stop Browser” and “Cleanup”

The tool stays in sync across multiple browser tabs – open the same site in two tabs and both will show the same URL automatically.