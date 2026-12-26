package CheckExpr;

use strict;
use warnings;
use utf8;


#sub check_conditional_expr;
sub create_postfix;
sub is_operator;
sub validate_operand;


our %precedence = (
        '~'  => 11, '!' => 11, '~&' => 11, '~|' => 11, '~^' => 11, '^~' => 11,
        'U+' => 11, 'U-' => 11, 'U&' => 11, 'U|' => 11, 'U^' => 11,
        '*'  => 10, '/' => 10, '%' => 10,
        '+'  => 9, '-'  => 9,
        '<<' => 8, '>>' => 8,
        '<'  => 7, '<=' => 7, '>' => 7, '>=' => 7,
        '==' => 6, '!=' => 6, '===' => 6, '!==' => 6,
        '&'  => 5,
        '^'  => 4,
        '|'  => 3,
        '&&' => 2,
        '||' => 1,
        '=' => 0, '+=' =>0, '-=' =>0,
        '?' => 0.5, '?:' => 0.5, ':' => 0.5, '+:' => -1, '-:' => -1,
    );
    # Associativity (default left)
    our %assoc = (
        '~'  => 'right',
        '!'  => 'right',
        '~&' => 'right',
        '~|' => 'right',
        '~^' => 'right',
        '^~' => 'right',
        'U+' => 'right',
        'U-' => 'right',
        'U&' => 'right',
        'U|' => 'right',
        'U^' => 'right',
        '?' => 'right', '?:' => 'right', ':' => 'right', '+:' => 'right', '-:' => 'right',
        '='  => 'right',
        '+=' => 'right',
        '-=' => 'right'
    );



sub create_postfix {
    my ($expr, $line_no) = @_;
    my $i;
    my $j;
    my @stack;
    my @output;
    # Operator precedence (higher number = higher precedence)

    if ($expr =~ /^\s*@\s*\(/ || $expr =~ /^\s*@\s*[a-zA-Z_]\w*/) {
        Diagnostics::report_diagnostic("Error", "ERR_UNSUPPORTED_CONTROL", "Intra-assignment event controls are not supported", $line_no);
    }
    
    if ($expr =~ /^\s*repeat\s*\(/) {
        Diagnostics::report_diagnostic("Error", "ERR_UNSUPPORTED_CONTROL", "Intra-assignment event controls are not supported", $line_no);
    }

    $expr =~ s/;//g;
    my @tokens = $expr =~ /([A-Za-z_]\w*|\d*\'[sS]?[bodhBODH][a-fA-F0-9xXzZ_\?]+|#\(\d+\)|#\d+|\d+|\*\*|<<<|>>>|===|!==|==|!=|<=|>=|=|<<|>>|\+:|\-:|\?|:|&&|\|\||~&|~\||~\^|\^~|[+\-*\/%<>&|^!~()?:{}\[\],])/g;
    my $stack_length=-1;
    my $prev_was_operand = 0;
    my $has_colon = (grep { $_ eq ':' } @tokens) ? 1 : 0;
    foreach $i (@tokens) {
        $i =~ s/[()]//g if $i =~ /^#\(\d+\)$/;
        if ($i =~ /^(?:\*\*|<<<|>>>)$/) {
            Diagnostics::report_diagnostic("Error", "ERR_UNSUPPORTED_OPERATOR", "Unsupported operator $i", $line_no);
            $prev_was_operand = 0;
        } elsif ($i eq '(' || $i eq '[') {
            push @stack,$i;
            $stack_length +=1;
            $prev_was_operand = 0;
        } elsif ($i eq '{') {
            if ($prev_was_operand) {
                push @stack, "आवृत्तिः";
                $stack_length +=1;
            }
            push @stack, "{1";
            $stack_length +=1;
            $prev_was_operand = 0;
        } elsif ($i eq ',') {
            $j = pop @stack;
            $stack_length -= 1;
            while (defined $j && $j !~ /^\{\d+$/) {
                push @output, $j;
                $j = pop @stack;
                $stack_length -= 1;
            }
            if (!defined $j) {
                Diagnostics::report_diagnostic("Error", "ERR_FATAL", "Error from create_postfix: Comma outside concatenation", $line_no);
            } elsif ($j =~ /^\{(\d+)$/) {
                my $n = $1 + 1;
                push @stack, "{$n";
                $stack_length += 1;
            }
            $prev_was_operand = 0;
        } elsif ($i eq ')' || $i eq ']' || $i eq '}') {
            my $match = $i eq ')' ? '(' : ($i eq ']' ? '[' : '{');
            $j = pop @stack;
            $stack_length -= 1;
            while (defined $j && ($match eq '{' ? ($j !~ /^\{\d+$/) : ($j ne $match))) {
                push @output,$j;
                if (!@stack) {
                    Diagnostics::report_diagnostic("Error", "ERR_FATAL", "Error from create_postfix: No start brackets found", $line_no);
                }
                $j = pop @stack;
                $stack_length -= 1;
            }
            if ($i eq ']') {
                push @output, "सूचकः";
            } elsif ($i eq '}') {
                if ($j =~ /^\{(\d+)$/) {
                    push @output, "शृङ्खला$1";
                }
                if ($stack_length >= 0 && $stack[$stack_length] eq "आवृत्तिः") {
                    push @output, pop @stack;
                    $stack_length -= 1;
                }
            }
            $prev_was_operand = 1;
        } elsif ($i eq ':' && do {
            my $found_q = 0;
            for (my $k = $stack_length; $k >= 0; $k--) {
                last if $stack[$k] eq '(' || $stack[$k] eq '[' || $stack[$k] =~ /^\{\d+$/;
                if ($stack[$k] eq '?') { $found_q = 1; last; }
            }
            $found_q;
        }) {
            while ($stack_length >= 0 && $stack[$stack_length] ne '?') {
                push @output, pop @stack;
                $stack_length -= 1;
            }
            $stack[$stack_length] = '?:';
            $prev_was_operand = 0;
        }  elsif (is_operator($i) && ($i ne '?' || $has_colon)) {
            if (!$prev_was_operand && $i =~ /^[+\-&|^]$/) {
                $i = "U$i";
            }
            while ($stack_length >= 0 && is_operator($stack[$stack_length])) {
                my $top = $stack[$stack_length];
                # Since all our binary operators are left associative except assignments, and unary are right.
                # If top has strictly greater precedence, pop.
                # If equal precedence, pop if left associative.
                my $assoc_i = exists $assoc{$i} ? $assoc{$i} : 'left';
                if ($precedence{$top} > $precedence{$i} || 
                   ($precedence{$top} == $precedence{$i} && $assoc_i eq 'left')) {
                    push @output, pop @stack;
                    $stack_length -= 1;
                } else {
                    last;
                }
            }
            push @stack, $i;
            $stack_length += 1;
            $prev_was_operand = 0;
        } else {
            my $tok = $i;
            if ($tok =~ /^\d*\'[sS]?[bodhBODH][a-fA-F0-9xXzZ_\?]+$/) {
                my ($bin_val, $signed_val) = ModulePort::convert_to_binary($tok, undef, $line_no);
                $tok = $bin_val if defined $bin_val;
            }
            push @output, $tok;
            $prev_was_operand = 1;
        }
    }
    while (@stack) {
        my $top = pop @stack;
        if ($top eq '(' || $top eq '[' || $top =~ /^\{\d+$/) {
            Diagnostics::report_diagnostic("Error", "ERR_FATAL", "Unmatched bracket in expression", $line_no);
        }
        push @output, $top;
    }
    return @output;
}

sub is_operator {
    my ($tok) = @_;
    return exists $precedence{$tok};
}
sub parse_system_task_args {
    my ($str) = @_;
    my @args;
    return @args unless defined $str && $str =~ /\S/;
    
    my $len = length($str);
    my $curr = "";
    my $in_quote = 0;
    my $depth_paren = 0;
    my $depth_bracket = 0;
    my $depth_brace = 0;
    
    for (my $i = 0; $i < $len; $i++) {
        my $ch = substr($str, $i, 1);
        if ($ch eq '"' && ($i == 0 || substr($str, $i - 1, 1) ne '\\')) {
            $in_quote = !$in_quote;
            $curr .= $ch;
        } elsif ($in_quote) {
            $curr .= $ch;
        } else {
            if ($ch eq '(') { $depth_paren++; $curr .= $ch; }
            elsif ($ch eq ')') { $depth_paren-- if $depth_paren > 0; $curr .= $ch; }
            elsif ($ch eq '[') { $depth_bracket++; $curr .= $ch; }
            elsif ($ch eq ']') { $depth_bracket-- if $depth_bracket > 0; $curr .= $ch; }
            elsif ($ch eq '{') { $depth_brace++; $curr .= $ch; }
            elsif ($ch eq '}') { $depth_brace-- if $depth_brace > 0; $curr .= $ch; }
            elsif ($ch eq ',' && $depth_paren == 0 && $depth_bracket == 0 && $depth_brace == 0) {
                $curr =~ s/^\s+//;
                $curr =~ s/\s+$//;
                push @args, $curr if length($curr) > 0;
                $curr = "";
            } else {
                $curr .= $ch;
            }
        }
    }
    $curr =~ s/^\s+//;
    $curr =~ s/\s+$//;
    push @args, $curr if length($curr) > 0;
    return @args;
}

sub split_ternary {
    my ($expr) = @_;
    return () unless defined $expr;
    $expr =~ s/^\s+|\s+$//g;
    $expr =~ s/;\s*$//;
    $expr =~ s/^\s+|\s+$//g;

    # Strip redundant balanced outer parentheses e.g. (cond ? a : b)
    while ($expr =~ /^\((.*)\)$/s) {
        my $inner = $1;
        my $depth = 0;
        my $balanced = 1;
        my $len = length($inner);
        for (my $k = 0; $k < $len; $k++) {
            my $ch = substr($inner, $k, 1);
            if ($ch eq '(') { $depth++; }
            elsif ($ch eq ')') {
                $depth--;
                if ($depth < 0) { $balanced = 0; last; }
            }
        }
        last unless $balanced && $depth == 0;
        $expr = $inner;
        $expr =~ s/^\s+|\s+$//g;
    }

    my $len = length($expr);
    my $paren = 0;
    my $bracket = 0;
    my $brace = 0;
    my $q_pos = -1;
    my $q_depth = 0;
    my $c_pos = -1;

    for (my $idx = 0; $idx < $len; $idx++) {
        my $ch = substr($expr, $idx, 1);
        if ($ch eq '"') {
            $idx++;
            while ($idx < $len) {
                my $sc = substr($expr, $idx, 1);
                if ($sc eq '\\') { $idx += 2; next; }
                last if $sc eq '"';
                $idx++;
            }
            next;
        }
        if (substr($expr, $idx) =~ /^(\d*\'[sS]?[bodhBODH][0-9a-fA-F_xXzZ\?]+)/) {
            $idx += length($1) - 1;
            next;
        }
        if ($ch eq '(') { $paren++; }
        elsif ($ch eq ')') { $paren-- if $paren > 0; }
        elsif ($ch eq '[') { $bracket++; }
        elsif ($ch eq ']') { $bracket-- if $bracket > 0; }
        elsif ($ch eq '{') { $brace++; }
        elsif ($ch eq '}') { $brace-- if $brace > 0; }
        elsif ($paren == 0 && $bracket == 0 && $brace == 0) {
            if ($ch eq '?') {
                $q_pos = $idx if $q_pos == -1;
                $q_depth++;
            } elsif ($ch eq ':' && $q_depth > 0) {
                $q_depth--;
                if ($q_depth == 0) {
                    $c_pos = $idx;
                    last;
                }
            }
        }
    }

    return () if $q_pos == -1 || $c_pos == -1;
    my $cond  = substr($expr, 0, $q_pos);
    my $t_val = substr($expr, $q_pos + 1, $c_pos - $q_pos - 1);
    my $f_val = substr($expr, $c_pos + 1);
    for ($cond, $t_val, $f_val) { s/^\s+|\s+$//g; }
    return ($cond, $t_val, $f_val);
}

sub emit_ternary_if_else {
    my ($parent_hash, $lhs, $op, $rhs, $line_no, $else_type, $if_idx_ref) = @_;
    my ($cond, $t_val, $f_val) = split_ternary($rhs);
    return 0 unless defined $cond;

    my $idx_ref = $if_idx_ref;
    if (!defined $idx_ref) {
        my $local_idx = 0;
        $idx_ref = \$local_idx;
    }

    my $emit_branch_body;
    $emit_branch_body = sub {
        my ($branch_hash, $expr_rhs) = @_;
        if (split_ternary($expr_rhs)) {
            my $nested_idx = 0;
            emit_ternary_if_else($branch_hash, $lhs, $op, $expr_rhs, $line_no, $else_type, \$nested_idx);
        } else {
            my @postfix = create_postfix("$lhs $op $expr_rhs", $line_no);
            my $stt = $VerilogParser::statement_line . "_वाक्यम्";
            $VerilogParser::statement_line++;
            $branch_hash->{$stt} //= {};
            $branch_hash->{$stt}->{"प्रकारः"} = "वाक्यम्";
            $branch_hash->{$stt}->{"वाक्यम्"} = join(" ", @postfix);
            $branch_hash->{$stt}->{"क्रमः"}   = $VerilogParser::statement_order++;
        }
    };

    my @cond_postfix = create_postfix($cond, $line_no);
    my $if_key = "यद्यङ्गम्_" . $$idx_ref;
    $$idx_ref++;
    $parent_hash->{$if_key} //= {};
    my $if_hash = $parent_hash->{$if_key};
    $if_hash->{"प्रकारः"} = "यद्यङ्गम्";
    $if_hash->{"शर्तिः"}  = join(" ", @cond_postfix);
    $if_hash->{"क्रमः"}   = $VerilogParser::statement_order++;
    $emit_branch_body->($if_hash, $t_val);

    my $cur_false = $f_val;
    while (1) {
        my ($nc, $nt, $nf) = split_ternary($cur_false);
        if (defined $nc) {
            my @nc_postfix = create_postfix($nc, $line_no);
            my $elif_key = "अन्यथायद्यङ्गम्_" . $$idx_ref;
            $$idx_ref++;
            $if_hash->{$elif_key} //= {};
            my $elif_hash = $if_hash->{$elif_key};
            $elif_hash->{"प्रकारः"} = "अन्यथायद्यङ्गम्";
            $elif_hash->{"शर्तिः"}  = join(" ", @nc_postfix);
            $elif_hash->{"क्रमः"}   = $VerilogParser::statement_order++;
            $emit_branch_body->($elif_hash, $nt);
            $cur_false = $nf;
        } else {
            my $else_key = "अन्यथाङ्गम्_" . $$idx_ref;
            $$idx_ref++;
            $if_hash->{$else_key} //= {};
            my $else_hash = $if_hash->{$else_key};
            $else_hash->{"प्रकारः"} = $else_type;
            $else_hash->{"क्रमः"}   = $VerilogParser::statement_order++;
            $emit_branch_body->($else_hash, $cur_false);
            last;
        }
    }
    return 1;
}

sub emit_procedural_assignment {
    my ($json_var, $line1, $lhs, $op, $rhs, $line_no, $else_type, $if_idx_ref, $inc_stmt_line) = @_;
    $inc_stmt_line = 1 unless defined $inc_stmt_line;
    if ($rhs !~ /^\s*#/ && split_ternary($rhs)) {
        emit_ternary_if_else($json_var, $lhs, $op, $rhs, $line_no, $else_type, $if_idx_ref);
    } else {
        my @statement_temp = create_postfix($line1, $line_no);
        my $statement = join(" ", @statement_temp);
        my $stt = ${VerilogParser::statement_line} . "_वाक्यम्";
        $json_var->{$stt} //= {};
        $json_var->{$stt}->{"प्रकारः"} = "वाक्यम्";
        $json_var->{$stt}->{"वाक्यम्"} = $statement;
        $json_var->{$stt}->{"क्रमः"} = $VerilogParser::statement_order;
        $VerilogParser::statement_order++;
        $VerilogParser::statement_line++ if $inc_stmt_line;
    }
}

1;
