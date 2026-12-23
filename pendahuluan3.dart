List<List<int>> buatMatrix(int a, int b) {
  return <List<int>>[
    <int>[8, 4],
    <int>[5, 6],
    <int>[9, 4],
  ];
}

// cetak matrix
void cetakMatriks(List<List<int>> matriks) {
  for (var baris in matriks) {
    print(baris.join(''));
  }
}

//transpose
List<List<int>> transposeMatriks(List<List<int>> matriks) {
  int baris = matriks.length;
  int kolom = matriks[0].length;
  List<List<int>> hasil = [];

  for (int j = 0; j < kolom; j++) {
    List<int> barisBaru = <int>[];
    for (int i = 0; i < baris; i++) {
      barisBaru.add(matriks[i][j]);
    }
    hasil.add(barisBaru);
  }

  return hasil;
}

void main() {
  int a = 3;
  int b = 2;

  print('Matriks A x B');
  print('A : $a');
  print('B : $b');

  List<List<int>> matriks = buatMatrix(a, b);
  print('Isi matriks: ');
  cetakMatriks(matriks);

  print('\n Hasil Transpose');

  List<List<int>> hasilTranspose = transposeMatriks(matriks);
  cetakMatriks(hasilTranspose);
}