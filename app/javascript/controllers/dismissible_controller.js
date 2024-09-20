import { Controller } from '@hotwired/stimulus'

// Connects to data-controller="dismissible"
export default class extends Controller {
  connect () {
    this.element.addEventListener('click', this.dismiss)
  }

  dismiss (event) {
    event.preventDefault()
    event.currentTarget.parentElement.remove()
  }
}
