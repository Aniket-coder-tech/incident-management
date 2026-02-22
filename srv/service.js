const cds = require('@sap/cds');  
module.exports = cds.service.impl(function () {

  // Implement callAssignee
 this.on('callAssignee', async (req) => {
  const { ID } = req.data;

  // Fetch incident and expand the AssignedTo association
  const incident = await SELECT.one.from('my.Incidents', i => { i.ID, i.Summary, i.AssignedTo( u => { u.FullName, u.Email } ) }).where({ ID });

  if (!incident) return req.error(404, `Incident ${ID} not found`);

  // Safely access user details
  const user = incident.AssignedTo;
  const name = user?.FullName || user?.Username || 'Unknown User';
  const email = user?.Email || 'No email available';

  return { 
    message: `Call triggered to ${name} (${email})` 
  };
});


  // Implement emailAssignee
  this.on('emailAssignee', async (req) => {
    const { ID } = req.data;
    const incident = await SELECT.one.from('my.Incidents').where({ ID });
    if (!incident) return req.error(404, `Incident ${ID} not found`);

    //await sendEmail(incident.AssignedToEmail, `Incident ${incident.ID}`, incident.Summary);
    return { message: `Email sent to ${incident.AssignedTo}` };
  });
});

// Utility
async function sendEmail(to, subject, body) {
  console.log(`Email to ${to}: ${subject} - ${body}`);
}
