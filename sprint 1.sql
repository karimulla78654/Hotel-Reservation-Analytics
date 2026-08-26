# 🏨 Sprint 1.4 — Analytical Thinking Answers

As required by the project documentation, **Sprint 1.4 should be completed before writing SQL queries**. For each situation, we identify the required tables, columns, relationships, and logical approach. 

---

### 1. Find guests who have made multiple bookings

**Tables required:** `guests`, `bookings`

**Columns required:**

* `guests.guest_id`
* `bookings.booking_id`
* `bookings.guest_id`

**Relationship:**
`guests.guest_id` → `bookings.guest_id`

**Logical approach:**
Connect guests with their bookings using `guest_id`. Count the bookings made by each guest and identify guests whose booking count is greater than one.

---

### 2. Identify stays that were checked in but later marked as no-show or cancelled

**Tables required:** `bookings`, `stays`

**Columns required:**

* `bookings.booking_id`
* booking status/details
* `stays.stay_id`
* `stays.booking_id`
* `stays.status`

**Relationship:**
`bookings.booking_id` → `stays.booking_id`

**Logical approach:**
Connect each booking to its corresponding stay and examine the booking and stay information. Compare the relevant booking details with stay statuses such as **No-show** and **Cancelled**. The project documentation identifies these as distinct stay outcomes. 

---

### 3. Compare Individual and Corporate guests based on booking activity

**Tables required:** `guests`, `bookings`

**Columns required:**

* `guests.guest_id`
* guest type
* `bookings.booking_id`
* `bookings.guest_id`
* booking-related information

**Relationship:**
`guests.guest_id` → `bookings.guest_id`

**Logical approach:**
Connect guests to their bookings, group the booking activity by guest type, and compare **Individual** and **Corporate** guests based on their booking activity. 

---

### 4. Compare booking channels based on nights stayed and spending

**Tables required:** `bookings`, `stays`

**Columns required:**

* `bookings.booking_id`
* booking channel
* booking amount
* nights booked
* `stays.booking_id`
* `stays.nights_stayed`

**Relationship:**
`bookings.booking_id` → `stays.booking_id`

**Logical approach:**
Connect bookings with stays using `booking_id`. Group the data by booking channel and compare the number of nights and amount spent for each channel. 

---

### 5. Identify staff members who handled stays and examine their ratings

**Tables required:** `staff`, `stays`

**Columns required:**

* `staff.staff_id`
* `staff.staff_name`
* `staff.rating`
* `staff.department`
* `stays.stay_id`
* `stays.staff_id`
* `stays.status`
* `stays.nights_stayed`

**Relationship:**
`staff.staff_id` → `stays.staff_id`

**Logical approach:**
Connect staff members with the stays they handled. Count the stays handled by each staff member and compare their stay activity and recorded ratings. 

---

### 6. Understand whether different room types are associated with different stay durations

**Tables required:** `rooms`, `stays`

**Columns required:**

* `rooms.room_id`
* `rooms.room_type`
* `stays.room_id`
* `stays.nights_stayed`
* `stays.stay_duration_hrs`

**Relationship:**
`rooms.room_id` → `stays.room_id`

**Logical approach:**
Connect rooms with stays using `room_id`. Group stays by room type and compare the number of nights stayed and stay duration across different room types. 

---

### 7. Compare booking performance across different hotels

**Tables required:** `hotels`, `bookings`

**Columns required:**

* `hotels.hotel_id`
* hotel information
* `bookings.hotel_id`
* `booking_id`
* booking amount
* booking status/details

**Relationship:**
`hotels.hotel_id` → `bookings.hotel_id`

**Logical approach:**
Connect hotels with their bookings using `hotel_id`. Compare the number of bookings and booking amounts across hotels to identify differences in booking performance. 

---

### 8. Investigate whether larger room capacities are associated with higher service requests

**Tables required:** `rooms`, `stays`

**Columns required:**

* `rooms.room_id`
* room capacity
* `stays.room_id`
* `stays.service_requests`

**Relationship:**
`rooms.room_id` → `stays.room_id`

**Logical approach:**
Connect rooms with stays using `room_id`. Compare room capacity with the number of service requests recorded during stays to determine whether larger-capacity rooms are associated with more service requests. 

---

### 9. Understand whether stay outcomes differ across booking channels

**Tables required:** `bookings`, `stays`

**Columns required:**

* `bookings.booking_id`
* booking channel
* `stays.booking_id`
* `stays.status`
* `stays.nights_stayed`

**Relationship:**
`bookings.booking_id` → `stays.booking_id`

**Logical approach:**
Connect bookings and stays using `booking_id`. Group the stays by booking channel and compare the different stay outcomes, such as **Checked-out, No-show, Cancelled, and In-progress**. 

---

### 10. Connect guests with their bookings and stays

**Tables required:** `guests`, `bookings`, `stays`

**Columns required:**

* `guests.guest_id`
* `bookings.guest_id`
* `bookings.booking_id`
* `stays.booking_id`
* `stays.status`
* `stays.nights_stayed`

**Relationships:**

```text
guests
   │
   │ guest_id
   ▼
bookings
   │
   │ booking_id
   ▼
stays
```

**Logical approach:**
First connect guests to their bookings using `guest_id`. Then connect those bookings to stays using `booking_id`. This allows the Operations team to trace a guest from their booking through to the resulting stay and its outcome. 
