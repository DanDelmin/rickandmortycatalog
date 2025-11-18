<script setup>
const props = defineProps({
  searchQuery: {
    type: String,
    required: true,
  },
  selectedStatus: String,
  selectedAzStatus: String,
  currentPage: Number,
  totalPages: Number,
  isLoading: Boolean,
})
const emit = defineEmits([
  'selectActive',
  'updateSearch',
  'selectAzStatusFilter',
  'resetFilters',
  'loadMore',
])
</script>
<template>
  <!-- 🧭 Панель управления -->
  <div class="toolbar">
    <input
      class="input"
      type="search"
      placeholder="Поиск по имени (например, Rick)"
      :value="props.searchQuery"
      @input="emit('updateSearch', $event.target.value)"
    />

    <div class="row">
      <select
        class="select"
        :value="selectedStatus"
        aria-label="Фильтр по статусу"
        @change="emit('selectActive', $event.target.value)"
      >
        <option value="all" selected>Все</option>
        <option value="alive">Alive</option>
        <option value="dead">Dead</option>
        <option value="unknown">Unknown</option>
      </select>

      <select
        class="select"
        :value="selectedAzStatus"
        aria-label="Сортировка по имени"
        @change="emit('selectAzStatusFilter', $event.target.value)"
      >
        <option value="asc" selected>Имя: A → Z</option>
        <option value="desc">Имя: Z → A</option>
      </select>

      <button class="button button--ghost" type="button" @click="emit('resetFilters')">
        Сброс
      </button>
    </div>

    <button
      class="button button--accent"
      type="button"
      v-if="props.currentPage < props.totalPages && !isLoading"
      @click="emit('loadMore')"
    >
      Загрузить ещё
    </button>
  </div>
</template>
<style scoped>
/* Стили для панели управления */
.input,
.select,
.button {
  background: #141a2e;
  color: #e6e9ef;
  border: 1px solid #273049;
  border-radius: 10px;
  padding: 10px 12px;
  font-size: 1rem;
  width: 100%;
  box-sizing: border-box;
}

.select {
  min-width: 160px;
}

.button {
  cursor: pointer;
  text-align: center;
}

.button--accent {
  background: linear-gradient(180deg, #1fca88, #13a871);
  color: #00140c;
  font-weight: bold;
  border: none;
}

.button--ghost {
  background: transparent;
  border: 1px solid #273049;
  color: #e6e9ef;
}

.toolbar {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
  align-items: flex-start;
  margin-bottom: 20px;
}

.toolbar > .input {
  flex: 2 1 200px;
}

.toolbar > .row {
  display: flex;
  gap: 12px;
  flex: 1 1 200px;
  flex-wrap: nowrap;
}

.toolbar > .button {
  flex: 1 1 200px;
}

@media (max-width: 500px) {
  .toolbar > .row {
    flex-wrap: wrap;
  }
}
</style>
