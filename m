Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795918297;
	b=DEMf/LxExqNFvpKeAkOMHn1y+7vreiJtl5wKBFI7JcLHICY5N/sxHXB1L/sfhmnUvdCi
	 qG5CDK1Pz3eDMhZrWQ0FEZ4p+rH4j6IKoGblpCIEo69naqV3Nuh4Jy/6yiAS6WM9C4/c8
	 gqC29GWB5i/9ybnWsN90tunFSaoatbC4JAyobG0CjRXW7tDPbXdSG9HQkPWSWRIhUwnAF
	 EIOPcgVyHEhp+Ik4wFeMvmDfzfCWmzSURuB75frBkLTLgISNxOfWR+oXc2cZvR4FuMJvC
	 jWwd/cZQV2Xtx1jAvYUqXLb83jPnFUyRa85msa02rZkHJYy9S8xNSYCd9ma4hgeh56Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795918297;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=okpekClKihtRKmMra3qMNdzGi1X/J5fd2dtEjMe/UuU=;
	b=o5iXx4THTgsEz0yP0FaDpNpM17VhJ46s7b0bQF1YwC6addX/tVDn7LlUU1YXOvxdv3Qe
	 ONKA2QW2JBKyn84ECJ5w4tEWRwq/bWSVJz6UIbntJ+87qTjQa+OuQPg7JZcZPUvkixv23
	 KOJAPZgBjN8+rwJqK8iK+RMWLAhkqHMWferMXD9270ZN5k/xyGZE0+8WGRQCJcGWUBpZn
	 NAZmA9x3vHM2lZUsxDzX1mi3gYZ2+HxmNEJ76EGyLv6A7drpxtT+ftSVeMEmbR2BB6t5p
	 F7Np3WnUSi3oFJNX5jMaWfrEVhYdsHE21icziIGekHcSfkRqlUXsP8CsTgJIOpYZvNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aoc7SHPT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6018F606A31C
	for <dwarves@vger.kernel.org>; Sun, 29 Nov 2026 02:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aoc7SHPT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60CA81F000C1;
	Sun, 29 Nov 2026 02:11:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795918297;
	bh=okpekClKihtRKmMra3qMNdzGi1X/J5fd2dtEjMe/UuU=;
	h=From:To:Cc:Subject:Date;
	b=Aoc7SHPTG01IoZQyZ9YRDnFssY/j84v8yLWcIopiYXOAeQevt8w6Cx9WH3DehocPh
	 It5xAvM8wJoPYUKifNyUV6IVb4y5lYUCCnrjAe0edaDQxfYAYS6IS8C/iS1O3GfsQX
	 oO9CPenInQ6QvNJEn5JraJghsKTbgsG3mexlABy+mJyzn53zdpX76LJ23pdCHsUEEq
	 vBKouEyWKdDBW6JQ5bsPXcGYFxrzr5vrmDGC9NyWsr6metd65zfr0NkPoMIFlDnFTG
	 gujTSDkGXTBKVJOxRaU/CmpNMTx8SjInhd2Ef+BnbqKDTvLphNKAbrFn0gYCBeDPZH
	 GOKhM1YIkTEiQ==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Alan Maguire <alan.maguire@oracle.com>
Cc: Jiri Olsa <jolsa@kernel.org>,
	Clark Williams <williams@redhat.com>,
	dwarves@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v1 1/1] tests: Skip bpftool checks when it cannot parse the BTF
Date: Sat, 28 Nov 2026 23:11:28 -0300
Message-ID: <20261129021128.6449-1-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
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

From: Arnaldo Carvalho de Melo <acme@redhat.com>

bpftool older than 7.8 cannot load BTF carrying inline locations or the
kinds enabled by --btf_gen_all: it fails with "Invalid argument" and
dumps nothing, so btf_inline.sh reports missing LOCSEC call sites and
btf_vmlinux.sh reports btf_gen_all producing zero types, even though
pahole encoded the BTF.

Skip the check when the dump fails or is empty, as the basic vmlinux
dump already does.  When bpftool parses the BTF, a missing LOCSEC or a
lower btf_gen_all count still fails the test.

Verified in the fedora:45 image (bpftool 7.7.0): both tests skip.  In
the fedora:46 image (bpftool 7.8.1): both pass, with 1529341
btf_gen_all lines against 388493 basic.

Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tests/btf_inline.sh  | 8 ++++++--
 tests/btf_vmlinux.sh | 4 ++++
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/tests/btf_inline.sh b/tests/btf_inline.sh
index 007fc4872a99b2c6..51ea199e0a467c9f 100755
--- a/tests/btf_inline.sh
+++ b/tests/btf_inline.sh
@@ -128,8 +128,12 @@ if ! inline_sites=$(pfunct --inline_sites --elf "$obj" "$btf" 2>/dev/null) ||
 fi
 
 if command -v bpftool >/dev/null 2>&1; then
-	locsec_vlen=$(bpftool btf dump file "$btf" format raw 2>/dev/null |
-		     sed -n 's/.*LOCSEC .*vlen=\([0-9][0-9]*\).*/\1/p')
+	if ! dump=$(bpftool btf dump file "$btf" format raw 2>/dev/null) ||
+	   [ -z "$dump" ]; then
+		info_log "skip: bpftool cannot parse inline BTF (too old or missing features)"
+		test_skip
+	fi
+	locsec_vlen=$(sed -n 's/.*LOCSEC .*vlen=\([0-9][0-9]*\).*/\1/p' <<<"$dump")
 	if [[ -z "$locsec_vlen" || "$locsec_vlen" -lt 2 ]]; then
 		error_log "multiple inline call sites are missing from LOCSEC"
 		test_fail
diff --git a/tests/btf_vmlinux.sh b/tests/btf_vmlinux.sh
index e3c00502bdfeef32..dd135f7e1a460698 100755
--- a/tests/btf_vmlinux.sh
+++ b/tests/btf_vmlinux.sh
@@ -116,6 +116,10 @@ fi
 # btf_gen_all should produce at least as many types as the basic encode
 basic_types=$(bpftool btf dump file "$btf_basic" 2>/dev/null | wc -l)
 all_types=$(bpftool btf dump file "$btf_all" 2>/dev/null | wc -l)
+if [ "$all_types" -eq 0 ]; then
+	info_log "skip: bpftool cannot parse btf_gen_all BTF (too old or missing features)"
+	test_skip
+fi
 if [ "$all_types" -lt "$basic_types" ]; then
 	error_log "FAIL: btf_gen_all produced fewer types ($all_types) than basic ($basic_types)"
 	test_fail
-- 
2.56.0

