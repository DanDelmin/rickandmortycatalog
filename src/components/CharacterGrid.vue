<script setup>
import { ContentLoader } from 'vue-content-loader'
import CharacterCard from './CharacterCard.vue'
const props = defineProps({
  data: {
    type: [Object, null],
    required: true,
  },
  error: {
    type: [Object, null],
    required: true,
  },
  filteredResults: {
    type: Object,
    required: true,
  },
  isLoading: Boolean,
})
const emit = defineEmits(['selectCharacter'])
const skeletonArray = Array.from({ length: 20 })
</script>
<template>
  <!-- Сетка карточек -->
  <div class="grid" v-if="props.isLoading">
    <content-loader
      v-for="(_, index) in skeletonArray"
      :key="index"
      viewBox="0 0 400 400"
      :speed="2"
      primaryColor="#141a2e"
      secondaryColor="#1b2133"
    >
      <rect x="139" y="92" rx="0" ry="0" width="1" height="1" />
      <rect x="14" y="11" rx="0" ry="0" width="100%" height="350px" />
    </content-loader>
  </div>
  <div class="grid" v-else-if="props.data">
    <CharacterCard
      v-for="item in filteredResults"
      :item="item"
      :key="item.id"
      @selectCharacter="emit('selectCharacter', $event)"
    />
  </div>
  <div v-else-if="props.error">Error: {{ props.error.message }}</div>
</template>
<style scoped></style>
