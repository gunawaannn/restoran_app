String friendlyError(String raw) {
  final s = (raw).toLowerCase();

  // jaringan / koneksi
  if (s.contains('socket') || s.contains('host') || s.contains('network')) {
    return 'Tidak ada koneksi internet. Periksa Wi-Fi/data Anda, lalu coba lagi.';
  }
  // timeout / lambat
  if (s.contains('timeout') || s.contains('timed out')) {
    return 'Koneksi sedang lambat. Coba lagi beberapa saat.';
  }
  // data tidak ditemukan
  if (s.contains('404')) {
    return 'Maaf, data tidak ditemukan.';
  }
  // masalah sertifikat/ssl
  if (s.contains('ssl') ||
      s.contains('certificate') ||
      s.contains('handshake')) {
    return 'Koneksi aman bermasalah. Coba ganti jaringan dan coba lagi.';
  }
  // server error
  if (s.contains('500') ||
      s.contains('502') ||
      s.contains('503') ||
      s.contains('504') ||
      s.contains('server')) {
    return 'Terjadi kesalahan pada server. Coba beberapa saat lagi.';
  }

  // fallback
  return 'Terjadi kesalahan. Coba beberapa saat lagi.';
}
