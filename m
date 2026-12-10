Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905173;
	b=ceZGO6xeD2MU/9u5gvjrP5dc+dJgt8RSYsSUKOpgBscAGgAGqWZLYu8kMQNYD1EKgA8q
	 qCb+UOWomRITAoOUYPm+otRVHR5EzIkfJCvlxEbD7IrXZ4PleLulAuFug5dh8em4yCe85
	 ZulAcgHYDWUTZYfHptFB3rN+PC1mTEIr7WS9zyf7Gr8FQ0fUAIrSe7cANRcuoAzhGxNg8
	 HHxATOKcYCupMjkDlA1cJjAu5AM3A9Ydo3gQQ5Rl4S01osZbKrFqcKzthO2o+ty8Sl3BU
	 zTdaugKQq3+ZTgFgG0fzmiNLryJb9hJnoc3PoYYNwDcbXFHOf+h2VXLeppIXH1YN2qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905173;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MzLzxrNXkv99yNZH5fKwYboUq1ipx+RdLXpDBP2Si70=;
	b=slzPL/KKvav2w4P7uf+gMEqCeuPUH28ldOZhLPYnLuCNYl5qVad+FNLqwAcDsMkKfgQq
	 OIQMRfNbKwYiZzZKxvMlekTIbF8riSvNNL0jAM61SuqpmjIQaiwvys4V/ynlnEyeoZHKb
	 Dgbd/pTzkWITqTXWO0VXULTtnjc03n8gIX6XsxoppBcef00qrHf/6KYejpKglEYt2uzlo
	 mIaa2vWXh2yM7p/uIPuowrzGrg+ALWlKEC0MesKSA4RfMXyj2gKOYElCVA392KwpDw9b1
	 IpPl2bvmwduHgz1mMWFwEfYctIl4DWE0OU3DJn3AOdDxW3ZuQq8m3jCOivd+d/YFAcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTkCeWe8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DDA7606A31D;
	Thu, 10 Dec 2026 12:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTkCeWe8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A5831F00A10;
	Thu, 10 Dec 2026 12:19:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905173;
	bh=MzLzxrNXkv99yNZH5fKwYboUq1ipx+RdLXpDBP2Si70=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZTkCeWe8TQQerqvbL194PgDfRkpLmdPl58za35/b2X+38Pk0vUO/wegAf4MLjzr+1
	 3va7gJ/kjxXa3HnYGCClVXYNT07Of3tM3rId3O8I13K+C4fsEWqwJxi4r5X7olFjSX
	 aHGX0YJ5awE9WAiuMJBJu8ha4EaWrhPbuSyLitgsJHn79QyIbPPepGqHegtKdOhvwP
	 e7GtXkqsN/OF1GwqnWTbBNWjS17qQd71sWgdQLxS4odqg37/aqdZXIajLZtJm0ppTi
	 CP/Bt4ibP+VteSH0enmaYu+EXKDRbhlsXPNtVPgh5j7W7dF33fNLl1VgxkffLdTR3y
	 XNPs6ECCd3X+w==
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
Subject: [PATCH dwarves 6/9] tests: Validate resolution of frame base inline locations
Date: Thu, 10 Dec 2026 12:19:04 +0000
Message-ID: <20261210121908.2046792-7-almagui@kernel.org>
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

Add a test where an inline function takes the address of a local of its
caller, which is described at the inline site with DW_OP_fbreg.  Build
it with and without frame pointers and check that pfunct reports the
parameter as register + offset rather than relative to the frame base.

On x86_64 also check the offset itself: work out the frame base from
the caller's DW_AT_frame_base, i.e. from the CFA rule in the CFI at the
inline site address for gcc's DW_OP_call_frame_cfa, or the register
clang uses directly, and add the DW_OP_fbreg offset.  With gcc this
yields %rbp-64 with frame pointers and %rsp without.

Modes where the compiler does not use DW_OP_fbreg for the parameter are
not checked, and the test is skipped if no mode could be.

Assisted-by: LLM
Signed-off-by: Alan Maguire <almagui@kernel.org>
---
 tests/btf_inline_fbreg.sh | 204 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 204 insertions(+)
 create mode 100755 tests/btf_inline_fbreg.sh

diff --git a/tests/btf_inline_fbreg.sh b/tests/btf_inline_fbreg.sh
new file mode 100755
index 0000000..a447f84
--- /dev/null
+++ b/tests/btf_inline_fbreg.sh
@@ -0,0 +1,204 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Inline site parameters that GCC describes with DW_OP_fbreg are relative to
+# the frame base of the enclosing function, which GCC defines as the CFA.
+# No register holds the CFA throughout a function, so check that the encoder
+# resolves it at the inline site into register + offset via the CFI, with and
+# without a frame pointer, rather than emitting a frame base location.
+
+script_dir=$(dirname "$0")
+source "$script_dir/test_lib.sh"
+
+outdir=$(make_tmpdir)
+trap cleanup EXIT
+
+title_log "Resolution of frame base inline BTF locations."
+
+CC=${CC:-gcc}
+if ! command -v "$CC" >/dev/null 2>&1; then
+	info_log "skip: gcc not available"
+	test_skip
+fi
+
+if ! command -v gawk >/dev/null 2>&1; then
+	info_log "skip: gawk not available (test uses strtonum() and match() captures)"
+	test_skip
+fi
+
+if ! pahole --supported_btf_features | tr ',' '\n' | grep -Fxq inline; then
+	info_log "skip: pahole was built without BTF location support"
+	test_skip
+fi
+
+src=${outdir}/btf_inline_fbreg.c
+
+cat > "$src" <<'EOF'
+struct buf {
+	long v[8];
+};
+
+__attribute__((noinline)) long step(long n)
+{
+	__asm__ volatile("" : "+r"(n));
+	return n + 1;
+}
+
+__attribute__((noinline)) void fill(struct buf *b)
+{
+	for (int i = 0; i < 8; i++)
+		b->v[i] = i;
+	__asm__ volatile("" : : "r"(b) : "memory");
+}
+
+/*
+ * @b is the address of a local of the caller; at the inline site it is not
+ * in any register yet, so GCC describes it relative to the frame base.
+ */
+static inline long fill_after(long n, struct buf *b)
+{
+	long r = step(n);
+
+	fill(b);
+	return r + b->v[7];
+}
+
+__attribute__((noinline)) long caller(long n)
+{
+	struct buf b;
+
+	return fill_after(n, &b);
+}
+
+int main(void)
+{
+	return caller(1) != 9;
+}
+EOF
+
+# Print the DW_AT_frame_base operation of function $2 in ELF file $1, e.g.
+# "DW_OP_call_frame_cfa" (gcc) or "DW_OP_reg6 (rbp)" (clang).
+frame_base_of()
+{
+	readelf --debug-dump=info "$1" 2>/dev/null |
+	gawk -v fn="$2" '
+		# Attribute order differs between compilers, so check per DIE.
+		function flush() { if (!done && subprog && named && fb != "") { print fb; done = 1; exit } }
+		/DW_TAG_/ { flush(); subprog = /DW_TAG_subprogram/; named = 0; fb = ""; next }
+		/DW_AT_name/ && $NF == fn { named = 1 }
+		/DW_AT_frame_base/ { sub(/.*\t\(/, ""); sub(/\)$/, ""); fb = $0 }
+		END { flush() }'
+}
+
+# Print "reg offset" for the CFA rule in effect at address $2 of ELF file $1.
+cfa_rule_at()
+{
+	readelf --debug-dump=frames-interp "$1" 2>/dev/null |
+	gawk -v pc="$2" '
+		function hex(s) { return strtonum("0x" s) }
+		/ FDE / {
+			split($0, r, "pc=")
+			split(r[2], b, "\\.\\.")
+			in_fde = hex(b[1]) <= pc && pc < hex(b[2])
+			next
+		}
+		in_fde && $1 ~ /^[0-9a-f]+$/ && hex($1) <= pc { rule = $2 }
+		END {
+			if (match(rule, /^([a-z0-9]+)([+-][0-9]+)$/, m))
+				print m[1], m[2] + 0
+		}'
+}
+
+run_fbreg_test()
+{
+	local mode=$1
+
+	shift
+	obj=${outdir}/btf_inline_fbreg-${mode}
+	btf=${obj}.btf
+
+	if ! "$CC" -g -O2 -fno-PIE -no-pie "$@" -o "$obj" "$src"; then
+		error_log "FAIL: Could not compile $src"
+		test_fail
+	fi
+
+	# The test depends on the compiler choosing a frame base location.
+	fbreg=$(readelf --debug-dump=loc,info "$obj" 2>/dev/null |
+		sed -n 's/.*DW_OP_fbreg: \(-\{0,1\}[0-9][0-9]*\); DW_OP_stack_value.*/\1/p' |
+		head -1)
+	if [[ -z "$fbreg" ]]; then
+		info_log "$mode: $CC did not describe the inline parameter via DW_OP_fbreg"
+		return 0
+	fi
+	nr_checked=$((nr_checked + 1))
+
+	if ! pahole --btf_features=default,inline --btf_encode_detached="$btf" "$obj"; then
+		error_log "FAIL: Could not encode inline BTF for $obj"
+		test_fail
+	fi
+
+	site=$(pfunct --inline_sites --elf "$obj" "$btf" 2>/dev/null | grep -F 'fill_after(')
+	if [[ -z "$site" ]]; then
+		error_log "FAIL: fill_after() inline site is missing from BTF ($mode)"
+		test_fail
+	fi
+	if grep -q fbreg <<<"$site"; then
+		error_log "FAIL: frame base location was not resolved ($mode): $site"
+		test_fail
+	fi
+
+	loc=$(sed -n 's/.*struct buf \* b \[\([^]]*\)\].*/\1/p' <<<"$site")
+	if [[ -z "$loc" || "$loc" == unavailable ]]; then
+		error_log "FAIL: fill_after() parameter b has no location ($mode): $site"
+		test_fail
+	fi
+	verbose_log "$mode: fill_after() parameter b at [$loc]"
+
+	# The register names printed by pfunct match readelf's on x86_64.
+	[[ $(uname -m) == x86_64 ]] || return 0
+
+	# Work out where the frame base is at the inline site: gcc uses the
+	# CFA, which comes from the CFI row for the site address; clang uses
+	# a register directly.
+	fb=$(frame_base_of "$obj" caller)
+	case "$fb" in
+	DW_OP_call_frame_cfa)
+		addr=$(gawk '{ print strtonum($1) }' <<<"$site")
+		read -r fb_reg fb_off < <(cfa_rule_at "$obj" "$addr")
+		if [[ -z "$fb_reg" ]]; then
+			error_log "FAIL: Could not find the CFA rule at $(printf '%#x' "$addr") ($mode)"
+			test_fail
+		fi
+		;;
+	DW_OP_reg*)
+		fb_reg=$(sed -n 's/.*(\([a-z0-9]*\))$/\1/p' <<<"$fb")
+		fb_off=0
+		;;
+	*)
+		error_log "FAIL: Unexpected frame base '$fb' for caller() ($mode)"
+		test_fail
+		;;
+	esac
+
+	off=$((fb_off + fbreg))
+	if ((off > 0)); then
+		expected="%${fb_reg}+${off}"
+	elif ((off < 0)); then
+		expected="%${fb_reg}${off}"
+	else
+		expected="%${fb_reg}"
+	fi
+	if [[ "$loc" != "$expected" ]]; then
+		error_log "FAIL: parameter b is at [$loc], expected [$expected] (frame base $fb = ${fb_reg}$(printf '%+d' "$fb_off"), fbreg $fbreg, $mode)"
+		test_fail
+	fi
+}
+
+nr_checked=0
+run_fbreg_test fp -fno-omit-frame-pointer
+run_fbreg_test nofp -fomit-frame-pointer
+if ((nr_checked == 0)); then
+	info_log "skip: no DW_OP_fbreg inline parameter locations to check"
+	test_skip
+fi
+test_pass
-- 
2.56.0

