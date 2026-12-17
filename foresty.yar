rule Foresty_MalMain_ELF : foresty
{
    meta:
        description = "Kombinasi empat indikator sampel ELF di Gambar 2"
        scope = "VM Linux, eksperimen komparatif RQ1 dan RQ2"
        version = "1.0"
    strings:
        $elf = { 7F 45 4C 46 }
        $msg = "open /bin/bash" ascii
        $api = "fexecve" ascii
        $mem = "memfd_create" ascii
    condition:
        all of them
}
