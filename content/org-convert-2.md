by default, wp is geared towards blogging
# Themes
## theming methods



### Gutenberg (Block themes?)



### Classic themes (using code)



### Page builders (elementor)



## theme vs plugin

themes define appearance
plugins define features, behavior of site
"Any theme that you create should not add site-critical functionality.
Doing so means that a user loses access to that functionality when they change their theme."



## child theme

-   used for customizing, overriding a theme (code, templates, etc)
-   ensures that changes persist even if parent theme is updated



# WP specific files

[classic theme template hierarchy](https://developer.wordpress.org/themes/basics/template-hierarchy/)



## global theme settings, styles, fonts w/ [theme.json](https://developer.wordpress.org/themes/global-settings-and-styles/)

not sure if settings are for block theme only



## functions.php

define custom php functions, classes, interfaces to be used in theme
"Just because you can build plugin-like features in a theme doesn’t mean you always should"

usecases:

-   [hooks](https://developer.wordpress.org/plugins/hooks/) for running when an event occurs
-   setup function for theme to enable supported wp features for the theme
-   including assets, php files



# code best practices

-   prefix function names with theme slug so that it doesn't conflict with other ones
    <https://developer.wordpress.org/themes/getting-started/reading-this-handbook/#namespacing-examples>
-   instead of linking assets (css, js, both external & inline) with style, script,
    use [WP provided hooks](https://developer.wordpress.org/themes/core-concepts/including-assets/#including-javascript)
-   don't leave whitespace after last closing tag `?>` in php file
    -   to avoid, just don't put closing tag entirely



# Posts (represent content)

different posts type represent different types of content (news, blog)
not to be confused with a standalone **single page** like about, contact

have single, archive
can create custom post type



## custom post fields / metadata

-   can use wp built-in way for simple fields
-   for advanced input types, repeatable, use Pods (& Panda Pods)
    -   look for alternative. pods docs are weird



## archive

page that is collection / list of posts of a type
file called archive.php, archive-type.php, &#x2026; others



# template

layout for applying to posts



# shortcode

-   php functions that can be called from frontend
-   use output buffering (ob<sub>start</sub>) for easily returning html



# Blocks



## variation

duplicate of ex




# Resources



## custom forms (using code)

<https://www.youtube.com/watch?v=61QBrGpwQGg&t=1502s>
<https://quadlayers.com/create-a-form-in-wordpress/#h-4-add-code-to-handle-form-submissions>



# increasing file upload size

<https://help.servmask.com/2018/10/27/how-to-increase-maximum-upload-file-size-in-wordpress/>



## on local

-   edit `~/Local Sites/<sitename>/conf/php/php.ini.hbs` & set
    upload<sub>max</sub><sub>filesize</sub>, post<sub>max</sub><sub>size</sub>, memory<sub>limit</sub>

-   restart site

