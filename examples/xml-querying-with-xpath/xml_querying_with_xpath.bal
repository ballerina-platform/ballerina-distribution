import ballerina/data.xmldata;
import ballerina/io;

xml catalog = xml `
<catalog>
    <book id="bk101" genre="Fantasy">
        <title>The Hobbit</title>
        <author>J. R. R. Tolkien</author>
        <price>12.50</price>
    </book>
    <book id="bk102" genre="Science">
        <title>A Brief History of Time</title>
        <author>Stephen Hawking</author>
        <price>18.99</price>
    </book>
    <book id="bk103" genre="Fantasy">
        <title>A Game of Thrones</title>
        <author>George R. R. Martin</author>
        <price>24.00</price>
    </book>
</catalog>`;

public function main() returns error? {
    // The result of the XPath query is projected to the expected type, which is `string` here.
    string firstTitle = check xmldata:transform(catalog, `/catalog/book[1]/title`);
    io:println(firstTitle);

    // Select a value using an attribute in the predicate and project it to a `decimal`.
    decimal price = check xmldata:transform(catalog, `//book[@id = 'bk102']/price`);
    io:println(price);

    // XPath functions can also be used. Here, the result of `count()` is projected to an `int`.
    int bookCount = check xmldata:transform(catalog, `count(//book)`);
    io:println(bookCount);

    // When the query matches several nodes, project the result to `xml`.
    xml cheapBooks = check xmldata:transform(catalog, `//book[price < 20]/title`);
    io:println(cheapBooks);

    // Values can be inserted into the query using interpolations.
    string genre = "Fantasy";
    xml fantasyTitles = check xmldata:transform(catalog, `//book[@genre = '${genre}']/title`);
    io:println(fantasyTitles);

    // If the result cannot be projected to the expected type, an error is returned.
    do {
        int title = check xmldata:transform(catalog, `//book[1]/title`);
        io:println(title);
    } on fail error e {
        io:println(e.message());
    }
}
