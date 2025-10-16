/*
  # Create Products Table for E-commerce Platform

  ## Overview
  This migration creates the core products table for an e-commerce shoe store with support for multiple product categories including shoes, heels, sneakers, boots, and loafers.

  ## New Tables
  
  ### `products`
  - `id` (uuid, primary key) - Unique identifier for each product
  - `name` (text, required) - Product name
  - `category` (text, required) - Product category (shoes, heels, sneakers, boots, loafers)
  - `price` (numeric, required) - Product price with 2 decimal precision
  - `description` (text) - Detailed product description
  - `image_url` (text) - URL to product image
  - `stock` (integer, default 0) - Available inventory count
  - `created_at` (timestamptz) - Timestamp of product creation
  - `updated_at` (timestamptz) - Timestamp of last update

  ## Security
  - Enable Row Level Security (RLS) on products table
  - Add policy allowing public read access for all users (products are publicly viewable)
  - Add policy allowing authenticated users to insert products (for admin functionality)
  - Add policy allowing authenticated users to update products (for admin functionality)
  - Add policy allowing authenticated users to delete products (for admin functionality)

  ## Notes
  1. All users can view products (public catalog)
  2. Only authenticated users can manage products (admin operations)
  3. Price uses NUMERIC type for precise decimal calculations
  4. Stock tracking included for inventory management
*/

-- Create products table
CREATE TABLE IF NOT EXISTS products (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  category text NOT NULL,
  price numeric(10, 2) NOT NULL CHECK (price >= 0),
  description text DEFAULT '',
  image_url text DEFAULT '',
  stock integer DEFAULT 0 CHECK (stock >= 0),
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

-- Enable Row Level Security
ALTER TABLE products ENABLE ROW LEVEL SECURITY;

-- Policy: Anyone can view products (public catalog)
CREATE POLICY "Anyone can view products"
  ON products
  FOR SELECT
  USING (true);

-- Policy: Authenticated users can insert products
CREATE POLICY "Authenticated users can insert products"
  ON products
  FOR INSERT
  TO authenticated
  WITH CHECK (true);

-- Policy: Authenticated users can update products
CREATE POLICY "Authenticated users can update products"
  ON products
  FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

-- Policy: Authenticated users can delete products
CREATE POLICY "Authenticated users can delete products"
  ON products
  FOR DELETE
  TO authenticated
  USING (true);

-- Create index for category filtering
CREATE INDEX IF NOT EXISTS idx_products_category ON products(category);

-- Create index for price sorting
CREATE INDEX IF NOT EXISTS idx_products_price ON products(price);