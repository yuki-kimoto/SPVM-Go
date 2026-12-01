package SPVM::Go::Context::Error;

1;

=encoding utf8

=head1 Name

Go::Context::Error in L<SPVM> - Base Class for Context Errors

=head1 Description

L<Go::Context::Error|SPVM::Go::Context::Error> class in L<SPVM> is a base class for errors related to L<Go::Context|SPVM::Go::Context>.

=head1 Usage

  use Go::Context::Error;

=head1 Details

This class serves as a base error class for context error conditions such as cancellation and deadline expiration.

=head1 Well Known Child Classes

=over 2

=item * L<Go::Context::Error::Canceled|SPVM::Go::Context::Error::Canceled>

=item * L<Go::Context::Error::DeadlineExceeded|SPVM::Go::Context::Error::DeadlineExceeded>

=back

=head1 See Also

=over 2

=item * L<Go::Context|SPVM::Go::Context>

=item * L<Go|SPVM::Go>

=back

=head1 Copyright & License

Copyright (c) 2026 Yuki Kimoto

MIT License
