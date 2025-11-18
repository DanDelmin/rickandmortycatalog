<script setup>
const props = defineProps({
  selectedCharacter: {
    type: Object,
    required: true,
  },
})
</script>
<template>
  <!-- 🪟 Модалка -->
  <div id="modal-1" class="modal__backdrop">
    <div class="modal" role="dialog" aria-modal="true">
      <div class="modal__header">
        <strong>{{ props.selectedCharacter.name }}</strong>
        <a class="modal__close" href="#" aria-label="Закрыть" @click.prevent="$emit('close')">✕</a>
      </div>
      <div class="modal__content">
        <div class="modal__body">
          <img
            class="modal__thumb"
            :src="props.selectedCharacter.image"
            :alt="props.selectedCharacter.name"
          />
          <div class="modal__details">
            <div><strong>Статус:</strong> {{ props.selectedCharacter.status }}</div>
            <div><strong>Вид:</strong> {{ props.selectedCharacter.species }}</div>
            <div><strong>Пол:</strong> {{ props.selectedCharacter.gender }}</div>
            <div><strong>Происхождение:</strong> {{ props.selectedCharacter.origin.name }}</div>
            <div><strong>Локация:</strong> {{ props.selectedCharacter.location.name }}</div>
            <div><strong>Эпизодов:</strong> {{ props.selectedCharacter.episode.length }}</div>
          </div>
        </div>
        <div class="modal__footer">
          <a class="button button--ghost" href="#" @click.prevent="$emit('close')">Закрыть</a>
        </div>
      </div>
    </div>
  </div>
</template>
<style scoped>
.modal__backdrop {
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.55);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 1000;
}

.modal {
  background: #141a2e;
  border: 1px solid #273049;
  border-radius: 16px;
  padding: 24px;
  max-width: 720px;
  width: 92vw;
  box-shadow: 0 12px 30px rgba(0, 0, 0, 0.3);
}

.modal__header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding-bottom: 12px;
  margin-bottom: 20px;
  border-bottom: 1px solid #273049;
}

.modal__header strong {
  font-size: 20px;
  font-weight: 600;
}

.modal__close {
  all: unset;
  font-size: 22px;
  color: #9aa4b2;
  cursor: pointer;
  transition: color 0.2s ease;
}
.modal__close:hover {
  color: #ffffff;
}

.modal__content {
  display: flex;
  flex-direction: column;
  gap: 1.5rem;
}

.modal__body {
  display: flex;
  gap: 20px;
}

.modal__thumb {
  width: 160px;
  border-radius: 10px;
  border: 1px solid #273049;
  flex-shrink: 0;
}

.modal__details {
  display: grid;
  gap: 8px;
  font-size: 15px;
  line-height: 1.4;
}

.modal__footer {
  display: flex;
  justify-content: flex-end;
}

.modal__footer .button {
  min-width: 120px;
}
</style>
