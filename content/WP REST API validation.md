WP provides funcitons for [validating](https://developer.wordpress.org/apis/security/data-validation/#validation-functions), sanitizing data
- can register [custom rest api routes](https://developer.wordpress.org/rest-api/extending-the-rest-api/) (like for form submissions)
	has helpers inside `args`, though there's a couple of gotchas
		- can't rely on `type` and `enum`
		- `type` is based on JSON schema but if you pass an invalid type, there won't be any errors. also types don't really work if you use `multipart/form-data` encoding when sending the request, since all non-file data gets sent as strings. works if you use `application/json`
		- `enum` isn't enforced. better to check valid values in `validate_callback` 
		- `required` works 👍
		- so all in all, just sanitize & validate instead of using fancy type and enum