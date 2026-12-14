# Simple Injection

A read-only plugin that lets Claude look at your company's Simple Injection pumps and tank level monitors. It can list devices with their latest readings, show the current state of a device, pull tank-level and battery history, and review active alarms and alarm history.

The plugin **cannot** operate equipment. It does not start or stop pumps, change setpoints, or handle purchases.

## What it connects to and sends

- **One remote MCP server** on the Simple Injection dashboard, run by Simple Injection. Nothing from the plugin runs on your computer.
- **Authentication:** OAuth 2.0 with PKCE and the `devices:read` scope. You sign in on the Simple Injection dashboard in your browser. The plugin stores no sign-in details and never asks for them in chat.
- **Data sent:** the tool arguments Claude chooses: a device IMEI, a start date, and a result limit.
- **Data returned:** device identifiers and names, head status, setpoints, tank levels, battery voltage, reading history, alarm messages with timestamps, and, through `get_profile`, the connected account's name, email, and company label. Results are limited to the company you signed in with.

## Tools

| Tool | Purpose |
|---|---|
| `list_devices` | Pumps and tank level monitors with their latest readings |
| `get_device` | Current state of one device |
| `get_device_history` | Tank-level and battery readings since a date (up to 365 days back) |
| `get_device_alarms` | Active alarms and alarm history |
| `get_profile` | The connected account and company |

## Example prompts

- "List my company's pumps and tank level monitors, with their latest readings."
- "Show the current head status, setpoints, and battery voltage of the pump with the smallest IMEI."
- "Show tank level and battery history for that pump over the last 30 days."
- "Show active alarms and the five most recent alarm-history entries for that pump."
- "Which Simple Injection account is connected?"

The privacy policy, terms of service, and support links are on the plugin's directory listing.

Licensed under Apache-2.0.
