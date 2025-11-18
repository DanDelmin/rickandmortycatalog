<script setup>
import axios from 'axios'
import { computed, onMounted, ref } from 'vue'

import CharacterGrid from './components/CharacterGrid.vue'
import CharacterModal from './components/CharacterModal.vue'
import ControlsPanel from './components/ControlsPanel.vue'

const data = ref(null)
const error = ref(null)
const selectedCharacter = ref(null)
const selectedStatus = ref('all')
const searchQuery = ref('')
const selectedAzStatus = ref('asc')
const currentPage = ref(1)
const totalPages = ref(null)
const isLoading = ref(true)
const visibleCount = ref(8)

const fetchCharacters = async (page = 1) => {
  isLoading.value = true
  try {
    const response = await axios.get(`https://rickandmortyapi.com/api/character?page=${page}`)
    data.value = response.data
    totalPages.value = response.data.info.pages
    currentPage.value = page
  } catch (err) {
    error.value = err
  } finally {
    isLoading.value = false
  }
}

onMounted(async () => {
  fetchCharacters(currentPage.value)
})

const loadMore = () => {
  if (currentPage.value < totalPages.value) {
    currentPage.value += 1
    fetchCharacters(currentPage.value)
  }
}

const goToPage = (page) => {
  if (page < 1 || page > totalPages.value) return
  currentPage.value = page
  fetchCharacters(page)
}

const selectCharacter = (item) => {
  selectedCharacter.value = item
}

const closeModal = () => {
  selectedCharacter.value = null
}

const selectActiveFilter = (status) => {
  selectedStatus.value = status
}

const selectAzStatusFilter = (status) => {
  selectedAzStatus.value = status
}

const filteredResults = computed(() => {
  if (!data.value?.results) return []
  return [...data.value.results]
    .filter((character) => {
      const matchesStatus =
        selectedStatus.value === 'all' || character.status.toLowerCase() === selectedStatus.value
      const matchesName = character.name.toLowerCase().includes(searchQuery.value.toLowerCase())
      return matchesStatus && matchesName
    })
    .sort((a, b) => {
      const nameA = a.name.toLowerCase()
      const nameB = b.name.toLowerCase()

      return selectedAzStatus.value === 'asc'
        ? nameA.localeCompare(nameB)
        : nameB.localeCompare(nameA)
    })
})

const visibleCharacters = computed(() => {
  return filteredResults.value.slice(0, visibleCount.value)
})

const updateSearchQuery = (value) => {
  searchQuery.value = value
}

const resetFilters = () => {
  selectedStatus.value = 'all'
  selectedAzStatus.value = 'asc'
  searchQuery.value = ''
}
</script>
<template>
  <div class="container">
    <div class="header">
      <h1>Каталог персонажей</h1>
      <ControlsPanel
        :search-query="searchQuery"
        :selected-status="selectedStatus"
        :selected-az-status="selectedAzStatus"
        :current-page="currentPage"
        :total-pages="totalPages"
        :is-loading="isLoading"
        @updateSearch="updateSearchQuery"
        @selectActive="selectActiveFilter"
        @selectAzStatusFilter="selectAzStatusFilter"
        @resetFilters="resetFilters"
        @loadMore="loadMore"
      />
    </div>
    <CharacterGrid
      :data="data"
      :error="error"
      :is-loading="isLoading"
      :selected-character="selectedCharacter"
      :filtered-results="filteredResults"
      @selectCharacter="selectCharacter"
    />
    <CharacterModal
      v-if="selectedCharacter"
      :selected-character="selectedCharacter"
      @close="closeModal"
    />
    <div class="pagination">
      <button
        class="pagination-btn"
        :disabled="currentPage === 1"
        @click="goToPage(currentPage - 1)"
      >
        ← Назад
      </button>
      <span>Страница {{ currentPage }} из {{ totalPages }}</span>
      <button
        class="pagination-btn"
        :disabled="currentPage === totalPages"
        @click="goToPage(currentPage + 1)"
      >
        Вперёд →
      </button>
    </div>
  </div>
</template>
<style>
body {
  font-family: sans-serif;
  background: #0b1020;
  color: #e6e9ef;
  margin: 0;
  padding: 0 1rem;
}

.header {
  position: sticky;
  top: 0;
  background: #0b1020;
  padding: 1rem 0 10px 0;
  box-shadow: #0b1020 0 15px 10px;
}

.container {
  max-width: 960px;
  margin: auto;
}

.grid {
  display: grid;
  gap: 1rem;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
}

h1 {
  margin-bottom: 30px;
}

.pagination {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  margin: 20px 0;
}
.pagination button {
  background: none;
  border: 1px solid #fff;
  border-radius: 8px;
  color: #fff;
  cursor: pointer;
}
</style>
