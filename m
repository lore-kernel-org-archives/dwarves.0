Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905179;
	b=Oe2Iqbag8FfinntV26/gqrd5suGymU5Fs8PXkTnAPJ8XiPZVepwfka74jiUswIP0pngF
	 Ozg9dGDkCt9Cmzr0uXaLc0RkDBpOaMYV0qjdOXRJBfDbclXis//6cYL5uFTcEkMVV6Fxj
	 mqn8PRe8Wgwn/7TcMz6pFOvHN2c0yfhDBmeO/ILnEspfGzAjL0tZDodTTNXqhdT4iQwb5
	 p9ScRSYXf/CYqVn87n4afpdBU67/vgWRnWTU0QbYvDFOh1vkPZwjqlcTuYuy7D1m/XWuQ
	 wytbJMTtBdCRG1p5d+VUqcqowrtqi6srhowvr7tz5CGciFs6hASsv4BhatIRTEF67Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905179;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NjsuFAF5uhu1hVbZl+/e/IWvSA1X26U50CTZQBXxhNM=;
	b=vPO80iju3V+BRbGfirlWm7KZrXVI8ok0GtXM7R/j/gl4MJe7x7ggBkPbQL/WPNBeNFnJ
	 3bYeu0xor8+FN29o2IdsqM7NORFOe/r40/Si34PqbmAbR9jSYU1NdglDhy/8SHgdR4C+X
	 w8ITdxYwuXH22e8FFmO2wM6llqMXMt6LQlazi0PEfoJuU06oSVQnxXVyp69migI4C6MwG
	 jTMaVnwZHpvF/oZRtPVpEqNUbLQa7BAcwPk6TlGaXVuH0enQhXOGai+K9DI1X8FqptOEl
	 ftOpe6uNHEl5tbzhwNrewA0xDrqxKjpTNx/uCJOFEQP0C8YpLHakoEHXOpm5COEIDVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmZQ+d7U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF0CD606A329;
	Thu, 10 Dec 2026 12:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmZQ+d7U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C26B21F00A04;
	Thu, 10 Dec 2026 12:19:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905179;
	bh=NjsuFAF5uhu1hVbZl+/e/IWvSA1X26U50CTZQBXxhNM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GmZQ+d7U9HDe0nATHgs2ejsA3/z/6x9cBE4GxFzqvMsZ0pNl32vB/QiiwlAKkr/QZ
	 JsM7BHK02rrIe9UTFB8vS0BOSuzqHmw3u6U/AjV2xxYFy2LOoP14dW6Teec0rEo8hl
	 oUiUATvIEtuPerFpDNFOaxlnuGjQz+3C0n0yJtZsfmeB6zOyssf/CmIcOJg5brN+QP
	 Ys88qTDsak/0wT7wr1Y3EAxnU+rjNCy72Z6NABo+WE/uWAmzTvLv/yE61XuQAA5VBI
	 AVo/mHLutA7cLRB81u3BmOGRawqehgq9/lbZfU9aWEpFgU6Sny4tYKh41wCwMj85zc
	 UKuWCPNm78fKg==
From: Alan Maguire <almagui@kernel.org>
To: acme@kernel.org,
	ast@kernel.org,
	andrii@kernel.org,
	eddyz87@gmail.com,
	jolsa@kernel.org
Cc: qmo@kernel.org,
	dwarves@vger.kernel.org,
	daniel@iogearbox.net,
	ihor.solodrai@linux.dev,
	yonghong.song@linux.dev,
	song@kernel.org,
	bpf@vger.kernel.org,
	Alan Maguire <almagui@kernel.org>
Subject: [PATCH dwarves 8/9] tests: Check the accuracy of inline site parameter locations
Date: Thu, 10 Dec 2026 12:19:06 +0000
Message-ID: <20261210121908.2046792-9-almagui@kernel.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210121908.2046792-1-almagui@kernel.org>
References: <20261210121908.2046792-1-almagui@kernel.org>
X-Mailing-List: dwarves@vger.kernel.org
List-Id: <dwarves.vger.kernel.org>
List-Post: <mailto:dwarves@vger.kernel.org>
List-Help: <mailto:dwarves+help@vger.kernel.org>
List-Subscribe: <mailto:dwarves+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dwarves+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dwarves+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Generate a program with 144 inline sites whose arguments are known in
advance: values loaded before the site or before a call ahead of it,
parameters of the calling function, constants, pointers to globals and
to locals, structs passed by value, values reached through pointers to
pointers, and values of a global, of various integer types.  Some
inlines call a function before using their parameters, some parameters
are never used, and of some structs only one member is.

Build it with gcc and, if available, clang, with and without frame
pointers, and as a PIE.  Encode its inline BTF and stop at each site
address that pfunct reports with gdb, read every location the BTF
claims from the registers and memory, without gdb using the DWARF, and
compare the value with the known argument.  A parameter may be
unavailable, but one that is located must hold its value; the test also
fails if inline sites largely go missing, or if most parameters have no
location where the compiler gives DW_AT_entry_pc.  Without it, as with
clang, the site is the lowest address of the inline, where most
arguments are often not set up yet: for aarch64, clang 18 locates only
102 of the 320 parameters of the first 128 sites there.

The program has 128K of padding ahead of its inlines, so that the sites
of the PIE lie beyond the load bias dwfl gives it, as in an arm64
vmlinux; gdb adds the bias it loads the PIE with to the sites and to
address locations.  At each site the test also checks, with the DWARF
this time, that gdb places it inside its inline, or just ahead of the
inline's code in the same function, as for an inline GCC enters at an
empty range, which gdb before 18 leaves out of the inline.  A site at a
wrong address then fails even where values happen to match.

Of the first 128 sites, before this series, 102 of the 284 parameters
GCC locates fail: 40 are frame base locations, 49 have wrong values,
read at the lowest address of the inline rather than where it is
entered, from entry values or one load short, and 13 are structs located
where only part of them is.  Built as a PIE, 244 fail, 198 of them at
sites encoded 0x10000 short of the inline, which are never reached.
Without the previous fix, 17 GCC and 18 clang parameters still fail:
structs located by a register holding part of them, with GCC values one
load short, and with clang 6 ints encoded as loads from the registers
holding them.  For aarch64 without frame pointers, clang 18 also locates
a struct in a stack slot that is only written after the lowest address
of the inline.

The last 16 sites pass values of a global that they never use, which
GCC describes as stored at the global's address (DW_OP_addr).  Without
the previous fix, all 40 of their parameters are encoded as that
address rather than the value.

The test skips without gdb Python support and on architectures other
than x86_64 and aarch64.

Assisted-by: LLM
Signed-off-by: Alan Maguire <almagui@kernel.org>
---
 tests/btf_inline_accuracy.sh | 598 +++++++++++++++++++++++++++++++++++
 1 file changed, 598 insertions(+)
 create mode 100755 tests/btf_inline_accuracy.sh

diff --git a/tests/btf_inline_accuracy.sh b/tests/btf_inline_accuracy.sh
new file mode 100755
index 0000000..d8d3669
--- /dev/null
+++ b/tests/btf_inline_accuracy.sh
@@ -0,0 +1,598 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Check that inline site parameter locations in BTF are accurate: generate a
+# program with many inline sites whose argument values are known in advance,
+# then stop at each site address with gdb, read every location the BTF claims
+# from the raw registers and memory (gdb's own use of DWARF plays no part),
+# and compare the result with the known value.
+#
+# A location that cannot be described must be encoded as unavailable; one that
+# is encoded must hold the argument value when a probe fires at the site.
+
+script_dir=$(dirname "$0")
+source "$script_dir/test_lib.sh"
+
+outdir=$(make_tmpdir)
+trap cleanup EXIT
+
+title_log "Accuracy of inline site parameter locations."
+
+case $(uname -m) in
+x86_64|aarch64) ;;
+*)
+	info_log "skip: register names are only mapped for x86_64 and aarch64"
+	test_skip
+	;;
+esac
+
+if ! gdb -batch -nx -ex 'python print("ok")' 2>/dev/null | grep -qx ok; then
+	info_log "skip: gdb with Python support not available"
+	test_skip
+fi
+
+if ! pahole --supported_btf_features | tr ',' '\n' | grep -Fxq inline; then
+	info_log "skip: pahole was built without BTF location support"
+	test_skip
+fi
+
+# 16 rounds of the 8 patterns below, then 16 sites of pattern 8.
+nr_sites=144
+
+types=("long" "int" "short" "signed char"
+       "unsigned long" "unsigned int" "unsigned short" "unsigned char")
+sizes=(8 4 2 1 8 4 2 1)
+
+src=${outdir}/btf_inline_accuracy.c
+expect=${outdir}/expect
+vals=${outdir}/vals
+
+# A distinct, deterministic 64-bit value for argument word $1.
+arg_value()
+{
+	printf '%016x' $(( ($1 + 1) * 0x9e3779b97f4a7c15 ^ ($1 << 17) ))
+}
+
+# Print "$1"0, "$1"1, ... "$1"($2 - 1), separated by commas.
+arg_names()
+{
+	local n
+
+	for ((n = 0; n < $2; n++)); do
+		((n)) && printf ', '
+		printf '%s%d' "$1" "$n"
+	done
+}
+
+# Generate the program and, in $expect, one line per inline site parameter:
+#   <function> <param index> <kind> <size> <word> [<word>]
+# with the expected value as 64-bit hex words:
+#   val:  the parameter value, of which the low <size> bytes are compared
+#   ptr:  the long the parameter points to
+#   pair: a 16-byte struct, its two words
+# Argument passing varies with the site number:
+#   0: values loaded from a volatile array in the calling function
+#   1: values loaded, then an opaque call, then the inline
+#   2: values that are parameters of the calling function, after a call
+#   3: constants
+#   4: pointers to globals
+#   5: pointers to locals of the calling function, after a call
+#   6: structs passed by value
+#   7: values reached through pointers to pointers passed to the calling
+#      function; unused, they are only described as stored in memory there
+#   8: values of a global, unused, so only described as stored at its
+#      address (DW_OP_addr), which is not the value
+# Every other group of sites calls a function before using its parameters, some
+# parameters are never used, and of some structs only a member is, so the
+# compiler is free to describe them with whatever it has left.
+generate()
+{
+	local i j n k=0 pat round nparams t ty val val2 uses decl args locals params margs
+	local main_calls=
+	local -a argv
+
+	cat > "$src" <<-'EOF'
+	#define AI static inline __attribute__((always_inline))
+	#define NI __attribute__((noinline))
+	#define USE(x) __asm__ volatile("" : : "g"(x))
+	struct pr { long a, b; };
+	struct pi { int a, b; };
+	volatile long hits;
+	NI long step(long n) { __asm__ volatile("" : "+r"(n)); return n + 1; }
+	NI void clobber(void) { __asm__ volatile("" : : : "memory"); }
+	/*
+	 * 128K at the start of .text, so that the inline sites of a PIE lie
+	 * beyond the load bias dwfl gives it, as in an arm64 vmlinux.
+	 */
+	__attribute__((section(".text.unlikely"), used))
+	void pad(void) { __asm__ volatile(".skip 0x20000"); }
+	EOF
+	: > "$expect"
+	: > "$vals"
+
+	for ((i = 0; i < nr_sites; i++)); do
+		# Vary the parameter count, types, uses and inline body
+		# independently of the pattern over its rounds of sites.
+		if ((i < 128)); then
+			pat=$((i % 8))
+			round=$((i / 8))
+		else
+			pat=8
+			round=$((i - 128))
+		fi
+		nparams=$((round % 4 + 1))
+		decl= args= locals= params= uses= margs=
+		argv=()
+		for ((j = 0; j < nparams; j++)); do
+			val=$(arg_value $k)
+			case $pat in
+			3)
+				t=$(((round * 3 + j * 5) % 8))
+				ty=${types[t]}
+				# small constants, negative ones for signed types
+				val=$(( (k * 37) % 200 - (t < 4 ? 100 : 0) ))
+				argv+=("($ty)$val")
+				printf -v val '%016x' "$val"
+				echo "f_$i $j val ${sizes[t]} $val" >> "$expect"
+				;;
+			4)
+				ty="long *"
+				argv+=("(long *)&tgt[$k]")
+				echo "f_$i $j ptr 8 $val" >> "$expect"
+				;;
+			5)
+				ty="long *"
+				locals+="	long l$j = (long)vals[$k];"$'\n'
+				locals+="	__asm__ volatile(\"\" : \"+m\"(l$j));"$'\n'
+				argv+=("&l$j")
+				echo "f_$i $j ptr 8 $val" >> "$expect"
+				;;
+			6)
+				echo "0x${val}UL," >> "$vals"
+				k=$((k + 1))
+				val2=$(arg_value $k)
+				if ((j % 2)); then
+					ty="struct pi"
+					argv+=("(struct pi){ (int)vals[$((k - 1))], (int)vals[$k] }")
+					echo "f_$i $j val 8 ${val2:8}${val:8}" >> "$expect"
+				else
+					ty="struct pr"
+					argv+=("(struct pr){ (long)vals[$((k - 1))], (long)vals[$k] }")
+					echo "f_$i $j pair 16 $val $val2" >> "$expect"
+				fi
+				val=$val2
+				;;
+			8)
+				t=$(((round * 3 + j * 5) % 8))
+				ty=${types[t]}
+				argv+=("($ty)tgt[$k]")
+				echo "f_$i $j val ${sizes[t]} $val" >> "$expect"
+				;;
+			7)
+				t=$(((round * 3 + j * 5) % 8))
+				ty=${types[t]}
+				argv+=("($ty)**pp$j")
+				margs+="${margs:+, }&tgtp[$k]"
+				echo "f_$i $j val ${sizes[t]} $val" >> "$expect"
+				;;
+			*)
+				t=$(((round * 4 + j * 5 + pat) % 9))
+				if ((t == 8)); then
+					ty="long *"
+					argv+=("(long *)&tgt[$k]")
+					echo "f_$i $j ptr 8 $val" >> "$expect"
+				else
+					ty=${types[t]}
+					argv+=("($ty)vals[$k]")
+					echo "f_$i $j val ${sizes[t]} $val" >> "$expect"
+				fi
+				;;
+			esac
+			echo "0x${val}UL," >> "$vals"
+			k=$((k + 1))
+			args+="${args:+, }${argv[j]}"
+			decl+="${decl:+, }$ty p$j"
+			if ((pat == 7)); then
+				params+="${params:+, }long **pp$j"
+			else
+				params+="${params:+, }$ty a$j"
+			fi
+			((pat == 8)) && continue
+			case $(((round * 3 + round / 4 + j) % 4)) in
+			2)
+				# of a struct, use one member only
+				[[ $ty == struct* ]] && uses+="	USE(p$j.b);"$'\n' ||
+							uses+="	USE(p$j);"$'\n'
+				;;
+			3)
+				;;
+			*)
+				uses+="	USE(p$j);"$'\n'
+				;;
+			esac
+		done
+
+		{
+			echo "AI void f_$i($decl)"
+			echo "{"
+			if (((round / 4) % 2)); then
+				echo "	hits += step($i);"
+			else
+				echo "	hits++;"
+			fi
+			printf '%s' "$uses"
+			echo "}"
+		} >> "${outdir}/funcs"
+
+		{
+			case $pat in
+			1)
+				echo "NI void d_$i(void)"
+				echo "{"
+				for ((n = 0; n < nparams; n++)); do
+					echo "	__typeof__(${argv[n]}) x$n = ${argv[n]};"
+				done
+				echo "	clobber();"
+				echo "	f_$i($(arg_names x $nparams));"
+				echo "}"
+				;;
+			2)
+				echo "NI void d_$i($params)"
+				echo "{"
+				echo "	clobber();"
+				echo "	f_$i($(arg_names a $nparams));"
+				echo "}"
+				;;
+			7)
+				echo "NI void d_$i($params)"
+				echo "{"
+				echo "	f_$i($args);"
+				echo "}"
+				;;
+			5)
+				echo "NI void d_$i(void)"
+				echo "{"
+				printf '%s' "$locals"
+				echo "	clobber();"
+				echo "	f_$i($args);"
+				echo "}"
+				;;
+			*)
+				echo "NI void d_$i(void)"
+				echo "{"
+				echo "	f_$i($args);"
+				echo "}"
+				;;
+			esac
+		} >> "${outdir}/drivers"
+		if ((pat == 2)); then
+			main_calls+="	d_$i($args);"$'\n'
+		elif ((pat == 7)); then
+			main_calls+="	d_$i($margs);"$'\n'
+		else
+			main_calls+="	d_$i();"$'\n'
+		fi
+	done
+
+	{
+		echo "volatile unsigned long vals[] = {"
+		cat "$vals"
+		echo "};"
+		echo "long tgt[] = {"
+		cat "$vals"
+		echo "};"
+		echo "long *tgtp[] = {"
+		for ((n = 0; n < k; n++)); do
+			echo "&tgt[$n],"
+		done
+		echo "};"
+		cat "${outdir}/funcs" "${outdir}/drivers"
+		echo "int main(void)"
+		echo "{"
+		printf '%s' "$main_calls"
+		echo "	return 0;"
+		echo "}"
+	} >> "$src"
+}
+
+# Turn the register names pfunct prints into gdb convenience variables.
+gdb_regs()
+{
+	sed 's/%\{0,1\}\<\([a-z][a-z0-9]*\)\>/$\1/g' <<<"$1"
+}
+
+# Print the gdb expressions for the words of a parameter of kind $2 at the
+# location $1 printed by pfunct, one per line, or fail when the location
+# cannot hold such a parameter.
+gdb_exprs()
+{
+	local loc=$1 kind=$2 value
+
+	case "$loc" in
+	"addr "*)
+		value="(${loc#addr } + \$bias)"
+		;;
+	\*\(*\))
+		value=${loc#\*(}
+		value="*(unsigned long *)($(gdb_regs "${value%)}"))"
+		;;
+	*", "*)
+		[[ $kind == pair ]] || return 1
+		gdb_regs "${loc%%, *}"
+		gdb_regs "${loc#*, }"
+		return 0
+		;;
+	unavailable|"const "*|*fbreg*)
+		return 1
+		;;
+	*)
+		value="($(gdb_regs "$loc"))"
+		;;
+	esac
+
+	case $kind in
+	val)
+		echo "$value"
+		;;
+	ptr)
+		echo "*(unsigned long *)($value)"
+		;;
+	pair)
+		# Only memory holds a 16-byte value at a single location.
+		[[ $loc == \** ]] || return 1
+		echo "$value"
+		echo "*(unsigned long *)(&$value + 1)"
+		;;
+	esac
+}
+
+# Compare the low $3 bytes of the hex values $1 and $2.
+same_value()
+{
+	local mask=-1
+
+	(($3 < 8)) && mask=$(( (1 << ($3 * 8)) - 1 ))
+	(( (0x$1 & mask) == (0x$2 & mask) ))
+}
+
+nr_checked=0
+
+run_accuracy_test()
+{
+	local mode=$1 obj btf sites gdbpy results line addr fn j loc kind size main
+	local expr w word actual nr_found=0 nr_params=0 nr_located=0 nr_bad=0
+	local -a words
+	local -A site_of loc_of kind_of
+
+	shift
+	obj=${outdir}/btf_inline_accuracy-${mode}
+	btf=${obj}.btf
+	sites=${obj}.sites
+	gdbpy=${obj}.py
+	results=${obj}.out
+
+	if ! $CC -g -O2 -w "$@" -o "$obj" "$src"; then
+		error_log "FAIL: Could not compile $src with $CC $*"
+		test_fail
+	fi
+
+	if ! pahole --btf_features=default,inline --btf_encode_detached="$btf" "$obj"; then
+		error_log "FAIL: Could not encode inline BTF for $obj"
+		test_fail
+	fi
+
+	pfunct --inline_sites --elf "$obj" "$btf" 2>/dev/null | grep ' f_[0-9]*(' > "$sites"
+	# The link-time address of main, to find where a PIE is loaded.
+	main=$(nm "$obj" | awk '$3 == "main" { print "0x" $1 }')
+
+	while read -r fn j kind size words; do
+		kind_of[$fn.$j]=$kind
+	done < "$expect"
+
+	# gdb stops at each site address BTF gives, moved to where the program
+	# is loaded, and reads the claimed locations from the registers and
+	# memory, without using DWARF.  It only uses DWARF to check that the
+	# site is inside the inline: a site encoded at a wrong address would
+	# read other values, or none.  A read that fails is reported, not
+	# fatal, so later sites are still checked.
+	cat > "$gdbpy" <<-'EOF'
+	import gdb
+
+	def functions_at(pc):
+	    names = []
+	    try:
+	        b = gdb.block_for_pc(pc)
+	    except RuntimeError:
+	        b = None
+	    while b is not None:
+	        if b.function is not None:
+	            names.append(b.function.name)
+	        b = b.superblock
+	    return names
+
+	class Site(gdb.Breakpoint):
+	    def __init__(self, addr, fn, params):
+	        super().__init__("*%#x" % (int(addr, 16) + bias), internal=True)
+	        self.fn, self.params = fn, params
+
+	    def stop(self):
+	        print("S", self.fn)
+	        pc = int(gdb.parse_and_eval("$pc"))
+	        names = functions_at(pc)
+	        # GCC can enter an inline at an empty range between instructions
+	        # of its caller, which gdb before 18 leaves out of the inline:
+	        # then the inline follows the site in the same function.
+	        for a in range(pc + 1, pc + 64):
+	            if self.fn in names:
+	                break
+	            later = functions_at(a)
+	            if not later or not names or later[-1] != names[-1]:
+	                break
+	            if self.fn in later:
+	                names.append(self.fn)
+	        print("B %s %s" % (self.fn, ",".join(names) or "-"))
+	        for j, exprs in self.params:
+	            for w, expr in enumerate(exprs):
+	                try:
+	                    v = gdb.parse_and_eval("(unsigned long)(%s)" % expr)
+	                    print("V %s %d %d %016x" % (self.fn, j, w, int(v) & (2**64 - 1)))
+	                except gdb.error as e:
+	                    print("E %s %d %s" % (self.fn, j, e))
+	        return False
+
+	sites = [
+	EOF
+
+	while read -r line; do
+		addr=${line%% *}
+		fn=${line#*] }
+		fn=${fn%%(*}
+		if [[ -n "${site_of[$fn]}" ]]; then
+			error_log "FAIL: $mode: more than one inline site for $fn()"
+			test_fail
+		fi
+		site_of[$fn]=$addr
+		nr_found=$((nr_found + 1))
+		echo "    (\"$addr\", \"$fn\", [" >> "$gdbpy"
+		# The first bracketed field is the containing function and
+		# section; the others are the parameter locations, in order.
+		j=-1
+		while read -r loc; do
+			if ((j >= 0)); then
+				loc_of[$fn.$j]=$loc
+				if expr=$(gdb_exprs "$loc" "${kind_of[$fn.$j]}"); then
+					echo "        ($j, [" >> "$gdbpy"
+					while read -r w; do
+						echo "            \"$w\"," >> "$gdbpy"
+					done <<<"$expr"
+					echo "        ])," >> "$gdbpy"
+				fi
+			fi
+			j=$((j + 1))
+		done < <(grep -o '\[[^]]*\]' <<<"$line" | sed 's/^\[//; s/\]$//')
+		echo "    ])," >> "$gdbpy"
+	done < "$sites"
+
+	cat >> "$gdbpy" <<-EOF
+	]
+	main = $main
+	EOF
+	cat >> "$gdbpy" <<-'EOF'
+	try:
+	    gdb.execute("starti")
+	    bias = int(gdb.parse_and_eval("(unsigned long)&main")) - main
+	    gdb.set_convenience_variable("bias", bias)
+	    for s in sites:
+	        Site(*s)
+	    gdb.execute("continue")
+	    print("RAN")
+	except gdb.error as e:
+	    print("NORUN", e)
+	EOF
+	gdb -batch -nx -x "$gdbpy" "$obj" > "$results" 2>&1
+
+	if ! grep -qx RAN "$results"; then
+		info_log "$mode: skip: gdb could not run the test program"
+		verbose_log "$(head -5 "$results")"
+		return 0
+	fi
+	nr_checked=$((nr_checked + 1))
+
+	for fn in "${!site_of[@]}"; do
+		grep -qx "S $fn" "$results" || continue
+		if ! sed -n "s/^B $fn //p" "$results" | tr ',' '\n' | grep -qx "$fn"; then
+			error_log "FAIL: $mode: the $fn() site at ${site_of[$fn]} is not in $fn(), but in: $(sed -n "s/^B $fn //p" "$results" | head -1)"
+			nr_bad=$((nr_bad + 1))
+		fi
+	done
+
+	while read -r fn j kind size words; do
+		nr_params=$((nr_params + 1))
+		[[ -z "${site_of[$fn]}" ]] && continue
+		loc=${loc_of[$fn.$j]}
+		[[ $loc == unavailable ]] && continue
+		nr_located=$((nr_located + 1))
+		words=($words)
+
+		if [[ $loc == "const "* && $kind == val ]]; then
+			printf -v actual '%016x' "${loc#const }"
+			if ! same_value "$actual" "${words[0]}" "$size"; then
+				error_log "FAIL: $mode: $fn() parameter $j is [$loc], expected 0x${words[0]} ($size bytes)"
+				nr_bad=$((nr_bad + 1))
+			fi
+			continue
+		fi
+		if ! gdb_exprs "$loc" "$kind" >/dev/null; then
+			error_log "FAIL: $mode: $fn() parameter $j ($kind, $size bytes) cannot be at [$loc]"
+			nr_bad=$((nr_bad + 1))
+			continue
+		fi
+		if ! grep -qx "S $fn" "$results"; then
+			error_log "FAIL: $mode: the $fn() site at ${site_of[$fn]} was never reached"
+			nr_bad=$((nr_bad + 1))
+			continue
+		fi
+		if grep -q "^E $fn $j " "$results"; then
+			error_log "FAIL: $mode: gdb could not read $fn() parameter $j at [$loc]: $(sed -n "s/^E $fn $j //p" "$results" | head -1)"
+			nr_bad=$((nr_bad + 1))
+			continue
+		fi
+		for w in "${!words[@]}"; do
+			actual=$(awk -v f="$fn" -v j="$j" -v w="$w" \
+				'$1 == "V" && $2 == f && $3 == j && $4 == w { print $5; exit }' "$results")
+			((size < 8)) && word=$size || word=8
+			if ! same_value "$actual" "${words[w]}" "$word"; then
+				error_log "FAIL: $mode: $fn() parameter $j ($kind) at [$loc] has 0x$actual in word $w, expected 0x${words[w]}"
+				nr_bad=$((nr_bad + 1))
+				break
+			fi
+		done
+	done < "$expect"
+
+	info_log "$mode: $nr_found of $nr_sites inline sites; $nr_located of their $nr_params parameters located and checked"
+
+	if ((nr_bad)); then
+		error_log "FAIL: $mode: $nr_bad inaccurate parameter locations"
+		test_fail
+	fi
+	# The checks above pass trivially if sites or locations go missing.
+	if ((nr_found * 10 < nr_sites * 9)); then
+		error_log "FAIL: $mode: only $nr_found of $nr_sites inline sites are in BTF"
+		test_fail
+	fi
+	# Without DW_AT_entry_pc (e.g. clang) a site is the lowest address of
+	# the inline, often ahead of its argument setup, so most parameters are
+	# rightly unavailable there: only expect locations for most of them
+	# when the compiler gives the entry.
+	if ! readelf --debug-dump=info "$obj" 2>/dev/null | grep -q DW_AT_entry_pc; then
+		info_log "$mode: no DW_AT_entry_pc, not checking how many parameters are located"
+	elif ((nr_located * 2 < nr_params)); then
+		error_log "FAIL: $mode: only $nr_located of $nr_params parameters have a location"
+		test_fail
+	fi
+}
+
+generate
+
+compilers=()
+CC=${CC:-gcc}
+command -v "$CC" >/dev/null 2>&1 && compilers+=("$CC")
+command -v clang >/dev/null 2>&1 && [[ "$CC" != clang ]] && compilers+=(clang)
+if ((${#compilers[@]} == 0)); then
+	info_log "skip: no C compiler available"
+	test_skip
+fi
+
+for CC in "${compilers[@]}"; do
+	name=$(basename "${CC%% *}")
+	run_accuracy_test "$name-fp" -fno-PIE -no-pie -fno-omit-frame-pointer
+	run_accuracy_test "$name-nofp" -fno-PIE -no-pie -fomit-frame-pointer
+	# A PIE has a load bias, both where gdb loads it and in dwfl.
+	run_accuracy_test "$name-pie" -fPIE -pie -fno-omit-frame-pointer
+done
+
+if ((nr_checked == 0)); then
+	info_log "skip: gdb could not run any of the test programs"
+	test_skip
+fi
+test_pass
-- 
2.56.0

