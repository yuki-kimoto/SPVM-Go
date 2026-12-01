package SPVM::Go::Context::Error::DeadlineExceeded;

1;

=encoding utf8

=head1 Name

Go::Context::Error::DeadlineExceeded in L<SPVM> - Context Deadline Exceeded Error

=head1 Description

L<Go::Context::Error::DeadlineExceeded|SPVM::Go::Context::Error::DeadlineExceeded> class in L<SPVM> represents an error indicating that a context deadline was exceeded.

=head1 Usage

  use Go::Context::Error::DeadlineExceeded;

=head1 Details

This class extends L<Go::Context::Error|SPVM::Go::Context::Error> and is used when a context operation times out or exceeds its deadline.

=head1 Super Class

L<Go::Context::Error|SPVM::Go::Context::Error>

=head1 See Also

=over 2

=item * L<Go::Context|SPVM::Go::Context>

=item * L<Go::Context::Error::Canceled|SPVM::Go::Context::Error::Canceled>

=item * L<Go|SPVM::Go>

=back

=head1 Copyright & License

Copyright (c) 2026 Yuki Kimoto

MIT License
