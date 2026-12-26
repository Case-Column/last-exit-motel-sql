# Last Exit Motel · June 1987

Import each UTF-8 file into a separate table named after the file. Use the first row as the column headers. The five tables contain **733 synthetic rows** in total.

| Table | Rows | What one row represents |
| --- | ---: | --- |
| [rooms](rooms.csv) | 24 | One motel room |
| [guests](guests.csv) | 209 | One fictional guest |
| [bookings](bookings.csv) | 249 | One reservation overlapping June |
| [cafe_tickets](cafe_tickets.csv) | 183 | One café ticket, with quantity included in the total |
| [desk_messages](desk_messages.csv) | 68 | One phone message |

Amounts are in US cents. Add them before dividing by 100.0 to show dollars.

[Field guide](../FIELD-GUIDE.md) · [Table definitions](../schema.sql) · [Play the free SQL mystery](https://caseandcolumn.ca/room-1/?utm_source=github)
