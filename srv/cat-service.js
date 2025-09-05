export default srv => {
    console.log(`service name: ${srv.name}, served at: ${srv.path}`);
    
    srv.after('READ', 'Books', xs => {
        console.log(xs);

        const newBooks = [];
        xs.forEach(nb => {
            if (nb.stock > 50) {
                nb.title = '(5% off!!) ' + nb.title;
            }
            newBooks.push(nb);
        });
        console.log(newBooks);
        return newBooks;
    })
}
