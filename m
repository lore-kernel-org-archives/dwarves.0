Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593633;
	b=xZwEsHWRob3ux84wzOO59cMT8K5eL8lxw34yvqWYPLhuzxB7fnpfmiH/PrVF0BTr2Q8R
	 P9Rd3RYp0pjU5PnPz4TlST+DoOm6CyGJeVUX726GmDFhHhkrAT45cYFU8EFoAsP0yq9Hh
	 FUTRVikiYQWB4wSi6gemH5u16Z/yzU3GV3rQo2XNp1EHorvUgCVmdLNFijdgcz9CSsfsQ
	 8utXzetYAcicHk0lvuBnwwncpclUD9s7sI7BfxxeVM6ogklZm1NYgllgtfvCYk9ddBaBZ
	 N5OZVPN2Vc51wUgOAITKGH4/P0lRarLQvNREm+xOpOQcs4n9dLgyqC4cPq9RIx1kA/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593633;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=m/sEgPyC4eI0E9cUJA0XDNuWKWx3N5owqUdUdLITVCA=;
	b=pG8QplMWOM0laprPXeTEhmgPStk8Nu0NXbbBjc5WEfrR6Hm4C56V4FTFmu/qjLeH5NuI
	 nxebYpo5kRWzcxv+GUOeyLx8xQVo7zI4oVbDkZpogOZS6NjMwZR+nXiJlP5qSU6updsl8
	 7RH0zwQ2UjOM4eQpDFqSgoCPOtO2lCTzFHR+jlLNfNOQxvFdKAK/tQCtXGFb6v57ZTPn3
	 YDoEedl/HxPxvNKIoI0/mDUWI838rvseunyfMUcjtbv+JZWeYuoM9HGGKkGfPYUmN+DgO
	 uuemvMRtOP0tuuoYBiKTQZ/O6dhZE3CTVq1SjYhoG64MZ5XIhyDGZaICZFWyTciivbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PlKSPRLd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F509606A32F;
	Fri, 18 Dec 2026 11:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PlKSPRLd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 237051F000D9;
	Fri, 18 Dec 2026 11:33:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593632;
	bh=m/sEgPyC4eI0E9cUJA0XDNuWKWx3N5owqUdUdLITVCA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PlKSPRLdFaEVvNjTi1aIk/mDWtB1yXfiUp2OfJyCt+JIIYex2QcuW52+HAGPUsImk
	 k6SC9C8vZCnXXOTicdaF8HZ8zOBqdYeDbA5ZycO5g5Y+CDG8aepIGLFbDPbBrCm0oL
	 lbX/EIIyEOpRINkgiol1nGZo8gsnKXauJ56LpVYXiRA7LPAjGeUqlPxdlvbA5qaJvu
	 Q2h9ksOitNbro8Xwjz195KH3y9z18OXP2w6+mgT9VXeRty+QYf5WNaONsEmThIsG3Q
	 sSfyIvCHMygF4VD9KOmgt5hH4POmMdwLb7gMUHq8lsnqVqcIHHgBYvIkwMJyXA1FQq
	 XhRLY+2Hvn71A==
From: Jiri Olsa <jolsa@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Alan Maguire <alan.maguire@oracle.com>
Cc: bpf@vger.kernel.org,
	dwarves@vger.kernel.org
Subject: [PATCH dwarves 5/5] tests: Check address arguments of relocatable object in btf_inline.sh
Date: Fri, 18 Dec 2026 12:33:05 +0100
Message-ID: <20261218113305.37626-6-jolsa@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218113305.37626-1-jolsa@kernel.org>
References: <20261218113305.37626-1-jolsa@kernel.org>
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

Add inline function with address arguments to the test source and
run the test also for relocatable object, to check that the address
arguments of an inline site in a relocatable object are encoded
relative to their sections, which are stored in the LOC_PARAM names,
and that pfunct displays them:

  use_ptr(struct obj * obj [addr .data+0], int * arr [addr .bss+0])

The inline site of a relocatable object is not resolved to its
containing function, so check its section instead.

The check is skipped if the compiler does not describe the arguments
with an address.

Assisted-by: LLM
Signed-off-by: Jiri Olsa <jolsa@kernel.org>
---
 tests/btf_inline.sh | 54 ++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 51 insertions(+), 3 deletions(-)

diff --git a/tests/btf_inline.sh b/tests/btf_inline.sh
index 34dacd293c34..6a2e0c9f41a5 100755
--- a/tests/btf_inline.sh
+++ b/tests/btf_inline.sh
@@ -56,9 +56,29 @@ __attribute__((noinline)) int wrapper_twice(int value, int bias)
 	return combine(value, bias) + combine(bias, value);
 }
 
+struct obj { int a; int b; };
+struct obj global_obj = { 1, 2 };
+int global_bss[16];
+
+__attribute__((noinline)) int consume(struct obj *obj, int *arr)
+{
+	__asm__ volatile("");
+	return obj->a + arr[3];
+}
+
+static inline __attribute__((always_inline)) int use_ptr(struct obj *obj, int *arr)
+{
+	return consume(obj, arr) + 1;
+}
+
+__attribute__((noinline)) int wrapper_ptr(int value)
+{
+	return use_ptr(&global_obj, global_bss) + value;
+}
+
 int main(void)
 {
-	return wrapper_once(1, 3) + wrapper_twice(2, 4);
+	return wrapper_once(1, 3) + wrapper_twice(2, 4) + wrapper_ptr(5);
 }
 EOF
 
@@ -129,6 +149,14 @@ fi
 # With the ELF a raw register number means it was not resolved.
 elf_reg_re='scale\(int value \[reg[0-9]+\]'
 
+# The inline site of a relocatable object is not resolved to its containing
+# function, it stays relative to its section.
+if [ "$mode" = rel ]; then
+	site_re='\[\.text \+0(x[0-9a-f]+)?\] '
+else
+	site_re='\[wrapper_once\+0x[0-9a-f]+, '
+fi
+
 # Without the ELF a parameter location is whatever DWARF says: a
 # register number on x86_64, a frame-pointer offset where the ABI
 # passes it on the stack, as i386 does here.
@@ -138,10 +166,29 @@ if ! inline_sites=$(pfunct --inline_sites "$btf" 2>/dev/null) ||
 	test_fail
 fi
 
+# The address argument of an inline site in a relocatable object (like kernel
+# module) can't be relative to the object base, the sections are loaded
+# separately. It must be encoded as an offset in its section, with the
+# section stored in the LOC_PARAM name.
+if [ "$mode" = rel ]; then
+	if ! grep -Fq 'use_ptr(' <<<"$inline_sites"; then
+		error_log "use_ptr() inline site is missing for relocatable object"
+		test_fail
+	fi
+	# The compiler might not describe the arguments with an address.
+	if ! grep -Eq 'use_ptr\(.*\[addr ' <<<"$inline_sites"; then
+		info_log "skip: no address argument for use_ptr() inline site"
+	elif ! grep -Eq 'struct obj \* obj \[addr \.data[^]+]*\+0\]' <<<"$inline_sites" ||
+	     ! grep -Eq 'int \* arr \[addr \.bss[^]+]*\+0(x[0-9a-f]+)?\]' <<<"$inline_sites"; then
+		error_log "address arguments are not relative to their sections: $inline_sites"
+		test_fail
+	fi
+fi
+
 if ! inline_sites=$(pfunct --inline_sites --elf "$obj" "$btf" 2>/dev/null) ||
 	   ! grep -Eq "$elf_re" <<<"$inline_sites" ||
 	   grep -Eq "$elf_reg_re" <<<"$inline_sites" ||
-	   ! grep -Eq '\[wrapper_once\+0x[0-9a-f]+, ' <<<"$inline_sites"; then
+	   ! grep -Eq "$site_re" <<<"$inline_sites"; then
 	error_log "pfunct did not resolve inline-site registers and containing functions through ELF"
 	test_fail
 fi
@@ -167,7 +214,7 @@ fi
 if ! inline_sites=$(pfunct --inline_sites "$obj" 2>/dev/null) ||
 	   ! grep -Eq "$elf_re" <<<"$inline_sites" ||
 	   grep -Eq "$elf_reg_re" <<<"$inline_sites" ||
-	   ! grep -Eq '\[wrapper_once\+0x[0-9a-f]+, ' <<<"$inline_sites"; then
+	   ! grep -Eq "$site_re" <<<"$inline_sites"; then
 	error_log "pfunct did not resolve inline-site registers and containing functions from embedded ELF BTF"
 	test_fail
 fi
@@ -175,4 +222,5 @@ fi
 
 run_inline_btf_test nonpie -fno-PIE -no-pie
 run_inline_btf_test pie -fPIE -pie
+run_inline_btf_test rel -c
 test_pass
-- 
2.56.1

