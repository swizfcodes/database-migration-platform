# 🔄 Professional Database Migration Platform

A full-stack web application for bidirectional database migration between Microsoft SQL Server and MySQL, with SQL query conversion and CSV/Excel import capabilities.

## ✨ Features

### 🗄️ Database Migration
- **Bidirectional Migration**: MSSQL ↔ MySQL with automatic schema conversion
- **Real-time Progress**: WebSocket-powered live migration tracking
- **Batch Processing**: Efficient data transfer with configurable batch sizes
- **Schema Preservation**: Automatic data type mapping and table structure replication
- **Connection Testing**: Verify database connections before migration
- **Multi-table Support**: Select and migrate multiple tables simultaneously

### 🔧 SQL Query Converter
- **Syntax Conversion**: Convert queries between MSSQL and MySQL syntax
- **Smart Mapping**: Automatic function and operator translation
- **Real-time Preview**: Instant conversion results
- **Download/Copy**: Easy export of converted queries

### 📁 File Import
- **CSV Support**: Import CSV files with automatic parsing
- **Excel Support**: Import .xlsx and .xls files
- **Drag & Drop**: User-friendly file upload interface
- **Data Preview**: Preview data before importing
- **Auto Schema**: Automatic table creation based on file structure

## 🚀 Quick Start

### Prerequisites
- Node.js (v14 or higher)
- Microsoft SQL Server (2016 or higher)
- MySQL (5.7 or higher)
- npm or yarn

### Installation

1. **Clone or extract the project**
```bash
cd database-migration-platform
```

2. **Install backend dependencies**
```bash
cd backend
npm install
```

3. **Configure environment (optional)**
Create a `.env` file in the backend directory:
```env
PORT=3000
NODE_ENV=development
```

4. **Start the backend server**
```bash
npm start
```

Or for development with auto-reload:
```bash
npm run dev
```

5. **Open the frontend**
Open your browser and navigate to:
```
http://localhost:3000
```

## 📖 Usage Guide

### Step 1: Configure Database Connections

#### MSSQL Configuration
1. Enter your SQL Server host/IP address
2. Specify port (default: 1433)
3. Enter username (e.g., `sa`)
4. Enter password
5. Enter database name
6. (Optional) Enter instance name if using named instances
7. Click "🔍 Test Connection"

#### MySQL Configuration
1. Enter your MySQL host/IP address
2. Specify port (default: 3306)
3. Enter username (e.g., `root`)
4. Enter password
5. Enter database name
6. Click "🔍 Test Connection"

### Step 2: Select Migration Direction
- Choose **MSSQL → MySQL** or **MySQL → MSSQL**
- The direction determines source and target databases

### Step 3: Load and Select Tables
1. Click "📋 Load Tables" to fetch available tables
2. Select individual tables or use "☑️ Select All"
3. Review the table list before migration

### Step 4: Start Migration
1. Click "🚀 Start Migration"
2. Watch real-time progress for each table
3. View statistics: completed tables, errors, total rows migrated

### SQL Query Conversion
1. Navigate to the "🔧 SQL Converter" tab
2. Select conversion direction (MSSQL → MySQL or MySQL → MSSQL)
3. Paste your SQL query in the input panel
4. Click "⚡ Convert"
5. Copy or download the converted query

### CSV/Excel Import
1. Navigate to the "📁 CSV/Excel Import" tab
2. Select target database (MSSQL or MySQL)
3. Enter target table name
4. Drag & drop or browse for your file
5. Preview the data
6. Click "📥 Import Data to Database"

## 🛠️ Technical Details

### Backend Stack
- **Express.js**: Web server framework
- **Socket.IO**: Real-time bidirectional communication
- **mssql**: Microsoft SQL Server client
- **mysql2**: MySQL client with promise support
- **Multer**: File upload handling
- **PapaParse**: CSV parsing
- **SheetJS (xlsx)**: Excel file processing

### Frontend Technologies
- Pure JavaScript (no frameworks)
- Socket.IO Client: Real-time updates
- PapaParse: CSV parsing
- SheetJS: Excel parsing
- Modern CSS Grid and Flexbox

### Data Type Mapping

#### MSSQL to MySQL
| MSSQL Type | MySQL Type |
|------------|------------|
| INT, BIGINT, SMALLINT, TINYINT | INT, BIGINT, SMALLINT, TINYINT |
| BIT | TINYINT(1) |
| DECIMAL, NUMERIC, MONEY | DECIMAL |
| FLOAT, REAL | DOUBLE, FLOAT |
| DATETIME2, DATETIME, SMALLDATETIME | DATETIME |
| VARCHAR(MAX), NVARCHAR(MAX) | TEXT |
| NVARCHAR, NCHAR | VARCHAR, CHAR |
| IMAGE | BLOB |
| UNIQUEIDENTIFIER | VARCHAR(36) |

#### MySQL to MSSQL
| MySQL Type | MSSQL Type |
|------------|------------|
| INT, BIGINT, SMALLINT, TINYINT | INT, BIGINT, SMALLINT, TINYINT |
| TINYINT(1) | BIT |
| DECIMAL | DECIMAL |
| DOUBLE | FLOAT |
| DATETIME, TIMESTAMP | DATETIME2 |
| TEXT | NVARCHAR(MAX) |
| VARCHAR | NVARCHAR |
| BLOB | VARBINARY(MAX) |

### API Endpoints

#### POST `/api/test-connection`
Test database connection
```json
{
  "type": "mssql" | "mysql",
  "config": {
    "host": "localhost",
    "port": "1433",
    "user": "sa",
    "password": "password",
    "database": "dbname",
    "instance": "SQL2022" // MSSQL only
  }
}
```

#### POST `/api/get-tables`
Retrieve list of tables from database
```json
{
  "type": "mssql" | "mysql",
  "config": { /* same as above */ }
}
```

#### POST `/api/get-schema`
Get schema for a specific table
```json
{
  "type": "mssql" | "mysql",
  "config": { /* connection config */ },
  "tableName": "table_name"
}
```

#### POST `/api/migrate-table`
Migrate a single table
```json
{
  "direction": "mssqlToMysql" | "mysqlToMssql",
  "sourceConfig": { /* source db config */ },
  "targetConfig": { /* target db config */ },
  "tableName": "table_name",
  "socketId": "socket_id_for_progress_updates"
}
```

#### POST `/api/import-file`
Import CSV/Excel file
- Multipart form data with file upload
- Fields: `targetDb`, `targetTable`, `dbConfig`, `file`

## ⚙️ Configuration Options

### Batch Size
Default: 100 rows per batch
Modify in `server.js`:
```javascript
const batchSize = 100; // Adjust based on your needs
```

### File Upload Limit
Default: 50MB
Modify in `server.js`:
```javascript
const upload = multer({ 
  storage: storage,
  limits: { fileSize: 50 * 1024 * 1024 } // 50MB
});
```

### Socket.IO CORS
Configure allowed origins in `server.js`:
```javascript
const io = socketIO(server, {
  cors: {
    origin: "*", // Change to specific domain in production
    methods: ["GET", "POST"]
  }
});
```

## 🐛 Troubleshooting

### Connection Issues

**MSSQL Connection Failed**
- Verify SQL Server is running and accepting TCP/IP connections
- Check Windows Firewall settings
- Ensure SQL Server authentication mode allows SQL Server Authentication
- For named instances, verify instance name is correct
- Try using `localhost\INSTANCENAME` or `SERVER\INSTANCENAME` format

**MySQL Connection Failed**
- Verify MySQL server is running
- Check that user has proper permissions
- Ensure remote connections are allowed (if connecting remotely)
- Verify firewall rules allow connections on port 3306

### Migration Issues

**Tables Not Loading**
- Verify database connection is successful
- Check user has SELECT permissions on INFORMATION_SCHEMA
- Ensure database name is correct

**Data Type Conversion Errors**
- Some SQL Server-specific types may not convert perfectly
- Review and adjust data type mappings in `server.js` if needed
- Complex constraints may need manual adjustment

**Duplicate Key Errors**
- Primary keys and unique constraints are preserved
- On re-migration, duplicate records are skipped
- Use UPDATE logic by implementing identifier column detection

### File Import Issues

**CSV Parsing Errors**
- Ensure CSV is properly formatted (consistent delimiters, quoted fields)
- Check for special characters or encoding issues
- Try UTF-8 encoding for files with special characters

**Excel File Not Supported**
- Ensure file extension is .xlsx or .xls
- Old Excel 97-2003 files (.xls) may have limited support
- Convert to .xlsx or .csv if issues persist

## 📝 Best Practices

1. **Always test connections** before starting migration
2. **Start with small tables** to verify configuration
3. **Backup databases** before major migrations
4. **Monitor progress** in real-time for large migrations
5. **Review data type mappings** for your specific use case
6. **Test queries** in SQL Converter before running in production
7. **Verify imported data** after CSV/Excel imports

## 🔐 Security Considerations

⚠️ **Important Security Notes:**

1. **Never expose directly to the internet** without proper authentication
2. **Use environment variables** for sensitive configuration
3. **Implement user authentication** for production use
4. **Restrict database user permissions** to minimum required
5. **Use SSL/TLS** for database connections in production
6. **Validate and sanitize** all user inputs
7. **Implement rate limiting** to prevent abuse

## 📄 License

This project is provided as-is for educational and commercial use.

## 🤝 Contributing

Contributions are welcome! Areas for improvement:
- Enhanced error handling
- Additional database support (PostgreSQL, Oracle, etc.)
- User authentication system
- Migration scheduling
- Incremental migration support
- Data validation and quality checks
- Performance optimizations

## 📞 Support

For issues, questions, or feature requests, please create an issue in the project repository.

---

**Built with ❤️ for seamless database migrations**