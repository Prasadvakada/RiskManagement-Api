const cds = require('@sap/cds');
 
module.exports = (srv) => {
 
    // Runs after the 'READ' event on the Risks entity
    srv.after('READ', 'Risks', (data) => {
        // Handle both single objects and arrays of objects
        const risks = Array.isArray(data) ? data : [data];
 
        risks.forEach(risk => {
            // "Case" logic using a simple JS Object map
            const colorMapping = {
                'H': 1, // High -> Red (Negative)
                'M': 2, // Medium -> Orange (Critical)
                'L': 3  // Low -> Green (Positive)
            };
 
            // Assign the color value based on prio_code
            risk.statusCriticality = colorMapping[risk.prio_code] || 0;
        });
    });
 
};