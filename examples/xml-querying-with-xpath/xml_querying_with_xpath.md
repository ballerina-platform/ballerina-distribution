# XML querying with XPath

The `data.xmldata` library provides the `transform` function to query an XML value using an XPath expression. The result of the query is projected to the expected type, which can be `string`, `boolean`, `int`, `float`, `decimal`, `xml`, or `()`. Values can be inserted into the query using interpolations.

For more information on the underlying module, see the [`data.xmldata` module](https://lib.ballerina.io/ballerina/data.xmldata/latest/).

::: code xml_querying_with_xpath.bal :::

::: out xml_querying_with_xpath.out :::

## Related links
- [XML navigation](/learn/by-example/xml-navigation/)
- [XML access](/learn/by-example/xml-access/)
- [XML to record with projection](/learn/by-example/xml-to-record-with-projection/)
