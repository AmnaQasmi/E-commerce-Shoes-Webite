# ShopSphere E-commerce Platform Setup Guide

## Overview
ShopSphere is a full-featured e-commerce platform built with React, TypeScript, Supabase, and Tailwind CSS.

## Features Implemented

### 1. Authentication System
- JWT-based authentication using Supabase Auth
- User registration and login
- Role-based access control (user and admin roles)
- Secure password handling

### 2. Product Management
- Full CRUD operations for products
- Product categories: shoes, heels, sneakers, boots, loafers
- Image URL support for product photos
- Stock tracking
- Admin-only product management

### 3. Shopping Cart
- Persistent cart stored in database
- Add/remove items
- Update quantities
- Real-time cart total calculation
- Cart badge showing item count

### 4. Filters & Search
- Category filtering
- Keyword search
- Price range filtering (min/max)
- Sorting options:
  - Newest first
  - Price: Low to High
  - Price: High to Low
  - Name: A to Z

### 5. Checkout & Orders
- Shipping address collection
- Order creation with order items
- Demo payment processing
- Order status tracking (pending, processing, shipped, delivered, cancelled)
- Order history for users

### 6. Admin Dashboard
- View all products in a table
- Add new products with form
- Edit existing products
- Delete products
- Admin-only access

### 7. User Order History
- View all past orders
- Order details including items and shipping address
- Order status tracking
- Order total and date

## Creating an Admin User

To create an admin user, follow these steps:

1. Sign up for a new account in the application
2. Note the user's email address
3. Run this SQL query in your Supabase SQL Editor:

```sql
UPDATE profiles
SET role = 'admin'
WHERE email = 'your-admin-email@example.com';
```

This will grant admin privileges to the user, giving them access to:
- Product management dashboard
- All product CRUD operations
- View all orders (future enhancement)

## Stripe Payment Integration

The checkout system currently uses a demo payment flow. To integrate real Stripe payments:

### Setup Steps:

1. Create a Stripe account at https://dashboard.stripe.com/register
2. Get your Stripe secret key from the Developers section
3. Create a Supabase Edge Function for payment processing:

```typescript
import Stripe from 'npm:stripe@14.21.0';

const stripe = new Stripe(Deno.env.get('STRIPE_SECRET_KEY')!, {
  apiVersion: '2023-10-16',
});

Deno.serve(async (req: Request) => {
  const { amount, currency = 'usd' } = await req.json();

  const paymentIntent = await stripe.paymentIntents.create({
    amount: Math.round(amount * 100),
    currency,
  });

  return new Response(
    JSON.stringify({ clientSecret: paymentIntent.client_secret }),
    { headers: { 'Content-Type': 'application/json' } }
  );
});
```

4. Install Stripe client library:
```bash
npm install @stripe/stripe-js
```

5. Update the checkout form to use Stripe Elements for card input
6. Process payments through the edge function

For more details: https://bolt.new/setup/stripe

## Tech Stack

- **Frontend**: React 18 + TypeScript + Vite
- **Styling**: Tailwind CSS
- **Database**: Supabase (PostgreSQL)
- **Authentication**: Supabase Auth (JWT)
- **Backend**: Supabase Edge Functions (Serverless)
- **Icons**: Lucide React

## Database Schema

### Tables:
- **profiles**: User profiles with roles
- **products**: Product catalog
- **cart_items**: User shopping carts
- **orders**: Order records
- **order_items**: Order line items

### Security:
- Row Level Security (RLS) enabled on all tables
- Users can only access their own data
- Admins have elevated permissions for product management
- Public read access for products catalog

## Development

The application is already configured and ready to use. Simply start the development server and begin shopping!

## Key Features Summary

✅ User Authentication (Signup/Login)
✅ Role-Based Access Control (User/Admin)
✅ Product Catalog with Categories
✅ Advanced Filtering & Search
✅ Shopping Cart Management
✅ Checkout Flow
✅ Order Processing
✅ Order History
✅ Admin Product Management
✅ Responsive Design
✅ Secure Database with RLS
✅ Demo Payment Integration

## Future Enhancements

- Real Stripe payment integration
- Product reviews and ratings
- Wishlist functionality
- Email notifications for orders
- Admin order management
- Product image uploads to Supabase Storage
- Inventory management alerts
- Sales analytics dashboard
