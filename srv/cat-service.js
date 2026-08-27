const cds = require('@sap/cds');


module.exports = async function(srv){
//  srv.before(['CREATE', 'UPDATE'], 'Orders', (req) => {
//     console.log('before fired', req.data)
//         const { REGION } = req.data;
//         if (REGION != null && REGION == 'USA') {
//             req.data.STATUS = 'Cancelled';
//         }
//     });


     srv.before(['CREATE','UPDATE'], 'Orders.drafts', (req) => {
    console.log('before fired', req.data);
      const { REGION } = req.data;
        if (REGION != null && REGION == 'USA') {
            req.data.STATUS = 'Cancelled';
            console.log(req.data.STATUS)
        }
    });

}