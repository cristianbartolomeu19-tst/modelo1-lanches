# Design Guidelines: Lanche da Júlia

## Design Approach
**Reference-Based Approach**: Inspired by iFood's clean, food-focused design but simplified for a local snack bar. Modern, appetizing, and optimized for mobile ordering with WhatsApp integration.

## Core Design Elements

### A. Color Palette
**Primary Colors:**
- Red (Main): 0 85% 50% - vibrant, appetite-stimulating primary color for headers, CTAs, and highlights
- Yellow (Accent): 48 100% 60% - warm, inviting accent for badges, special offers, and secondary elements
- White: 0 0% 100% - clean background, text on dark elements

**Supporting Colors:**
- Dark Gray: 0 0% 20% - text, icons
- Light Gray: 0 0% 95% - subtle backgrounds, dividers
- Success Green: 120 60% 45% - WhatsApp integration elements

### B. Typography
**Font Families:**
- Primary: 'Poppins' or 'Inter' (via Google Fonts) - clean, modern, highly legible
- Headings: 600-700 weight
- Body: 400-500 weight
- Prices: 700 weight for emphasis

**Hierarchy:**
- Hero Heading: text-4xl to text-6xl font-bold
- Section Headers: text-3xl to text-4xl font-semibold
- Product Names: text-xl font-semibold
- Prices: text-lg to text-xl font-bold in red
- Body Text: text-base

### C. Layout System
**Spacing Primitives:** Use Tailwind units of 2, 4, 6, 8, 12, 16, 20 (e.g., p-4, gap-8, mt-12)

**Grid Structure:**
- Mobile: Single column (grid-cols-1)
- Tablet: 2 columns (md:grid-cols-2)
- Desktop: 3-4 columns for menu items (lg:grid-cols-3 xl:grid-cols-4)
- Container: max-w-7xl mx-auto px-4

### D. Component Library

**Navigation:**
- Sticky header with logo "🍔 Lanche da Júlia"
- Links: Início | Cardápio | Contato
- Mobile: Hamburger menu with slide-in drawer
- Background: white with subtle shadow

**Hero Section:**
- Full-width banner with appetizing food photography montage
- Overlay text: "O melhor lanche da cidade, direto no seu WhatsApp!"
- Height: 60vh on mobile, 80vh on desktop
- CTA button: "Ver Cardápio" in red with white text

**Menu Cards:**
- White background with rounded corners (rounded-lg)
- Product image at top (aspect-ratio-square, object-cover)
- Category emoji icons (🍔 🥟 🥤 ⚡ 🍺)
- Card hover: subtle lift effect (hover:shadow-lg transition)
- Price displayed prominently in red
- "Adicionar" button in yellow

**Product Modal:**
- Centered overlay with backdrop blur
- Sections: "Deseja adicionar algo no lanche?" with checkboxes
- "Deseja escolher uma bebida para acompanhar?" with radio buttons
- Order summary box with running total
- Two action buttons: "Copiar Pedido" (outline) and "Finalizar no WhatsApp" (solid green)

**WhatsApp Integration:**
- Fixed button bottom-right: green circle with WhatsApp icon
- Size: 60px diameter on mobile, 70px on desktop
- Ripple animation on hover
- Phone display: (19) 99107-0957

**Footer:**
- Red background with white text
- Copyright: "© 2025 Lanche da Júlia — Feito com amor e sabor!"
- Contact info centered
- Social links if applicable
- "Voltar ao topo" button

### E. Images
**Hero Banner:**
- Large hero image: montage of snacks (X-Tudo, pastéis, drinks) on wooden table with warm lighting
- Use gradient overlay (red to transparent) for text readability

**Product Images:**
- Each menu item needs appetizing photo
- Consistent styling: overhead or 45-degree angle shots
- Bright, well-lit, clean backgrounds
- Square aspect ratio for grid consistency

**Categories:**
- 🍔 Lanches: burgers with melted cheese, fresh ingredients visible
- 🥟 Pastéis: golden-brown pastries, steam effect
- 🥤 Bebidas: condensation on cold cans/bottles
- ⚡ Energéticos: dynamic, energetic presentation
- 🍺 Bebidas Alcoólicas: sophisticated, responsible presentation

### F. Animations
**Minimal, Purposeful:**
- Card hover: scale(1.02) with shadow increase
- Button press: subtle scale(0.98)
- Modal: fade-in with slide-up
- Smooth scroll behavior
- WhatsApp button: gentle pulse animation
- Optional: Animated "Clientes satisfeitos" counter on scroll into view

## Accessibility & UX
- Portuguese language throughout (pt-BR)
- Touch-friendly buttons: minimum 44px tap targets
- High contrast text for readability
- Clear price visibility
- Order summary always visible during customization
- WhatsApp deep linking with pre-filled message format

## Mobile-First Priorities
- Single-column menu on mobile
- Sticky "Finalizar Pedido" bar on small screens
- Simplified navigation drawer
- Large, thumb-friendly buttons
- Fast image loading with appropriate compression