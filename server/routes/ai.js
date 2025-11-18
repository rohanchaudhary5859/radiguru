const express = require('express');
const router = express.Router();

// POST /api/ai/analyze - accepts case JSON and returns mocked analysis
router.post('/analyze', (req, res) => {
  const data = req.body;
  // Simple mocked response using keywords
  const summary = data.summary || '';
  const diagnosis = data.diagnosis || [];
  const lower = (summary + ' ' + diagnosis.join(' ')).toLowerCase();
  const detected = [];
  const probs = {};
  if (lower.includes('pneumonia')) { detected.push('Pneumonia'); probs['Pneumonia'] = 0.9; }
  if (lower.includes('fracture')) { detected.push('Fracture'); probs['Fracture'] = 0.78; }
  if (detected.length === 0) { detected.push('Unspecified'); probs['Unspecified'] = 0.45; }

  const result = {
    detectedDiseases: detected,
    diagnosisProbabilities: probs,
    highlights: data.media && data.media.length ? [{ mediaId: data.media[0].id, description: 'Region of interest', bbox: null }] : [],
    treatmentSuggestions: ['Conservative management', 'Specialist referral if indicated'],
    similarCaseIds: ['sample-case-001'],
    riskLevel: 'moderate',
    confidence: 0.84
  };
  res.json(result);
});

module.exports = router;
