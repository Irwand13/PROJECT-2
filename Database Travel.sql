CREATE TABLE tb_customer
    (
     id_user       INTEGER          NOT NULL ,
     nama          VARCHAR2 (50)    NOT NULL ,
     jenis_kelamin VARCHAR2 (10)    NOT NULL ,
     alamat        VARCHAR2 (100)   NOT NULL ,
     no_telp       INTEGER          NOT NULL ,
     email         VARCHAR2 (30) ,
     agama         VARCHAR2 (15) ,
     tgl_lahir     DATE
    )
;

ALTER TABLE tb_customer
    ADD CONSTRAINT tb_customer_PK PRIMARY KEY ( id_user ) ;


CREATE TABLE tb_kendaraan
    (
     no_plat         VARCHAR2 (10)   NOT NULL ,
     jenis_kendaraan VARCHAR2 (20)   NOT NULL ,
     kapasitas       INTEGER         NOT NULL ,
     nama_sopir      VARCHAR2 (30) ,
     no_telp_sopir   INTEGER
    )
;

ALTER TABLE tb_kendaraan
    ADD CONSTRAINT tb_kendaraan_PK PRIMARY KEY ( no_plat ) ;


CREATE TABLE tb_terminal
    (
     id_terminal   INTEGER       NOT NULL ,
     nama_terminal VARCHAR2 (30) NOT NULL ,
     kota          VARCHAR2 (20) NOT NULL
    )
;

ALTER TABLE tb_terminal
    ADD CONSTRAINT tb_terminal_PK PRIMARY KEY ( id_terminal ) ;



CREATE TABLE tb_rute
    (
     id_rute     INTEGER      NOT NULL ,
     jarak       NUMBER (12,2) NOT NULL ,
     no_plat     VARCHAR2 (10) NOT NULL ,
     id_terminal INTEGER      NOT NULL
    )
;

ALTER TABLE tb_rute
    ADD CONSTRAINT tb_rute_PK PRIMARY KEY ( id_rute ) ;


CREATE TABLE tb_kursi
    (
     id_kursi INTEGER      NOT NULL ,
     no_kursi INTEGER      NOT NULL ,
     status   CHAR (1) ,
     no_plat  VARCHAR2 (10) NOT NULL
    )
;

ALTER TABLE tb_kursi
    ADD CONSTRAINT tb_kursi_PK PRIMARY KEY ( id_kursi ) ;



CREATE TABLE tb_jadwal
    (
     id_jadwal INTEGER       NOT NULL ,
     tanggal   DATE          NOT NULL ,
     jam       DATE          NOT NULL ,
     harga     NUMBER (15,2) NOT NULL ,
     kuota     INTEGER       NOT NULL ,
     no_plat   VARCHAR2 (10) NOT NULL
    )
;

ALTER TABLE tb_jadwal
    ADD CONSTRAINT tb_jadwal_PK PRIMARY KEY ( id_jadwal ) ;




CREATE TABLE tb_pembayaran
    (
     id_pembayaran INTEGER  NOT NULL ,
     metode        CHAR (1) NOT NULL ,
     status        CHAR (1) ,
     verifikasi    CHAR (1) ,
     id_pemesanan  INTEGER ,
     id_customer   INTEGER
    )
;
CREATE UNIQUE INDEX tb_pembayaran__IDX ON tb_pembayaran
    (
     id_pemesanan ASC ,
     id_customer  ASC
    )
;

ALTER TABLE tb_pembayaran
    ADD CONSTRAINT tb_pembayaran_PK PRIMARY KEY ( id_pembayaran ) ;




CREATE TABLE tb_pengembalian
    (
     id_pengembalian INTEGER  NOT NULL ,
     alasan          CLOB     NOT NULL ,
     status          CHAR (1) NOT NULL ,
     id_pemesanan    INTEGER ,
     id_customer     INTEGER
    )
;
CREATE UNIQUE INDEX tb_pengembalian__IDX ON tb_pengembalian
    (
     id_pemesanan ASC ,
     id_customer  ASC
    )
;

ALTER TABLE tb_pengembalian
    ADD CONSTRAINT tb_pengembalian_PK PRIMARY KEY ( id_pengembalian ) ;




CREATE TABLE tb_pemesanan
    (
     id_pemesanan    INTEGER       NOT NULL ,
     tgl_pesan       DATE          NOT NULL ,
     total_harga     NUMBER (15,2) NOT NULL ,
     status          CHAR (1) ,
     id_customer     INTEGER       NOT NULL ,
     id_pembayaran   INTEGER       NOT NULL ,
     id_pengembalian INTEGER       NOT NULL ,
     id_jadwal       INTEGER       NOT NULL
    )
;
CREATE UNIQUE INDEX tb_pemesanan__IDX ON tb_pemesanan
    (
     id_pembayaran ASC
    )
;
CREATE UNIQUE INDEX tb_pemesanan__IDXv1 ON tb_pemesanan
    (
     id_pengembalian ASC
    )
;

ALTER TABLE tb_pemesanan
    ADD CONSTRAINT tb_pemesanan_PK PRIMARY KEY ( id_pemesanan, id_customer ) ;



CREATE TABLE tb_detail_pemesanan
    (
     id_detail    INTEGER       NOT NULL ,
     harga        NUMBER (15,2) ,
     id_pemesanan INTEGER       NOT NULL ,
     id_customer  INTEGER       NOT NULL ,
     id_kursi     INTEGER       NOT NULL
    )
;

ALTER TABLE tb_detail_pemesanan
    ADD CONSTRAINT tb_detail_pemesanan_PK PRIMARY KEY ( id_detail ) ;




CREATE TABLE tb_ganti_jadwal
    (
     id_ganti    INTEGER       NOT NULL ,
     jadwal_lama VARCHAR2 (30) NOT NULL ,
     jadwal_baru VARCHAR2 (30) NOT NULL ,
     status      CHAR (1) ,
     id_pemesanan INTEGER      NOT NULL ,
     id_customer  INTEGER      NOT NULL
    )
;

ALTER TABLE tb_ganti_jadwal
    ADD CONSTRAINT tb_ganti_jadwal_PK PRIMARY KEY ( id_ganti ) ;




ALTER TABLE tb_rute
    ADD CONSTRAINT tb_rute_kendaraan_FK FOREIGN KEY
    (
     no_plat
    )
    REFERENCES tb_kendaraan
    (
     no_plat
    )
;

ALTER TABLE tb_rute
    ADD CONSTRAINT tb_rute_terminal_FK FOREIGN KEY
    (
     id_terminal
    )
    REFERENCES tb_terminal
    (
     id_terminal
    )
;

ALTER TABLE tb_kursi
    ADD CONSTRAINT tb_kursi_kendaraan_FK FOREIGN KEY
    (
     no_plat
    )
    REFERENCES tb_kendaraan
    (
     no_plat
    )
;

ALTER TABLE tb_jadwal
    ADD CONSTRAINT tb_jadwal_kendaraan_FK FOREIGN KEY
    (
     no_plat
    )
    REFERENCES tb_kendaraan
    (
     no_plat
    )
;

ALTER TABLE tb_pemesanan
    ADD CONSTRAINT tb_pemesanan_customer_FK FOREIGN KEY
    (
     id_customer
    )
    REFERENCES tb_customer
    (
     id_user
    )
;

ALTER TABLE tb_pemesanan
    ADD CONSTRAINT tb_pemesanan_jadwal_FK FOREIGN KEY
    (
     id_jadwal
    )
    REFERENCES tb_jadwal
    (
     id_jadwal
    )
;

ALTER TABLE tb_pemesanan
    ADD CONSTRAINT tb_pemesanan_bayar_FK FOREIGN KEY
    (
     id_pembayaran
    )
    REFERENCES tb_pembayaran
    (
     id_pembayaran
    )
;

ALTER TABLE tb_pemesanan
    ADD CONSTRAINT tb_pemesanan_kembali_FK FOREIGN KEY
    (
     id_pengembalian
    )
    REFERENCES tb_pengembalian
    (
     id_pengembalian
    )
;


ALTER TABLE tb_pembayaran
    ADD CONSTRAINT tb_bayar_pemesanan_FK FOREIGN KEY
    (
     id_pemesanan ,
     id_customer
    )
    REFERENCES tb_pemesanan
    (
     id_pemesanan ,
     id_customer
    )
;


ALTER TABLE tb_pengembalian
    ADD CONSTRAINT tb_kembali_pemesanan_FK FOREIGN KEY
    (
     id_pemesanan ,
     id_customer
    )
    REFERENCES tb_pemesanan
    (
     id_pemesanan ,
     id_customer
    )
;

ALTER TABLE tb_detail_pemesanan
    ADD CONSTRAINT tb_detail_kursi_FK FOREIGN KEY
    (
     id_kursi
    )
    REFERENCES tb_kursi
    (
     id_kursi
    )
;

ALTER TABLE tb_detail_pemesanan
    ADD CONSTRAINT tb_detail_pemesanan_FK FOREIGN KEY
    (
     id_pemesanan ,
     id_customer
    )
    REFERENCES tb_pemesanan
    (
     id_pemesanan ,
     id_customer
    )
;

ALTER TABLE tb_ganti_jadwal
    ADD CONSTRAINT tb_ganti_pemesanan_FK FOREIGN KEY
    (
     id_pemesanan ,
     id_customer
    )
    REFERENCES tb_pemesanan
    (
     id_pemesanan ,
     id_customer
    )
;



CREATE SEQUENCE tb_jadwal_id_seq
    START WITH 1
    NOCACHE
    ORDER ;

CREATE OR REPLACE TRIGGER tb_jadwal_id_trg
BEFORE INSERT ON tb_jadwal
FOR EACH ROW
WHEN (NEW.id_jadwal IS NULL)
BEGIN
    :NEW.id_jadwal := tb_jadwal_id_seq.NEXTVAL ;
END ;
/
​