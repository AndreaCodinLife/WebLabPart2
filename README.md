## Setup
```bash
npm install
```

## Running the server
```bash
# development with live reload
npm run dev

# production mode
npm start
```
Server listens on `http://localhost:3000` by default.

## Routes
| Method | Route        | Description |
| ------ | ------------ | ----------- |
| GET    | `/item`      | Return the currently selected item |
| GET    | `/item/next` | Advance to next item (wraps at end) |
| GET    | `/item/prev` | Move to previous item (wraps at start) |
| GET    | `/item/:id`  | Jump to a specific index, updates the current pointer |

Every successful response contains:
```json
{
  "index": 0,
  "item": {
    "title": "Aurora Photography",
    "desc": "…",
    "img": "…"
  },
  "total": 4
}
```

If an invalid index is provided, the API responds with status `400` and an error message.