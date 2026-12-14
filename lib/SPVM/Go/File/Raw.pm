package SPVM::Go::File::Raw;



1;

=encoding utf8

=head1 Name

SPVM::Go::File::Raw - Raw File Descriptor Wrapper

=head1 Description

L<Go::File::Raw|SPVM::Go::File::Raw> class in L<SPVM> represents a raw operating system file descriptor.

=head1 Super Class

L<Go::File|SPVM::Go::File>

=head1 Usage

  use Go::File;
  
  my $file = Go::File->new_file($fd);

=head1 Details

L<Go::File::Raw|SPVM::Go::File::Raw> wraps existing file descriptors such as standard input, output, and error without libuv stream handles.

=head1 See Also

=over 2

=item * L<Go::File|SPVM::Go::File>

=item * L<Go::Cmd|SPVM::Go::Cmd>

=back

=head1 Repository

L<SPVM::Go - Github|https://github.com/yuki-kimoto/SPVM-Go>

=head1 Author

Yuki Kimoto C<kimoto.yuki@gmail.com>

=head1 Copyright & License

Copyright (c) 2026 Yuki Kimoto

MIT License

=cut
