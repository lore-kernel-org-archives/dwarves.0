Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193586;
	b=wJzjuAzBX4LEymKZ40CHHC6nv+LILf0wIbI2jchdmaIMhzAM8/EiIiBxJBqIooeYUvCf
	 ER24Wuq38ZRtkloVWvFbCM0Ny8WpUn8qZswVa1reZcRwGg4SUN946dgFgZdufLxBOhKHq
	 ux1kzO8JNXE/Hkd2IP4AXb7y1Qmq38ybRO4B0M6AkzJWEYAVeD1chLMA6CJlJ+yfpIicF
	 9hBzfllD3VtNnpyQRD31Xl8ajhYXRs/B+v2mcXON1h2agnGOoRrU5fdwh1bGCc2CzC4QW
	 SrI1cwDCjE+e1Dj2MpSwpn3+wuvTqRkHZwFaPGWUgXbGUl59D/5/UeFSVyvOUj0DN6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193586;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=upBZJlQH8IEbM8hcc+bDXUFALKSOamzBH5h3yfR1Uxo=;
	b=oA594/5Voa2zlordKEdLeRVFMUUT17p3hR/V6pxmVvh0Q606hV3eM+muBGwQnFJPrG1M
	 hrNUWwKfNmgF57eCrxnW1MCDtBTOb47khSDgHbrA3JcDKxcqbRkYjXp2Nwy4CbLsU8q5x
	 td5DkRewyWA9XeLOI1RzBbMuJ1jWFjV7KF26ejbBc2W8DwGoJR6KZJporpCZCaGoHwox0
	 3hugNg3m2jfe4nqbrG7q3Z9MKiC6z0swZgNVK+O8xKW8g+H99cvZkkJ5r0RWmjUCgdAS1
	 pMDBVQu9Asx5BrVX2SFSnxFsOoxx/2rsKDci6xaGPgTirUXuL91zjc1dAVvTEo8Tvww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C6b9V4Ok;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FCFC606A31D
	for <dwarves@vger.kernel.org>; Sun, 13 Dec 2026 20:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C6b9V4Ok
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6A281F01562;
	Sun, 13 Dec 2026 20:26:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193586;
	bh=upBZJlQH8IEbM8hcc+bDXUFALKSOamzBH5h3yfR1Uxo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C6b9V4Ok6CGGFglQ071XG/lvDx5ZGZM7qtwP8uSO8TP8B7eshMRcrCi4cooOPfxB3
	 SFu6yeEQnNlDT0KOBtDUHVS5QaLnEVlXxNwqnZiyy9CpgIdS6JNsikvbhDmDz4MkTR
	 1GpKSBYHzBxj82RYe+HRXw6/V+T9dgQlY0IEc3FCHGlclCHRf6rhb5K88ByTjuANtc
	 2o/9f4zbldEQ8iqHFA+h542Jl/RKzPIsNn2cecIATZf4TuPYte4F6tIXE3dGQTM+ef
	 7zV44bJvLrqMLPcgMnX/jDWl8KLA8AkPYx6eUU27ZoTTkBdJd4LKZVq7Fk2jSbWYr+
	 pSOnFvdpeftcQ==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Alan Maguire <alan.maguire@oracle.com>
Cc: Jiri Olsa <jolsa@kernel.org>,
	Clark Williams <williams@redhat.com>,
	dwarves@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Stephen Brennan <stephen.s.brennan@oracle.com>,
	Alan Maguire <almagui@kernel.org>,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v1 2/6] tests: Fall back to DWARF4 when readelf cannot read the DWARF5 fixture
Date: Sun, 13 Dec 2026 17:26:06 -0300
Message-ID: <20261213202610.15140-3-acme@kernel.org>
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

The composite-location subtest added in 9722a4b6ca771c28 builds its
fixture with -gdwarf-5 and fails the test if readelf cannot dump it.
Clang emits DW_FORM_strx1/addrx (37/27) there, which EL8/EL9 readelf
(2.30/2.35) exits 1 on ("Unrecognized form: 37") even though the DWARF
is valid, before pahole ever runs.

Try DWARF5 first, as upstream, and fall back to DWARF4 only when
readelf fails on it: DWARF4 still emits the DW_OP_piece location in
forms old readelf parses, so the subtest still runs on EL. Warn under
VERBOSE when falling back, and skip this subtest only if readelf
reads neither version.

Fixes: 9722a4b6ca771c28 ("btf_encoder: skip variables with composite DWARF locations")
Cc: Stephen Brennan <stephen.s.brennan@oracle.com>
Cc: Alan Maguire <almagui@kernel.org>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tests/btf_datasec.sh | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/tests/btf_datasec.sh b/tests/btf_datasec.sh
index ed3c1a7c43332ef6..d5ea8c9913e5ad9d 100755
--- a/tests/btf_datasec.sh
+++ b/tests/btf_datasec.sh
@@ -216,9 +216,18 @@ if ! "$CLANG" -g -gdwarf-5 -O2 -fPIC -shared -o "$bin" "$src"; then
 	test_fail
 fi
 
+# Prefer DWARF5, but old readelf (EL8 2.30, EL9 2.35) exits 1 on its
+# indexed forms (37/27) despite valid DWARF; DWARF4 still emits the
+# DW_OP_piece location in forms it parses, so fall back to DWARF4.
 if ! dwarf=$(LC_ALL=C readelf --debug-dump=info --wide "$bin"); then
-	error_log "FAIL: could not read split variable fixture DWARF"
-	test_fail
+	verbose_log "WARNING: readelf cannot read DWARF5 indexed forms (37/27), falling back to DWARF4"
+	if ! "$CLANG" -g -gdwarf-4 -O2 -fPIC -shared -o "$bin" "$src" ||
+	   ! dwarf=$(LC_ALL=C readelf --debug-dump=info --wide "$bin"); then
+		# Built before pahole runs, so a readelf reading neither
+		# version cannot verify the precondition: skip, not fail.
+		info_log "Composite DWARF location: skipped (readelf cannot read the fixture DWARF)"
+		test_pass
+	fi
 fi
 
 # Only check BTF when the compiler actually emitted a composite location
-- 
2.56.0

