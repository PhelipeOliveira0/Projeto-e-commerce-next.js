DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

CREATE TABLE categories (
  id BIGSERIAL PRIMARY KEY,
  name TEXT NOT NULL UNIQUE,
  "imageSrc" TEXT,
  "createdAt" TIMESTAMPTZ DEFAULT NOW(),
  "updatedAt" TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE products (
  id BIGSERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  description TEXT,
  price TEXT NOT NULL,
  "imageSrc" TEXT,
  colors JSONB DEFAULT '[]',
  sizes JSONB DEFAULT '[]',
  "categoryId" BIGINT REFERENCES categories(id) ON DELETE CASCADE,
  "isFeatured" BOOLEAN DEFAULT false,
  "isActive" BOOLEAN DEFAULT true,
  "createdAt" TIMESTAMPTZ DEFAULT NOW(),
  "updatedAt" TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX "idx_products_categoryId" ON products("categoryId");
CREATE INDEX "idx_products_isFeatured" ON products("isFeatured");
CREATE INDEX "idx_products_isActive" ON products("isActive");
