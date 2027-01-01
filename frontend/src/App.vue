<script setup>
import { ref, computed, onMounted } from "vue"

const items = ref([])
const loading = ref(true)
const lowCount = computed(() => items.value.filter((item) => item["low_stock?"]).length)

onMounted(async () => {
  const response = await fetch("/items")
  items.value = await response.json()
  loading.value = false
})
</script>

<template>
  <main class="card">
    <h1>Snack Shelf</h1>
    <p class="sub">Tracks office snacks and flags what needs restocking.</p>
    <p v-if="loading">Loading snacks... the first visit can take a minute.</p>
    <template v-else>
      <p><strong>{{ lowCount }} of {{ items.length }}</strong> snacks are low</p>
      <table>
        <thead>
          <tr><th>Snack</th><th>Quantity</th><th>Par</th><th>Status</th></tr>
        </thead>
        <tbody>
          <tr v-for="item in items" :key="item.id">
            <td>{{ item.name }}</td>
            <td>{{ item.quantity }}</td>
            <td>{{ item.par_level }}</td>
            <td>
              <span :class="item['low_stock?'] ? 'badge low' : 'badge ok'">
                {{ item["low_stock?"] ? "Order more" : "OK" }}
              </span>
            </td>
          </tr>
        </tbody>
      </table>
    </template>
  </main>
</template>