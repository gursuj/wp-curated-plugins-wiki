 For more info: [WP debugging docs](https://wordpress.org/support/article/debugging-in-wordpress/)
- set this in `wp-config.php`. Only do so on staging or local sites 
```php
define( 'WP_DEBUG', true );         /* enable debugging */
define( 'WP_DEBUG_DISPLAY', true ); /* show errors, warnings in website pages*/
define( 'WP_DEBUG_LOG', true );     /* store errros in wp-content/debug.log */
```

> [!NOTE] Title
> Errors are only generated when code runs i.e. when you visit a page, perform an action. So, after enabling debugging, thoroughly test by visiting pages, clicking stuff

If WP_DEBUG is disabled, errors are logged to the server's `error.log` file

can also use xdebug, though that can slow down site