require('dotenv').config();
const express = require('express');
const axios = require('axios');
const app = express();
const port = process.env.PORT || 3000;

app.set('view engine', 'ejs');
app.use(express.static('public'));

const renderApi = axios.create({
  baseURL: 'https://api.render.com/v1',
  headers: {
    'Authorization': `Bearer ${process.env.RENDER_API_KEY}`,
    'Accept': 'application/json',
  },
});

app.get('/', async (req, res) => {
  try {
    const response = await renderApi.get('/services?limit=100');
    const cronJobs = response.data.filter(service => service.type === 'cron_job');
    res.render('index', { cronJobs });
  } catch (error) {
    console.error('Error fetching services:', error.message);
    res.render('index', { cronJobs: [], error: 'Failed to fetch cron jobs. Please check your API key.' });
  }
});

app.get('/cron/:id', async (req, res) => {
  try {
    const serviceId = req.params.id;
    const [serviceResponse, deploysResponse] = await Promise.all([
      renderApi.get(`/services/${serviceId}`),
      renderApi.get(`/services/${serviceId}/deploys?limit=20`)
    ]);

    const service = serviceResponse.data;
    const deploys = deploysResponse.data;

    res.render('detail', { service, deploys });
  } catch (error) {
    console.error('Error fetching details:', error.message);
    res.status(500).send('Error fetching details');
  }
});

app.listen(port, () => {
  console.log(`Dashboard running at http://localhost:${port}`);
});
