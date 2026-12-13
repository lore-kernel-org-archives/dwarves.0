Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193591;
	b=MPO/LTyhatJ0k8vYdwvjMSl0u5r9IOpxDmB6LY1JEYIVE8CdbVzerb2F6eex2E0ED6tp
	 9XUeMp6tAnXiypA8cSURWWoMx144pT1L6nkzPARqbB7fserRMYZm148tNRLIQEoGInZBN
	 rgn6Dv2oSOXdtl4V2WVmOhTnNftAl/BB2MGaNlgoivt8RsNhAO3Aj2vp6Z6jGJqfHiFkg
	 Sn2uE+hSchoRdcO3LLG23mmRyLRhEHmFX+wpx3oHfL6HKUPswDAs/3vMUVQz3ZaTm3cXL
	 l6zGGh8Q3FkvvKzqFLauJx2BItTZO3W2LULBCVG9ICweahRRzqAsAjnb8mThtFVVKFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193591;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=limB0epc/DynqazRTltqwpuvd8RXsPU80PxBhJUZ0uk=;
	b=ZBq5+FxdDXQFnEXzxL+Ts0L5E1dyyzKl0NCSgH+fgvcbauPAJ5CnFNdTUgUpEmELMDL1
	 i4eq/Be8RjC9D488bAcWVx+dYDfgWnU2g2hDArLWmnE+mqsULsxVJA9fjlFFV8stomksG
	 hk6WRmZOuPpZhG/wKqrpoL5NGEHBY5cF+k3v7Xe/QUmA28HQ0+ot5Nxxg8YR00aOUPgLN
	 EjlGwy+kUW+GOoVuC9O2Ayfb9f+N41Jt3K2eN3m/PlpnBi/8wBW+2WqjydqxkYboqGEfz
	 FTPpFs2rdNLXA2MyT2Dzem+IraCMSrkVvD6rJzFsWXQHOQyB27pl1fcaWxmKFFsfeuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FLjcs9NJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC10C606A327
	for <dwarves@vger.kernel.org>; Sun, 13 Dec 2026 20:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FLjcs9NJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95C4E1F00936;
	Sun, 13 Dec 2026 20:26:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193591;
	bh=limB0epc/DynqazRTltqwpuvd8RXsPU80PxBhJUZ0uk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FLjcs9NJERmX9NzgGZmtjhXVRxUkFIXECOJIbd47kj7ma5MbVa+s6305uiioeT1TG
	 5aJRlcEJ0P3g9gFdywiiq1mzNITA14JzCskMIfd1pNT91oZKnhK3cuqQ6phIQD3gsR
	 x+j6oyZYuaSFxkYCf84GgkiPZAEFlOdrT7BFGI5gCdbRvJuJl12xcEwVedkS6oaZi7
	 BOkz6zP7QWs1nr/knTugMtphUvm65NvozQMhM1jqWepGZprXrZkyCb/4HMnfMLfc5o
	 BI4RQ/tjxh079YwkFBzXCvfdn4j+r5f4HYqviOPcyzQgbEJ4o1AfjKTkzpKtZkJi3v
	 zO08r2Figz1fQ==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Alan Maguire <alan.maguire@oracle.com>
Cc: Jiri Olsa <jolsa@kernel.org>,
	Clark Williams <williams@redhat.com>,
	dwarves@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v1 4/6] tests: Accept unavailable inline parameter locations on riscv64
Date: Sun, 13 Dec 2026 17:26:08 -0300
Message-ID: <20261213202610.15140-5-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213202610.15140-1-acme@kernel.org>
References: <20261213202610.15140-1-acme@kernel.org>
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

gcc on riscv64 emits no DW_AT_location or DW_AT_call_value for the
inlined scale() parameters, so there is nothing to encode and pfunct
renders both as unavailable, with and without the ELF:

  0xc2 [.text +0xc2] scale(int value [unavailable], int factor [unavailable])

Gate that form on uname -m, for all three location checks, accepting a
real location there as well since a future gcc may emit one: the
ELF-resolved checks start from the same DWARF and the containing
wrapper_once still has to be resolved.  Elsewhere the register/stack
forms and the const 0x2 factor stay required, so an unavailable
rendering on x86_64 still fails the test.

On rv2 (SpacemiT X60, debian:13-riscv64 image) tests/btf_inline.sh
passes in both modes (bpftool hidden from PATH, so the embedded-BTF
check runs instead of the parse skip); before, it was the only
failure in the fleet pahole run (test 17 of 78). On x86_64 the
checks pass as before.

Fixes: 5ed045f621a87e79 ("tests: Validate inline BTF encoding")
Cc: Alan Maguire <alan.maguire@oracle.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tests/btf_inline.sh | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/tests/btf_inline.sh b/tests/btf_inline.sh
index 0f93f0d164a871e7..34dacd293c34f1af 100755
--- a/tests/btf_inline.sh
+++ b/tests/btf_inline.sh
@@ -113,18 +113,34 @@ if ! pfunct --all --format_path=btf "$btf" 2>/dev/null | grep -Fq "inline int co
 	test_fail
 fi
 
+# gcc on riscv64 emits no location or call value for the inlined
+# scale() parameters, so pfunct renders them unavailable there,
+# with or without the ELF; a future gcc may emit one, so accept a
+# real location too.  Elsewhere factor propagates as a constant
+# and value is a register or a stack address.
+arch=$(uname -m)
+if [ "$arch" = riscv64 ]; then
+	fallback_re='scale\(int value \[(unavailable|reg[0-9]+|\*[(]fbreg(\+[0-9]+)?[)])\], int factor \[(unavailable|const 0x2)\]\)'
+	elf_re='scale\(int value \[[^][,[:space:]]+\], int factor \[(unavailable|const 0x2)\]\)'
+else
+	fallback_re='scale\(int value \[(reg[0-9]+|\*[(]fbreg(\+[0-9]+)?[)])\], int factor \[const 0x2\]\)'
+	elf_re='scale\(int value \[[^][,[:space:]]+\], int factor \[const 0x2\]\)'
+fi
+# With the ELF a raw register number means it was not resolved.
+elf_reg_re='scale\(int value \[reg[0-9]+\]'
+
 # Without the ELF a parameter location is whatever DWARF says: a
 # register number on x86_64, a frame-pointer offset where the ABI
 # passes it on the stack, as i386 does here.
 if ! inline_sites=$(pfunct --inline_sites "$btf" 2>/dev/null) ||
-	   ! grep -Eq 'scale\(int value \[(reg[0-9]+|\*[(]fbreg(\+[0-9]+)?[)])\], int factor \[const 0x2\]\)' <<<"$inline_sites"; then
+	   ! grep -Eq "$fallback_re" <<<"$inline_sites"; then
 	error_log "pfunct did not render a fallback location for an inline parameter"
 	test_fail
 fi
 
 if ! inline_sites=$(pfunct --inline_sites --elf "$obj" "$btf" 2>/dev/null) ||
-	   ! grep -Eq 'scale\(int value \[[^][,[:space:]]+\], int factor \[const 0x2\]\)' <<<"$inline_sites" ||
-	   grep -Eq 'scale\(int value \[reg[0-9]+\], int factor \[const 0x2\]\)' <<<"$inline_sites" ||
+	   ! grep -Eq "$elf_re" <<<"$inline_sites" ||
+	   grep -Eq "$elf_reg_re" <<<"$inline_sites" ||
 	   ! grep -Eq '\[wrapper_once\+0x[0-9a-f]+, ' <<<"$inline_sites"; then
 	error_log "pfunct did not resolve inline-site registers and containing functions through ELF"
 	test_fail
@@ -149,8 +165,8 @@ if ! pahole -J --btf_features=default,inline "$obj"; then
 fi
 
 if ! inline_sites=$(pfunct --inline_sites "$obj" 2>/dev/null) ||
-	   ! grep -Eq 'scale\(int value \[[^][,[:space:]]+\], int factor \[const 0x2\]\)' <<<"$inline_sites" ||
-	   grep -Eq 'scale\(int value \[reg[0-9]+\], int factor \[const 0x2\]\)' <<<"$inline_sites" ||
+	   ! grep -Eq "$elf_re" <<<"$inline_sites" ||
+	   grep -Eq "$elf_reg_re" <<<"$inline_sites" ||
 	   ! grep -Eq '\[wrapper_once\+0x[0-9a-f]+, ' <<<"$inline_sites"; then
 	error_log "pfunct did not resolve inline-site registers and containing functions from embedded ELF BTF"
 	test_fail
-- 
2.56.0

