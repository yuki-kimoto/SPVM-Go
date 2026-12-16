package SPVM::Go::Callback::Start;

1;

=encoding utf8

=head1 Name

SPVM::Go::Callback::Start - Callback for Go#start Method

=head1 Description

Go::Callback::Start interface in L<SPVM> defines the callback executed when starting the scheduler or transferring to the scheduler.

=head1 Usage

  my $start_cb = (Go::Callback::Start)method : int () {
    
    return 0;
  };

=head1 Interface Methods

=head2 Anon Method

C<required method : int ();>

Executes the start callback and returns an C<int> value. The returned C<int> value can be used freely by the user.

=head1 Copyright & License

Copyright (c) 2026 Yuki Kimoto

MIT License
