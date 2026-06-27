# VL Tax - Modern Tax Filing Portal

A Flutter-based tax management system built with GetX for seamless state management and a clean, professional UI for tax professionals and clients.

## 🚀 Recent Improvements
We have transitioned the **Ticket Detail** module from a static mockup to a fully dynamic, data-driven system:
- **Dynamic Routing**: The system now supports viewing details for any ticket via navigation arguments.
- **Real-time Communication**: Integrated a reactive chat system between CAs and Clients.
- **OCR Integration Mock**: Document repository now displays dynamic "Detected Gross Salary" and "TDS" values when OCR processing is complete.
- **Interactive Timeline**: Activity logs and internal notes are now live and persistent within the app session.

---

## 👥 User Roles & Flows

### 1. Admin (The Supervisor)
**Dashboard**: `AdminDashboardView`
- **Functions**:
    - **Global Overview**: Track total revenue, active tickets, and filed returns.
    - **CA Management**: View all CAs and their current workload (Active Clients).
    - **Assignment**: Assign unassigned tickets to specific CAs.
- **Flow**: Admin logs in -> Views pending tickets -> Selects a CA -> Assigns ticket.

### 2. CA (The Tax Professional)
**Dashboard**: `CaDashboardView`
- **Functions**:
    - **Ticket Management**: Manage a list of assigned clients and their filing status.
    - **Document Review**: Approve or reject documents uploaded by the client.
    - **OCR Verification**: Verify data extracted via OCR (Gross Salary, TDS).
    - **Communication**: Chat with the client for clarifications and save internal audit notes.
- **Flow**: CA logs in -> Opens an assigned ticket -> Reviews documents -> Prepares draft -> Files ITR.

### 3. Client (The End User)
**Dashboard**: `ClientDashboardView`
- **Functions**:
    - **Progress Tracking**: See exactly what percentage of the filing is complete.
    - **Document Upload**: Upload Form 16, Bank Statements, and Investment Proofs.
    - **Collaboration**: Message their assigned CA directly from the portal.
- **Flow**: Client logs in -> Uploads requested docs -> Monitors timeline -> Approves final draft.

---

## 🛠 Tech Stack
- **Framework**: Flutter (Web/Desktop focused)
- **State Management**: GetX (Controllers, Workers, and Reactive Rx types)
- **Theming**: Google Fonts (Inter) & Custom VL Tax Color Palette
- **Data**: Centralized `AppDataService` providing a single source of truth for the entire app.

## 📂 Project Structure
- `lib/app/data`: Contains models and the central data service.
- `lib/app/modules`: Feature-based folders (Controller, View, Binding).
- `lib/app/widgets`: Reusable components like `AppSidebar` and `AppTopBar`.
- `lib/app/routes`: Centralized routing and page definitions.
