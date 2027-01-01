1. About This Repository
This repository contains raw terminal session logs, practice files, and code snippets from following a comprehensive beginner MongoDB tutorial. As a newcomer to NoSQL databases, this README also serves as a log of syntax adjustments, troubleshooting notes (like handling nested brackets `{[]}`), and exploring tools like **MongoDB Compass** alongside the MongoDB Shell (`mongosh`).

2. Tutorial Outline & Progress
Here are the core topics and lessons covered during this learning path:

Milestone / Lesson | Focus Area | Key Commands / Concepts 
01. Setup & Tools** | Installation & Environment | `mongosh`, Environment Paths, VS Code extension, MongoDB Compass GUI |
02. Databases** | Database Management | `show dbs`, `use <db>` |
03. Insert** | Adding Data | `insertOne()`, `insertMany()` |
04. Data Types** | Exploring Schemas | ObjectIds, Arrays, Nested Objects (`address: { ... }`), Dates |
05. Querying** | Finding & Organizing | `find()`, sorting, limiting results |
06. Update** | Modifying Documents | Updating fields and document structures |
07. Delete** | Removing Data | `deleteOne()`, `deleteMany()` (filtering with `$exists`) |
08. Operators** | Comparison & Logical | Filtering with query operators ($gt, $lt, etc.) |
09. Performance** | Indexes & Collections | `db.createCollection()`, capped collections, optimizing queries |

3. Beginner Hurdles & Troubleshooting Notes

Learning MongoDB for the first time came with a few learning curves and gaps to figure out independently:

1. Syntax Adaptation (`{[]}`):** 
   - Moving from SQL or basic programming to NoSQL required getting used to heavily nested JSON-like document structures and operator syntax (e.g., wrapping conditions inside objects and brackets like `{registerDate: {$exists: false}}`).
2. Integrating MongoDB Compass:** 
   - Adapting mid-tutorial to use **MongoDB Compass** as a visual GUI alongside the terminal `mongosh` shell to inspect data visually.
3. Handling Tutorial Gaps:** 
   - Figuring out modern MongoDB version differences independently—such as handling deprecated arguments like `autoIndexId` when creating collections in newer MongoDB versions (e.g., MongoDB 8.2+).
4. Data Persistence & Restoration:** 
   - Learning that empty query results usually mean empty collections rather than lost data, and using bulk insertion (`insertMany`) to restore test data quickly after practice deletions.

4. How to View:   
Each `.md` or log file in this repository corresponds to a specific session or tutorial section containing exact REPL transcripts from `mongosh`.