# vim-pager-color

Disclaimer: This is built with LLMs, primarily for personal-use.

Some terminals (e.g: kitty) allow to open the [last output command in a
pager](https://sw.kovidgoyal.net/kitty/conf/#shortcut-kitty.Browse-output-of-the-last-shell-command-in-pager).
Being used to vim motions, it's easier to navigate using vim as a pager. 

```
map ctrl+a>/ launch --stdin-source=@last_cmd_output --type=overlay vim -R  -
map ctrl+a>? launch --stdin-source=@last_cmd_output --stdin-add-formatting --type=overlay vim -R +VimPagerColor -
```

This repository is a stand-in to quickly get it via one of the usual Plugin
managers which recognizes GitHub links.  This one only supports 24-bit, which
is unsupported by [`AnsiEsc`](https://github.com/powerman/vim-plugin-AnsiEsc).


<table>
<thead> 
<th> Command </th>
<th> in vim </th>
</thead>
<tbody>
<tr>
<td><img alt="Image" src="https://github.com/user-attachments/assets/496d4304-8b43-427d-8091-238bba81f3b0" /></td>
<td><img alt="Image" src="https://github.com/user-attachments/assets/6008e285-81f6-483a-9cb0-fd135d0fba53" /></td>
</tr>
</tbody>
</table>