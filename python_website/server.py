"""
Stackly Info Tech — Python Web Server
Serves the company website on http://localhost:8000
"""

import http.server
import socketserver
import os
import webbrowser
import sys

PORT = 8000
DIRECTORY = os.path.dirname(os.path.abspath(__file__))


class Handler(http.server.SimpleHTTPRequestHandler):
    """Custom handler to serve files from the project directory."""

    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=DIRECTORY, **kwargs)

    def log_message(self, format, *args):
        print(f"  → {args[0]}")

    def end_headers(self):
        # Add CORS and cache headers
        self.send_header('Access-Control-Allow-Origin', '*')
        self.send_header('Cache-Control', 'no-cache, no-store, must-revalidate')
        super().end_headers()


def main():
    try:
        with socketserver.TCPServer(("", PORT), Handler) as httpd:
            url = f"http://localhost:{PORT}"
            print()
            print("  ╔══════════════════════════════════════════╗")
            print("  ║                                          ║")
            print("  ║   🚀  Stackly INFO TECH  — Web Server   ║")
            print("  ║                                          ║")
            print(f"  ║   Running at: {url:<25} ║")
            print("  ║                                          ║")
            print("  ║   Press Ctrl+C to stop the server        ║")
            print("  ║                                          ║")
            print("  ╚══════════════════════════════════════════╝")
            print()

            # Open browser automatically
            webbrowser.open(url)

            httpd.serve_forever()

    except KeyboardInterrupt:
        print("\n  Server stopped. Goodbye! 👋")
        sys.exit(0)
    except OSError as e:
        if "Address already in use" in str(e) or "10048" in str(e):
            print(f"\n  ⚠️  Port {PORT} is already in use.")
            print(f"  Try stopping the other process or change PORT in this file.")
        else:
            raise


if __name__ == "__main__":
    main()
