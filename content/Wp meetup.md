notes from talk @ wp ktm meetup (dec 2025?)

- [ ] refile this to wordpress notes or wordpress wiki site.
  -  ~~maybe make separate vault for wp info that can be turned into starlight or other site.~~ just use single file for wp notes for now
Prefer to use custom post types if possible instead of custom tables, due to performance benefits
Allows using wp_query,auto caching with plugins

No. of rows does not affect perf, more so multiple joins, non indexed data

If needed to create custom tables, create through wp provided apis in custom plugin
- drop custom tables only when plugin uninstalled

When designing table structure, think of largest scale it will go to send design accordingly from start

For large number of rows that cause perf issues, mysql search may be too slow so try other search methods(elastic, )
