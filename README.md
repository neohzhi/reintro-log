# aip_reintro

Entrance animations belong to content arriving, not to UI mode changing. If you ever add another mode toggle (bulk-edit, drag-to-reorder, etc.) to these lists, route it through props on the same stable widget — never a structural branch in itemBuilder.
