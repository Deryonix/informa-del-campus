import '../entities/kategori.dart';
import '../entities/lokasi.dart';

typedef KategoriList = List<KategoriEntity>;
typedef LokasiList = List<LokasiEntity>;

abstract class MasterDataRepository {
  Future<KategoriList> getKategori();
  Future<LokasiList> getLokasi();
}
