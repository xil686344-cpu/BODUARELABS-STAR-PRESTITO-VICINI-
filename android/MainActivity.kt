package dev.boduarelabs.vicini

import android.app.Activity
import android.os.Bundle
import android.widget.*
import org.json.JSONArray
import org.json.JSONObject
import java.io.File

class MainActivity : Activity() {
    private lateinit var file: File
    private lateinit var adapter: ArrayAdapter<String>
    private val rows = mutableListOf<String>()

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        file = File(filesDir, "vicini.json")
        val layout = LinearLayout(this).apply { orientation = LinearLayout.VERTICAL }
        val objInput = EditText(this).apply { hint = "Oggetto (trapano/scala/...)" }
        val whoInput = EditText(this).apply { hint = "Chi" }
        val fromInput = EditText(this).apply { hint = "Dal AAAA-MM-GG" }
        val toInput = EditText(this).apply { hint = "Al AAAA-MM-GG" }
        val addBtn = Button(this).apply { text = "Prenota" }
        val list = ListView(this)
        adapter = ArrayAdapter(this, android.R.layout.simple_list_item_1, rows)
        list.adapter = adapter
        addBtn.setOnClickListener {
            val o = objInput.text.toString()
            val w = whoInput.text.toString()
            if (o.isNotBlank() && w.isNotBlank()) {
                appendBooking(o, w, fromInput.text.toString(), toInput.text.toString())
                whoInput.text.clear()
            } else {
                Toast.makeText(this, "Oggetto e chi obbligatori", Toast.LENGTH_SHORT).show()
            }
        }
        list.setOnItemLongClickListener { _, _, pos, _ ->
            markDone(pos); true
        }
        layout.addView(objInput); layout.addView(whoInput)
        layout.addView(fromInput); layout.addView(toInput)
        layout.addView(addBtn); layout.addView(list)
        setContentView(layout)
        refresh()
    }

    private fun readAll(): JSONArray {
        if (!file.exists()) return JSONArray()
        return try { JSONArray(file.readText()) } catch (e: Exception) { JSONArray() }
    }

    private fun refresh() {
        rows.clear()
        val a = readAll()
        for (i in 0 until a.length()) {
            val o = a.getJSONObject(i)
            rows.add("${o.optString("obj")} → ${o.optString("who")} · ${o.optString("dal")}–${o.optString("al")}" + (if (o.optBoolean("done")) " ✓" else ""))
        }
        adapter.notifyDataSetChanged()
    }

    private fun appendBooking(o: String, w: String, d: String, a2: String) {
        val all = readAll()
        all.put(JSONObject().put("obj", o).put("who", w).put("dal", d).put("al", a2).put("done", false))
        file.writeText(all.toString())
        refresh()
        Toast.makeText(this, "Prenotato (tieni premuto per 'restituito')", Toast.LENGTH_SHORT).show()
    }

    private fun markDone(pos: Int) {
        val all = readAll()
        if (pos < all.length()) {
            all.getJSONObject(pos).put("done", true)
            file.writeText(all.toString())
            refresh()
        }
    }
}
