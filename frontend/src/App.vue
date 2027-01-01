<script setup>
import { ref, onMounted} from "vue"

const items = ref([])

onMounted(async () => {
  const response = await fetch("/items")
  items.value = await response.json()

})
</script>


<template>
  <h1> Snack Shelf </h1>
  <table>
    <thead>
      <tr><th>Snack</th><th>Quantity</th><th>Par</th><th>Status</th></tr>
    </thead>
    <tbody>
      <tr v-for="item in items" :key="item.id">
        <td>{{ item.name}}</td>
        <td>{{ item.quantity}}</td>
        <td>{{ item.par}}</td>
        <td>{{ item["low_stock?"] ? "Order more" : "OK" }} </td>
      </tr>
    </tbody>
  </table>
</template>


