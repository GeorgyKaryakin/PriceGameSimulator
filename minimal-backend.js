const express = require('express');
const cors = require('cors');

const app = express();
const PORT = 3001;

// Middleware
app.use(cors({
  origin: ['http://localhost:8080', 'http://192.168.1.102:8080'],
  credentials: true
}));
app.use(express.json());

// Health check
app.get('/health', (req, res) => {
  res.json({
    status: 'OK',
    timestamp: new Date().toISOString(),
    uptime: process.uptime()
  });
});

// Mock products API
app.get('/api/v1/products', (req, res) => {
  console.log('🔥 GET /products called!');
  res.json({
    success: true,
    data: [
      {
        id: 1,
        name: 'Подписка на 3 месяца',
        description: 'Базовый план подписки на 3 месяца',
        category: 'subscription',
        basePrice: 300,
        currency: 'USD',
        tags: ['basic', '3months'],
        createdAt: new Date().toISOString(),
        updatedAt: new Date().toISOString()
      },
      {
        id: 2,
        name: 'Подписка на 6 месяцев',
        description: 'Стандартный план подписки на 6 месяцев',
        category: 'subscription',
        basePrice: 500,
        currency: 'USD',
        tags: ['standard', '6months'],
        createdAt: new Date().toISOString(),
        updatedAt: new Date().toISOString()
      },
      {
        id: 3,
        name: 'Подписка на год',
        description: 'Премиум план подписки на 12 месяцев',
        category: 'subscription',
        basePrice: 800,
        currency: 'USD',
        tags: ['premium', '12months'],
        createdAt: new Date().toISOString(),
        updatedAt: new Date().toISOString()
      }
    ]
  });
});

// Mock product creation
app.post('/api/v1/products', (req, res) => {
  console.log('🔥 POST /products called!');
  console.log('Request body:', req.body);
  const { name, description, category, basePrice } = req.body;
  
  if (!name || !basePrice) {
    return res.status(400).json({
      success: false,
      message: 'Name and base price are required'
    });
  }
  
  const newProduct = {
    id: Math.floor(Math.random() * 1000),
    name,
    description: description || '',
    category: category || 'general',
    basePrice: parseFloat(basePrice),
    currency: 'USD',
    tags: [],
    createdAt: new Date().toISOString(),
    updatedAt: new Date().toISOString()
  };
  
  res.status(201).json({
    success: true,
    data: newProduct
  });
});

// Mock competitor prices
app.get('/api/v1/products/competitor-prices', (req, res) => {
  console.log('🔥 GET /competitor-prices called!');
  res.json({
    success: true,
    data: [
      { id: 1, productId: 1, competitorName: 'Конкурент 1', price: 100, currency: 'USD', date: new Date().toISOString(), is_active: true },
      { id: 2, productId: 2, competitorName: 'Конкурент 1', price: 400, currency: 'USD', date: new Date().toISOString(), is_active: true },
      { id: 3, productId: 3, competitorName: 'Конкурент 1', price: 700, currency: 'USD', date: new Date().toISOString(), is_active: true },
      { id: 4, productId: 2, competitorName: 'Конкурент 2', price: 500, currency: 'USD', date: new Date().toISOString(), is_active: true },
      { id: 5, productId: 3, competitorName: 'Конкурент 2', price: 750, currency: 'USD', date: new Date().toISOString(), is_active: true }
    ]
  });
});

// Mock product analytics
app.get('/api/v1/customers/analytics/products', (req, res) => {
  console.log('🔥 GET /analytics/products called!');
  res.json({
    success: true,
    data: [
      {
        productId: 1,
        totalSubscriptions: 25,
        activeSubscriptions: 20,
        totalRevenue: 7500,
        totalMinutes: 1800,
        renewals: 15,
        churnRate: 20,
        averageCheck: 300,
        ltvFromProduct: 7500
      },
      {
        productId: 2,
        totalSubscriptions: 35,
        activeSubscriptions: 30,
        totalRevenue: 17500,
        totalMinutes: 3600,
        renewals: 25,
        churnRate: 14.3,
        averageCheck: 500,
        ltvFromProduct: 17500
      },
      {
        productId: 3,
        totalSubscriptions: 15,
        activeSubscriptions: 12,
        totalRevenue: 12000,
        totalMinutes: 2400,
        renewals: 10,
        churnRate: 20,
        averageCheck: 800,
        ltvFromProduct: 12000
      }
    ]
  });
});

// Mock offers API
app.get('/api/v1/offers/active', (req, res) => {
  res.json({
    success: true,
    data: []
  });
});

app.get('/api/v1/offers/analytics', (req, res) => {
  res.json({
    success: true,
    data: {
      totalOffers: 0,
      acceptedOffers: 0,
      rejectedOffers: 0,
      pendingOffers: 0,
      acceptanceRate: 0,
      averageDiscount: 0,
      averageLtv: 0,
      loyaltyStats: {
        very_low: 0,
        low: 0,
        medium: 0,
        high: 0,
        very_high: 0
      }
    }
  });
});

app.post('/api/v1/offers', (req, res) => {
  const { customerId, productId } = req.body;
  
  const mockOffer = {
    id: Math.floor(Math.random() * 1000),
    customerId: parseInt(customerId),
    productId: parseInt(productId),
    originalPrice: 500,
    personalizedPrice: 450,
    discount: 10,
    loyaltyLevel: 'medium',
    riskScore: 25,
    expectedLtv: 1200,
    confidence: 85,
    algorithm: 'mock_algorithm',
    status: 'pending',
    validUntil: new Date(Date.now() + 7 * 24 * 60 * 60 * 1000).toISOString(),
    createdAt: new Date().toISOString()
  };
  
  res.status(201).json({
    success: true,
    data: mockOffer
  });
});

app.listen(PORT, () => {
  console.log(`🚀 Minimal backend running on http://localhost:${PORT}`);
  console.log('Health check: http://localhost:3001/health');
  console.log('Products API: http://localhost:3001/api/v1/products');
});
