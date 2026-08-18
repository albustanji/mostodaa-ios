import { Camera, CameraResultType, CameraSource } from '@capacitor/camera';
import { Preferences } from '@capacitor/preferences';

// Native iPhone helpers for the existing static frontend.
// The current backend and Cloudflare R2 upload flow are intentionally unchanged.

window.openNativeInvoicePicker = async function openNativeInvoicePicker() {
  try {
    const photo = await Camera.getPhoto({
      quality: 82,
      width: 1400,
      allowEditing: false,
      resultType: CameraResultType.Uri,
      source: CameraSource.Prompt,
      presentationStyle: 'fullscreen',
      saveToGallery: false,
    });

    if (!photo.webPath) throw new Error('تعذرت قراءة الصورة');
    const response = await fetch(photo.webPath);
    const blob = await response.blob();
    const file = new File([blob], 'invoice.jpg', { type: blob.type || 'image/jpeg' });

    // Reuse the frontend's existing image compression/upload logic.
    await window.handleInvoiceFile({ files: [file] });
  } catch (error) {
    // User cancelling the native picker is not an error to show.
    if (error?.message && !/cancel|canceled|cancelled/i.test(error.message)) {
      if (typeof window.toast === 'function') window.toast(error.message, 'danger');
    }
  }
};

// Small compatibility helpers for future native features.
window.mostodaaNative = {
  async setPreference(key, value) {
    await Preferences.set({ key, value: String(value) });
  },
  async getPreference(key) {
    const result = await Preferences.get({ key });
    return result.value;
  },
  async removePreference(key) {
    await Preferences.remove({ key });
  }
};
