<script setup>
import { computed } from 'vue'
const props = defineProps({
  item: {
    type: Object,
    required: true,
  },
})
const emit = defineEmits(['selectCharacter'])
const statusClass = computed(() => {
  switch (props.item.status) {
    case 'Alive':
      return 'badge--alive'
    case 'Dead':
      return 'badge--dead'
    default:
      return 'badge--unknown'
  }
})
</script>
<template>
  <article class="card">
    <img class="thumb" :src="props.item.image" alt="Rick Sanchez" />
    <div class="card__body">
      <strong>{{ props.item.name }}</strong>
      <div class="card__meta">
        <span class="badge" :class="statusClass">{{ props.item.status }}</span>
        <span class="card__meta-species">{{ props.item.species }}</span>
      </div>
      <a class="button" href="#" @click.prevent="emit('selectCharacter', props.item)">Подробнее</a>
    </div>
  </article>
</template>
<style scoped>
.card {
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  height: 100%;
  background: #141a2e;
  border-radius: 12px;
  overflow: hidden;
  padding: 1rem;
  max-width: 238px;
}

.thumb {
  width: 100%;
  border-radius: 8px;
  border: 1px solid white;
}

.card__meta {
  display: flex;
  gap: 0.4rem;
  margin-bottom: 1rem;
}

.badge {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  color: #fff;
  padding: 0 6px;
  border-radius: 8px;
}

.badge--alive {
  background-color: #0ad18a;
}

.badge--dead {
  background-color: #502e2a;
}

.badge--unknown {
  background-color: #2a313f;
}

.card__body {
  display: flex;
  flex-direction: column;
  gap: 4px;
  margin-top: 1rem;
  flex: 1;
}

.button {
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 0.5rem 1rem;
  background: #1b2133;
  color: #fff;
  border-radius: 12px;
  text-decoration: none;
  transition: background 0.2s ease-in-out;
  margin-top: auto;
}

.button:hover {
  background: #1b2144;
}

@media (max-width: 500px) {
  .card {
    max-width: 100%;
  }
}
</style>
