# XeLaTeX; latexmk runs Biber when required by biblatex.
$pdf_mode = 5;

# TeX Live needs latexmk's aux-directory emulation. Use the original
# layout on older releases, including 4.73/4.74 with early SyncTeX handling.
if (defined $emulate_aux && $version_num !~ /^4\.7[34]/) {
    $aux_dir = 'build';
    $out_dir = '.';
    $emulate_aux = 1;

    # Each \include{chapter/...} writes its own auxiliary file.
    use File::Path qw(make_path);
    make_path("$aux_dir/chapter");
}
