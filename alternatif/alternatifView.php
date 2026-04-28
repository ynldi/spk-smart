<?php
// koneksi
include '../tools/connection.php';
// header
include '../blade/header.php';
?>

<div class="container">
    <div class="card">
        <div class="card-header bg-info">
            <?php include '../blade/namaProgram.php'; ?>
        </div>
        <!-- nav -->
        <?php include '../blade/nav.php' ?>
        <!-- body -->
        <div class="card-body">
            <div class="row">
                <div class="col-lg-1"></div>
                <div class="col-lg-10 shadow py-3">
                    <!-- judul -->
                    <p class="text-center fw-bold">Data Alternatif</p>
                    <hr>
                    <!-- tabel disini -->
                    <div class="row">
                        <div class="col-1"></div>
                        <div class="col-10">
                            <!-- button trigger modal tambah -->
                            <div class="d-grid gap-2 d-md-flex justify-content-md-end mb-1">
                                <button type="button" class="btn btn-outline-success" data-bs-toggle="modal" data-bs-target="#modalViewAll">
                                    View All Details
                                </button>
                                <button type="button" class="btn btn-outline-primary" data-bs-toggle="modal" data-bs-target="#modalAdd">
                                    Add
                                </button>
                            </div>
                            <table class="table table-striped table-bordered">
                                <thead>
                                    <tr class="table-info">
                                        <th>No</th>
                                        <th>Kode Alternatif</th>
                                        <th>Nama Alternatif</th>
                                        <th>Aksi</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <?php
                                    $data = $conn->query("SELECT * FROM ta_alternatif");
                                    $no = 1;
                                    while ($alternatif = $data->fetch_assoc()) { ?>
                                        <tr>
                                            <td><?= $no++; ?></td>
                                            <td><?= $alternatif['alternatif_kode'] ?></td>
                                            <td><?= $alternatif['alternatif_nama'] ?></td>
                                            <td>
                                                <a href="" class="btn btn-outline-info btn-sm" data-bs-toggle="modal" data-bs-target="#modalView<?= $alternatif['alternatif_id'] ?>">View</a>
                                                <a href="" class="btn btn-outline-warning btn-sm" data-bs-toggle="modal" data-bs-target="#modalEdit<?= $alternatif['alternatif_id'] ?>">Edit</a>
                                                <a href="alternatifDelete.php?id=<?= $alternatif['alternatif_id']; ?>" class="btn btn-outline-danger btn-sm" onclick="return confirm('Hapus data ini ?')">Delete</a>
                                            </td>
                                        </tr>
                                    <?php } ?>
                                </tbody>
                            </table>
                        </div>
                        <div class="col-1"></div>
                    </div>
                </div>
                <div class="col-lg-1"></div>
            </div>
        </div>
    </div>
</div>

<!-- Modal ADD -->
<div class="modal fade" id="modalAdd" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h1 class="modal-title fs-5" id="exampleModalLabel">Tambah Data Alternatif</h1>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <!-- Form disini -->
                <form method="post" action="alternatifAdd.php">
                    <div class="row mb-3">
                        <label for="altKode" class="col-sm-2 col-form-label">Kode</label>
                        <div class="col-sm-10">
                            <!-- buat kode alternatif -->
                            <?php
                            $data = $conn->query("SELECT * FROM ta_alternatif ORDER BY alternatif_id DESC LIMIT 1");
                            $total_row = mysqli_num_rows($data);
                            if ($total_row == 0) { ?>
                                <input type="text" class="form-control" id="altKode" name="altKode" value="<?= 'A001' ?>" required>
                            <?php } ?>

                            <?php while ($alternatif = $data->fetch_assoc()) { ?>
                                <?php
                                $row_terakhir = $alternatif['alternatif_id'];
                                if ($row_terakhir < 9) { ?>
                                    <input type="text" class="form-control" id="altKode" name="altKode" value="<?= 'A00' . ((int)$alternatif['alternatif_id'] + 1); ?>" required>
                                <?php } elseif ($row_terakhir >= 9) { ?>
                                    <input type="text" class="form-control" id="altKode" name="altKode" value="<?= 'A0' . ((int)$alternatif['alternatif_id'] + 1); ?>" required>
                            <?php }
                            } ?>
                        </div>
                    </div>
                    <div class="row mb-3">
                        <label for="altNama" class="col-sm-2 col-form-label">Nama</label>
                        <div class="col-sm-10">
                            <input type="text" class="form-control" id="altNama" name="altNama" required>
                        </div>
                    </div>
                    <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                        <button type="submit" class="btn btn-outline-primary" name="save">Save</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<!-- Modal View All Details -->
<div class="modal fade" id="modalViewAll" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-xl">
        <div class="modal-content">
            <div class="modal-header bg-success text-white">
                <h1 class="modal-title fs-5" id="exampleModalLabel">Detail Semua Alternatif</h1>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="table-responsive">
                    <table class="table table-bordered table-striped table-hover">
                        <thead class="table-success">
                            <tr>
                                <th class="text-center align-middle">Nama</th>
                                <?php
                                // Ambil semua kriteria untuk header
                                $kriteria_data = $conn->query("SELECT * FROM ta_kriteria ORDER BY kriteria_id");
                                $kriteria_list = [];
                                while($krit = $kriteria_data->fetch_assoc()) {
                                    $kriteria_list[] = $krit;
                                    echo '<th class="text-center align-middle">' . $krit['kriteria_nama'] . '</th>';
                                }
                                ?>
                            </tr>
                        </thead>
                        <tbody>
                            <?php
                            // Ambil semua alternatif
                            $alternatif_data = $conn->query("SELECT * FROM ta_alternatif ORDER BY alternatif_id");
                            while($alt = $alternatif_data->fetch_assoc()) {
                                echo '<tr>';
                                echo '<td><strong>' . $alt['alternatif_nama'] . '</strong></td>';
                                
                                // Loop setiap kriteria untuk alternatif ini
                                foreach($kriteria_list as $krit) {
                                    $alt_kode = $alt['alternatif_kode'];
                                    $krit_kode = $krit['kriteria_kode'];
                                    
                                    // Ambil nilai untuk kombinasi alternatif dan kriteria ini
                                    $nilai_query = $conn->query("SELECT tn.nilai_faktor, ts.subkriteria_keterangan 
                                                                 FROM tb_nilai tn
                                                                 LEFT JOIN ta_subkriteria ts ON tn.kriteria_kode = ts.kriteria_kode 
                                                                                              AND tn.nilai_faktor = ts.subkriteria_bobot
                                                                 WHERE tn.alternatif_kode = '$alt_kode' 
                                                                 AND tn.kriteria_kode = '$krit_kode'");
                                    
                                    if($nilai_query && mysqli_num_rows($nilai_query) > 0) {
                                        $nilai = $nilai_query->fetch_assoc();
                                        echo '<td>' . ($nilai['subkriteria_keterangan'] ? $nilai['subkriteria_keterangan'] : $nilai['nilai_faktor']) . '</td>';
                                    } else {
                                        echo '<td class="text-muted"><em>-</em></td>';
                                    }
                                }
                                
                                echo '</tr>';
                            }
                            ?>
                        </tbody>
                    </table>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Tutup</button>
            </div>
        </div>
    </div>
</div>

<!-- Modal View Detail -->
<?php
$data = $conn->query("SELECT * FROM ta_alternatif ORDER by alternatif_id");
while ($alternatif = mysqli_fetch_array($data)) { 
    // Ambil data nilai untuk alternatif ini dari tb_nilai
    $alt_kode = $alternatif['alternatif_kode'];
    $nilai_query = $conn->query("SELECT tn.*, tk.kriteria_nama, ts.subkriteria_keterangan, ts.subkriteria_bobot 
                                   FROM tb_nilai tn 
                                   LEFT JOIN ta_kriteria tk ON tn.kriteria_kode = tk.kriteria_kode
                                   LEFT JOIN ta_subkriteria ts ON tn.kriteria_kode = ts.kriteria_kode AND tn.nilai_faktor = ts.subkriteria_bobot
                                   WHERE tn.alternatif_kode = '$alt_kode'
                                   ORDER BY tk.kriteria_id");
?>
    <div class="modal fade" id="modalView<?= $alternatif['alternatif_id'] ?>" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header bg-info text-white">
                    <h1 class="modal-title fs-5" id="exampleModalLabel">Detail Data Alternatif</h1>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="card mb-3 border-info">
                        <div class="card-body">
                            <h5 class="card-title text-primary"><?= $alternatif['alternatif_nama'] ?></h5>
                            <p class="card-text"><strong>Kode:</strong> <span class="badge bg-info"><?= $alternatif['alternatif_kode'] ?></span></p>
                        </div>
                    </div>

                    <h6 class="mb-3"><strong>Informasi Kriteria:</strong></h6>
                    <table class="table table-bordered table-hover">
                        <thead class="table-info">
                            <tr>
                                <th width="5%">No</th>
                                <th width="35%">Kriteria</th>
                                <th>Nilai</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php 
                            $no = 1;
                            if(mysqli_num_rows($nilai_query) > 0) {
                                while($nilai = $nilai_query->fetch_assoc()) { ?>
                                    <tr>
                                        <td class="text-center"><?= $no++; ?></td>
                                        <td><strong><?= $nilai['kriteria_nama'] ?></strong></td>
                                        <td>
                                            <?= $nilai['subkriteria_keterangan'] ? $nilai['subkriteria_keterangan'] : 'Nilai: ' . $nilai['nilai_faktor'] ?>
                                            <span class="badge bg-secondary ms-2"><?= $nilai['nilai_faktor'] ?></span>
                                        </td>
                                    </tr>
                                <?php }
                            } else { ?>
                                <tr>
                                    <td colspan="3" class="text-center text-muted py-4">
                                        <i class="bi bi-info-circle"></i>
                                        <em>Belum ada data kriteria untuk alternatif ini</em>
                                    </td>
                                </tr>
                            <?php } ?>
                        </tbody>
                    </table>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Tutup</button>
                </div>
            </div>
        </div>
    </div>
<?php } ?>

<!-- Modal Edit -->
<?php
$data = $conn->query("SELECT * FROM ta_alternatif ORDER by alternatif_id");
while ($alternatif = mysqli_fetch_array($data)) { ?>
    <div class="modal fade" id="modalEdit<?= $alternatif['alternatif_id'] ?>" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h1 class="modal-title fs-5" id="exampleModalLabel">Edit Data Alternatif</h1>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <!-- Form disini -->
                    <form method="post" action="alternatifEdit.php">
                        <!-- input id -->
                        <input type="hidden" class="form-control" id="altId" name="altId" value="<?= $alternatif['alternatif_id'] ?>">
                        <div class="row mb-3">
                            <label for="altKode" class="col-sm-2 col-form-label">Kode</label>
                            <div class="col-sm-10">
                                <input type="text" class="form-control" id="altKode" name="altKode" value="<?= $alternatif['alternatif_kode'] ?>">
                            </div>
                        </div>
                        <div class="row mb-3">
                            <label for="altNama" class="col-sm-2 col-form-label">Nama</label>
                            <div class="col-sm-10">
                                <input type="text" class="form-control" id="altNama" name="altNama" required value="<?= $alternatif['alternatif_nama'] ?>">
                            </div>
                        </div>
                        <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                            <button type="submit" class="btn btn-outline-warning" name="update">Update</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
<?php } ?>

<!-- footer -->
<?php include '../blade/footer.php' ?>