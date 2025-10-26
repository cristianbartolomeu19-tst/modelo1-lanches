# Lanche da Júlia - Snack Bar Website

## Overview

Lanche da Júlia is a modern, mobile-first website for a local Brazilian snack bar. The application provides a digital menu for customers to browse food items and place orders directly through WhatsApp integration, eliminating the need for a traditional e-commerce checkout system. The website is designed to be a simpler, more personal version of iFood, optimized for a small local business with Portuguese (Brazil) as the primary language.

## User Preferences

Preferred communication style: Simple, everyday language.

## System Architecture

### Frontend Architecture

**Framework & Build System**
- React 18 with TypeScript for type-safe component development
- Vite as the build tool and development server for fast HMR and optimized production builds
- Wouter for lightweight client-side routing (single-page application)
- Single main route (Home page) with smooth scroll navigation to sections

**UI Component Library**
- Radix UI primitives for accessible, unstyled components (@radix-ui/*)
- shadcn/ui design system ("new-york" style) for pre-built, customizable components
- Tailwind CSS for utility-first styling with custom design tokens
- Class Variance Authority (CVA) for managing component variants

**State Management & Data Fetching**
- TanStack Query (React Query) for server state management and caching
- Local React state (useState) for UI interactions and shopping cart
- No global state management library - kept simple with component-level state

**Design System**
- Custom color palette: Red (primary), Yellow (accent), white backgrounds
- Portuguese language throughout the interface
- Mobile-first responsive design with Tailwind breakpoints
- Design guidelines documented in `design_guidelines.md` inspired by iFood aesthetic

**Key Features**
- Product catalog organized by categories (Lanches, Pastéis, Bebidas, etc.)
- Product modal for customization (extras, beverages)
- Shopping cart with order summary
- WhatsApp integration for order placement (floating button + order text generation)
- Smooth scroll navigation between sections
- Responsive hamburger menu for mobile

### Backend Architecture

**Server Framework**
- Express.js REST API server
- TypeScript with ES modules
- Minimal API surface - focused on product data delivery

**API Endpoints**
- `GET /api/products` - Fetch all products
- `GET /api/products/category/:category` - Fetch products by category

**Data Layer**
- In-memory storage implementation (server/storage.ts) with hardcoded product catalog
- Drizzle ORM configured for PostgreSQL (via Neon serverless) but not currently used
- Schema defined in shared/schema.ts using Zod for runtime validation
- Products include: id, name, description, price, category, image path

**Server Architecture Rationale**
The application uses in-memory storage instead of a database for product data because:
1. The menu is relatively static and managed by developers
2. Simplified deployment without database dependencies
3. Fast read performance for catalog browsing
4. Easy to version control product data alongside code

The Drizzle configuration exists to support future database needs if order history, user accounts, or dynamic inventory management are added.

### Data Models

**Product Schema**
- Categories: "Lanches", "Pastéis", "Bebidas", "Energéticos", "Bebidas Alcoólicas"
- Fields: id, name, description, price, category, image, emoji (optional)
- Validated with Zod schema at runtime

**Order Structure**
- OrderItem: product + extras array + optional beverage
- Order: array of OrderItems + total price
- No persistence - orders are formatted as text and sent via WhatsApp

**Extras**
- Predefined list of add-ons (bacon, cheese, egg, etc.) with individual pricing
- Not persisted - purely for order customization

### Asset Management

**Image Handling**
- Static images stored in `attached_assets/generated_images/`
- Vite alias `@assets` for importing images
- Product images referenced by path strings in storage
- Hero banner image for homepage

**Font Loading**
- Google Fonts preconnect for performance
- Multiple font families: Architects Daughter, DM Sans, Fira Code, Geist Mono
- Loaded in HTML head for immediate availability

### Development & Build

**Development Mode**
- Vite dev server with HMR
- Express server running concurrently
- Vite middleware mode for API proxying
- TypeScript compilation on-the-fly with tsx

**Production Build**
- Vite builds client to `dist/public`
- esbuild bundles server to `dist/index.js`
- Static file serving from Express
- Environment variable: `NODE_ENV=production`

**TypeScript Configuration**
- Strict mode enabled
- Path aliases: `@/` for client, `@shared/` for shared code
- Module resolution: bundler mode for Vite compatibility

## External Dependencies

### UI Component Libraries
- **Radix UI**: Accessible component primitives (dialog, accordion, dropdown, etc.)
- **shadcn/ui**: Pre-styled component library built on Radix UI
- **Lucide React**: Icon library for consistent iconography
- **cmdk**: Command palette component
- **embla-carousel-react**: Carousel/slider functionality
- **vaul**: Drawer component library

### Data & Forms
- **TanStack Query**: Server state management and caching
- **React Hook Form**: Form state management
- **Zod**: Schema validation for runtime type checking
- **@hookform/resolvers**: Integration between React Hook Form and Zod

### Styling
- **Tailwind CSS**: Utility-first CSS framework
- **class-variance-authority**: Component variant management
- **clsx**: Conditional className utility
- **tailwind-merge**: Merge Tailwind classes without conflicts

### Backend & Database
- **Express**: Web server framework
- **Drizzle ORM**: TypeScript ORM for PostgreSQL
- **@neondatabase/serverless**: Neon PostgreSQL serverless driver
- **drizzle-zod**: Generate Zod schemas from Drizzle schemas
- **connect-pg-simple**: PostgreSQL session store (configured but not actively used)

### Build Tools
- **Vite**: Frontend build tool and dev server
- **esbuild**: Fast JavaScript bundler for server code
- **tsx**: TypeScript execution for development
- **@vitejs/plugin-react**: React plugin for Vite
- **TypeScript**: Type system and compiler

### Utilities
- **date-fns**: Date manipulation library
- **nanoid**: Unique ID generation
- **wouter**: Lightweight routing library

### Replit-Specific
- **@replit/vite-plugin-runtime-error-modal**: Error overlay in development
- **@replit/vite-plugin-cartographer**: Code navigation
- **@replit/vite-plugin-dev-banner**: Development banner

### Database Configuration
- **PostgreSQL via Neon**: Configured for future use with Drizzle ORM
- Connection via `DATABASE_URL` environment variable
- Migration support with drizzle-kit
- Currently unused - products stored in-memory

### Third-Party Integration
- **WhatsApp**: Direct messaging integration via `wa.me` links
  - Phone number: +55 19 99107-0957
  - Order text automatically formatted and URL-encoded
  - No API - uses web links to open WhatsApp