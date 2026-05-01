// ============================================================
// db.js — Rohan Corporation Mock Database
// All tables that power the Analytics Dashboard
// ============================================================

const DB = {

  // ── TABLE 1: properties ──────────────────────────────────
  properties: [
    { id: 'P001', name: 'Rohan Marina One', location: 'Surathkal, Mangaluru', type: '2BHK/3BHK/4BHK', price_start: 8500000, status: 'Active' },
    { id: 'P002', name: 'Mukka',            location: 'Mukka, Mangaluru',      type: '2BHK/3BHK',     price_start: 6500000, status: 'Active' },
    { id: 'P003', name: 'Rohan Sea View',   location: 'Mannagudda, Mangaluru', type: '2BHK/3BHK',     price_start: 7200000, status: 'Active' },
  ],

  // ── TABLE 2: users ───────────────────────────────────────
  users: Array.from({ length: 100 }, (_, i) => ({
    id:         `U${String(i + 1).padStart(3, '0')}`,
    name:       ['Arjun Sharma','Priya Nair','Rohan Hegde','Sneha Bhat','Kiran Shetty',
                 'Deepa Kamath','Arun Rao','Meena Patel','Suresh Kumar','Pooja Reddy'][i % 10],
    city:       ['Mumbai','Chennai','Mysuru','Mangaluru','Hyderabad',
                 'Delhi','Udupi','Manipal','Bangalore','Pune'][i % 10],
    phone:      `+91 ${9000000000 + i * 1000001}`,
    created_at: new Date(2024, 9, 1 + (i % 30)).toISOString().split('T')[0],
  })),

  // ── TABLE 3: sessions ────────────────────────────────────
  sessions: Array.from({ length: 259 }, (_, i) => {
    const propertyIds = ['P001', 'P002', 'P003'];
    const dur  = Math.max(5, 8 + Math.floor(Math.sin(i) * 6 + Math.cos(i * 2) * 4));
    const msgs = 5 + (i % 6);
    return {
      id:                `S${String(i + 1).padStart(4, '0')}`,
      user_id:           `U${String((i % 100) + 1).padStart(3, '0')}`,
      property_id:       propertyIds[i % 3],
      started_at:        new Date(2024, 9, 1 + (i % 30)).toISOString().split('T')[0],
      duration_mins:     dur,
      message_count:     msgs,
      converted_to_lead: i < 114,
    };
  }),

  // ── TABLE 4: leads ───────────────────────────────────────
  leads: Array.from({ length: 114 }, (_, i) => ({
    id:          `L${String(i + 1).padStart(3, '0')}`,
    session_id:  `S${String(i + 1).padStart(4, '0')}`,
    user_id:     `U${String((i % 100) + 1).padStart(3, '0')}`,
    property_id: ['P001', 'P002', 'P003'][i % 3],
    status:      ['Pending','Not Interested','Negotiation','Called','Converted','Visit Scheduled'][i % 6],
    created_at:  new Date(2024, 9, 1 + (i % 30)).toISOString().split('T')[0],
  })),

  // ── TABLE 5: chat_messages ───────────────────────────────
  chat_messages: Array.from({ length: 259 * 7 }, (_, i) => {
    const texts = [
      'What is the price of Rohan Marina One?',
      'What configurations are available in Sea View?',
      'What amenities does Rohan Marina One have?',
      'What is the EMI for Rohan Marina One 3BHK?',
      'Are there sea facing apartments?',
      'How do I schedule a site visit?',
      'What is the possession timeline for Mukka?',
      'Do you offer home loans?',
      'What documents are needed for booking?',
      'Do you have properties near Mangaluru beach?',
      'Is Rohan Sea View available?',
      'Tell me about the Mukka property',
      'What is the location of Mukka project?',
      'Is there parking available in Marina One?',
      'What is the RERA number for these projects?',
    ];
    const intents = ['Pricing','Config','Amenities','Finance','Features','Booking',
                     'Readiness','Legal','Location','Availability','Info'];
    return {
      id:         `M${String(i + 1).padStart(5, '0')}`,
      session_id: `S${String((i % 259) + 1).padStart(4, '0')}`,
      role:       i % 2 === 0 ? 'user' : 'bot',
      text:       texts[i % texts.length],
      intent:     intents[i % intents.length],
      timestamp:  new Date(2024, 9, 1 + (i % 30)).toISOString(),
    };
  }),

  // ── TABLE 6: site_visits ─────────────────────────────────
  site_visits: Array.from({ length: 70 }, (_, i) => ({
    id:             `V${String(i + 1).padStart(3, '0')}`,
    lead_id:        `L${String(i + 1).padStart(3, '0')}`,
    property_id:    ['P001', 'P002', 'P003'][i % 3],
    status:         ['Completed','Confirmed','Pending','Cancelled','Rescheduled'][i % 5],
    scheduled_date: new Date(2024, 9, 5 + (i % 25)).toISOString().split('T')[0],
  })),

};

// ── RELATIONSHIPS (for reference) ───────────────────────────
//
//  properties  ──< sessions       (properties.id = sessions.property_id)
//  users       ──< sessions       (users.id = sessions.user_id)
//  sessions    ──< leads          (sessions.id = leads.session_id)
//  users       ──< leads          (users.id = leads.user_id)
//  properties  ──< leads          (properties.id = leads.property_id)
//  sessions    ──< chat_messages  (sessions.id = chat_messages.session_id)
//  leads       ──< site_visits    (leads.id = site_visits.lead_id)
//  properties  ──< site_visits    (properties.id = site_visits.property_id)
//
// ────────────────────────────────────────────────────────────

// Export for use in other scripts (Node.js / bundler)
if (typeof module !== 'undefined') module.exports = DB;
