# Last Exit Motel · A SQL mystery in five tables

It’s June 1987. A Nevada motel’s night manager reports **$24.00** in café sales for Room 1. The bookkeeper runs a second query and gets **$8.25**. Both can show you the SQL.

**Which total would you sign off on, and how would you prove it?**

[Play the three-clue mystery in your browser](https://caseandcolumn.ca/room-1/?utm_source=github) · [Run it in class](https://caseandcolumn.ca/teach-room-1/?utm_source=github)

No account needed. The five tables contain **733 synthetic rows**. All people and transactions are fictional. The two reports show US dollars. Store and sum amounts in integer cents, then divide by 100.0 for display.

## Start locally

Open `motel.sqlite` with any SQLite client. If you have the SQLite command line installed, run these commands in the folder containing this README.

```sh
sqlite3 -header -column motel.sqlite < investigate.sql
```

You can also run the same queries with Python 3 and its built-in SQLite module.

```sh
python3 investigate.py
```

The bundled database is ready to use. The CSV files and JSON export are alternative representations of the same records.

## Report A · Night shift

```sql
SELECT SUM(t.total_cents) / 100.0 AS reported_usd
FROM cafe_tickets AS t
JOIN desk_messages AS m ON m.room_no = t.room_no
WHERE t.room_no = 1;
```

## Report B · Bookkeeping

```sql
SELECT SUM(DISTINCT total_cents) / 100.0 AS revised_usd
FROM cafe_tickets
WHERE room_no = 1;
```

1. Track ticket 937 through the join. How many rows represent that one sale?
2. Which two tickets have the same price? Would you count both?
3. Produce a defensible total and state what one row means in the table you summed.

## Extension · A month of receipts

The same join produces **538 rows** for June from **183 café tickets**. Build a report with one row per room, its café revenue and its message count. Reconcile the grand total to the receipts. Can you do it without dropping rooms that have no sales?

<details>
<summary>Reveal the June checks after you try it</summary>

The ticket table totals **$901.95**. The join reports **$2,665.35**. A valid summary keeps all 24 rooms, 183 tickets and 68 messages. Compare your solution with [the worked queries](solutions.sql).

</details>

## Files

| File | What you get |
| --- | --- |
| [investigate.sql](investigate.sql) | The conflicting reports and two diagnostic queries |
| [FIELD-GUIDE.md](FIELD-GUIDE.md) | Columns, keys, dates and usage notes |
| [csv/](csv/) · [motel.json](motel.json) · [motel.sqlite](motel.sqlite) | Rooms (24), guests (209), bookings (249), café tickets (183), desk messages (68) |
| [schema.sql](schema.sql) · [practice.sql](practice.sql) | Table definitions and extra practice |
| [Printable lab](Room-1-Free-SQL-Lab.pdf) | Give learners page 1. Page 2 contains the answer. |
| [solutions.sql](solutions.sql) | Room 1 and the full June reconciliation, with comments |

## Use in class

Allow about ten minutes for Room 1. Ask for a vote before showing either query and again after the investigation. Keep the PDF answer page and worked queries out of sight until discussion. To use only the student activity, share [this link](https://caseandcolumn.ca/room-1/?utm_source=class).

Made by [Case & Column](https://caseandcolumn.ca/). This repository contains the free June sample only. See [usage terms](USAGE.md). Questions or corrections are welcome at [caseandcolumn@gmail.com](mailto:caseandcolumn@gmail.com).
