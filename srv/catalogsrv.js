//const { module } = require("@sap/cds/lib/compile/resolve");

// custom handler
const cds = require('@sap/cds');

const { Books } = cds.entities;

module.exports = cds.service.impl(async function () {

    // all custom logic goes here
    const db = cds.db;

    // Read operation for Books entity
    this.on('READ', 'Books', async (req) => {
        const books = await db.run(SELECT.from(Books));
        // check here we using the customer hander to filter the books by author name
        // const books = await db.run([
        //     SELECT.from(Books).where({ author: "Robert C. Martin" })
        // ]);
        return books;
    });

    // Create operation for Books entity
    // doing data validation for the price of the book, if the price is less than 100 then it will throw an error

    // we can also use ,then and .catch to handle the promise instead of using async and await
    
    this.on('CREATE', 'Books', async (req) => {

        if (req.data.price < 100) {
            req.error(400, "Price cannot be greater than 100");
        } else {
            const newBook = await db.run([
                INSERT.into(Books).entries(req.data)
            ]);
            return newBook;

        }

    });

    // Delete operation for Books entity
    this.on('DELETE', 'Books', async (req) => {
        const deletedBook = await db.run([
            DELETE.from(Books).where({ ID: req.data.ID })
        ]);
        return deletedBook;
    });





});