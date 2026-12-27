Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798388811;
	b=HY9bf4oTqtA9xGe98b74naE49yUd1ZfoBax4gUe1LF3MxmmI1dfWvYZzaat6J0faaJk+
	 /aVAlQ9533aeqfx33yDLMizITdHbeSOrcl7EyvGZDoEFrm4u/1g4GG4DayF66EL5o/37E
	 +HBqFaZ9IoMMlIjwmWGwAg85HZDiul46AWk9/n3l+/hdwBR3L+edNRm7+7UsrVHHyl0eK
	 eGxVx7uqw3S5uIeCGJURTCpDuDBdQvWZ8owEGgTInx473d5Mnwe3XNuNIx0bw2lzZ8EGg
	 MVMpp9iJYdQIiwLs8H7s95qemsv6Hy80zUxUaNdEeJkn5YO6fF6aNuGRYVkk/2kSCRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798388811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KAiigL3wkxUwa5pPjQwSyzVieQ/pE9MMTzsuekbf3Yg=;
	b=XJv7hwYnU7C19mPjakcJ0g0ShvMD3mhpqfI/F4TUtP/Y7+xiIp5GaTmdwoPAPvYaHsQX
	 9Yd9xCgYSRPnGCbwZOlJF85fcwS/kozdSu8vAvz88zxIQtt4f78OAosRAUpzKUza+8ZMK
	 9pHZG9S92Uf9yBaE43q8DIp/lPF1znQ/xoeZ1MJ3x3o6ML3zeje1Fvz2gdVmHx6PXtivj
	 l7E94+5iFfZs+bl+ySV1c0mtGuiHMdydFfhCjm6R0w5zTbuwG9ng6HRvKa8UoSsnRb8vz
	 tMXSKznhD9w/nTizgSbOHL0SWZMosQ4Izx4TwRqWFGXQfE1LcnilHqVcDpK7ewL7ZKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GeD2QKzW;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CEB7606A31A
	for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 16:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CEB7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GeD2QKzW
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3c344338b16so40937761fa.0
        for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 08:26:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798388809; x=1798993609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KAiigL3wkxUwa5pPjQwSyzVieQ/pE9MMTzsuekbf3Yg=;
        b=GeD2QKzWQrH2JV9VqUgcATKR1cMePkl7o9x4BCs8ReHosfM1/nCzb9cWxcYZzxhxEE
         sRBMKQPhn65+du6NK0XwfYVx7NYogmion+qxJOpaUD8xah4W1OnphE8R0w4fnM+WGxoP
         6oDDG6nXJa4tNnDZRyeGFNq4BCtUb/GLbyxY3tZagyw4i6j3BGBeu94T64nhIi1dnvvI
         mAVNo79+v13aCfbAOtbnBu5c+FfwzCYCZvQSuB9dVxXFxZi3mRUU5hapnAgVBc5Yc84K
         NnPCzOCLi43mmiCYCnr33YZ66bHddKjgahbk9/2dWQHGVEdtSzbfgppJc+eFkw6A+37B
         XZFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798388809; x=1798993609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KAiigL3wkxUwa5pPjQwSyzVieQ/pE9MMTzsuekbf3Yg=;
        b=Ih+TimZ1iv7r+hxMf545hd6yhson33F/8YAhYu9iFwryHeESG9h+kOBiS1/FwUrdFH
         Y7GH3v43C1sIhuaZRmpm7TY3eitYwegsStAPVtB5plDjFu8JEbnCkP04W38TEadUsjpY
         Yp6vVYJiEim8XqExglgSqA7F46AbQv2zR8kDRnurDuDOG+4BRutx3OK9Uxurf5jkCrth
         kVDxY9LV5TPjxWKEEuOZs5UYlmpTg6O+Wfx6AkTyz12FIoBuTd0ljH8svaVxqE3I60iQ
         EzofaPbwc+YclRvOl+5DKoBOi5g1UaZ59BJPZhuT5OPLULBuzKRVm5gMQobvAv0uy5CJ
         V2eg==
X-Gm-Message-State: AB4q+uGJyyqvX2VB6Sw8oeDoxN6a74w7S99PZNRH84HdC+YgJk1H4khk
	f65xf+UF7fLJmbKatwlAgnioeFE5mGYjKcggGjaMDz/yUVaj9cByO9ugEyNq+lXpCwo=
X-Gm-Gg: AZFdTZd07id1k0trGRarYzwm561TC6PLJDc/y/s+77Ud63DIWTTvfF2w3OLKJQatXNU
	Q1HwXP+KKqqZQNW7lxXeFBd8f+CfmQwNaBPQnQlwjAizbxupN1dD0gwYuYFGNe62sYJS+WMxCUh
	ehpBO4reaXLcYXYn0yBqf/XHCK4Yq8Y/n+8MH7W6rQpHWpX0nEA9dWdGW/e0CGhbhVrvKCZA11V
	MA25IIExRLCwUCw0E3cH/Wa5GdIoFJaCm2udcK+Odj0QbnO84wxHLI5thlMAmZYa4NbIykQlnvN
	Izye+ujq5fM93jmMie4rQAMq1B+aVObMbYTNVF2AjiTxJLhWLPisDubbmxjF08p6ADJWR2/1RLg
	n02eZq8wmqZ011XsFwgfCJ4eHxn9v6J9bPpAqFMF6ZJwi7IS/jeSJtimXQuHxfNg9ewyEWXzhen
	fwBkwoO7PZR+YFYl1y+qM+Gb7eFmtaoRg+mWbxvwsuv3LAci0tL/XccT/Tqff3IgWKwtc5LhYHv
	WQeoGZSn+mZ3/0O2q82qgJH/h+yT9cCyYISyLJPyXG2fOYLiaRRyGlOpB5f2esXwPr9izfxeZFZ
	SYWheQ8zSWAz3KUtdNU7nmPZnCFDC8hooX7QdyorhxmInkymfg2YVqWFjhoN98iuVeY3bFynGCx
	5BqV1XCxm5Q5wSFOTyoX515W+98ZMpBD3Er3QsjaS5F1DxpiQFJEs
X-Received: by 2002:a2e:bc1e:0:b0:3c7:c3ee:f199 with SMTP id 38308e7fff4ca-3c7c3eef2e2mr9940151fa.7.1798388808930;
        Sun, 27 Dec 2026 08:26:48 -0800 (PST)
Received: from localhost.localdomain ([80.247.205.32])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bf722cbe44sm58848101fa.1.2026.12.27.08.26.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:26:48 -0800 (PST)
From: Ichimoku Kagenou <elmokinghamae259@gmail.com>
To: dwarves@vger.kernel.org
Cc: acme@kernel.org,
	almagui@kernel.org,
	Ichimoku Kagenou <elmokinghamae259@gmail.com>
Subject: [PATCH 4/4] tests: Add regression test for void qualifier size and struct decl tags
Date: Sun, 27 Dec 2026 11:25:51 -0500
Message-ID: <20261227162552.35944-5-elmokinghamae259@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261227162552.35944-1-elmokinghamae259@gmail.com>
References: <20261227162552.35944-1-elmokinghamae259@gmail.com>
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

Add a self-contained test (POSIX sh + python3) that builds a minimal
synthetic raw BTF file containing a `const void` type (type == 0) and
struct BTF_KIND_DECL_TAG entries with component_idx -1 and 0, and
checks `pdwtags -F btf` output and stderr warnings without requiring
clang, gcc >= 16, or bpftool.

On an unpatched build, the test fails because struct decl tags are
dropped as "unknown BTF id 2"; under AddressSanitizer, the `const void`
entry also triggers the tag__size() heap-buffer-overflow.

Signed-off-by: Ichimoku Kagenou <elmokinghamae259@gmail.com>
---
 tests/btf_void_and_decl_tag.sh | 89 ++++++++++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)
 create mode 100755 tests/btf_void_and_decl_tag.sh

diff --git a/tests/btf_void_and_decl_tag.sh b/tests/btf_void_and_decl_tag.sh
new file mode 100755
index 0000000..ab2e6f8
--- /dev/null
+++ b/tests/btf_void_and_decl_tag.sh
@@ -0,0 +1,89 @@
+#!/bin/sh
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Verify BTF loading/printing for:
+#  1) BTF_KIND_CONST pointing to void (type == 0) in tag__size()
+#  2) BTF_KIND_DECL_TAG on a struct (component_idx == -1 and >= 0)
+
+. "$(dirname "$0")/test_lib.sh"
+outdir=$(make_tmpdir)
+
+trap cleanup EXIT
+
+title_log "BTF void qualifier size and struct decl tags."
+
+if ! command -v pdwtags > /dev/null 2>&1; then
+	info_log "skip: pdwtags not available"
+	test_skip
+fi
+
+if ! command -v python3 > /dev/null 2>&1; then
+	info_log "skip: python3 not available"
+	test_skip
+fi
+
+btf="$outdir/test.btf"
+out="$outdir/pdwtags.out"
+err="$outdir/pdwtags.err"
+
+python3 - "$btf" << 'PY'
+import struct
+import sys
+
+strs = bytearray(b"\x00")
+def add_str(s: str) -> int:
+    off = len(strs)
+    strs.extend(s.encode("ascii") + b"\x00")
+    return off
+
+types = bytearray()
+def add_type(name: str, kind: int, size_or_type: int, vlen: int = 0, extra: bytes = b"") -> None:
+    name_off = add_str(name) if name else 0
+    info = (kind << 24) | vlen
+    types.extend(struct.pack("=III", name_off, info, size_or_type))
+    types.extend(extra)
+
+# 1: int (signed 32-bit)
+add_type("int", 1, 4, extra=struct.pack("=I", (1 << 24) | 32))
+# 2: struct s { int x; };
+add_type("s", 4, 4, vlen=1, extra=struct.pack("=III", add_str("x"), 1, 0))
+# 3: decl_tag "struct_tag" -> struct s, component_idx = -1
+add_type("struct_tag", 17, 2, extra=struct.pack("=i", -1))
+# 4: decl_tag "member_tag" -> struct s, component_idx = 0 (unsupported on non-func)
+add_type("member_tag", 17, 2, extra=struct.pack("=i", 0))
+# 5: const void (type == 0)
+add_type("", 10, 0)
+
+hdr = struct.pack("=HBBIIIII", 0xEB9F, 1, 0, 24, 0, len(types), len(types), len(strs))
+with open(sys.argv[1], "wb") as f:
+    f.write(hdr)
+    f.write(types)
+    f.write(strs)
+PY
+
+if ! pdwtags -F btf "$btf" > "$out" 2> "$err"; then
+	error_log "FAIL: pdwtags failed on synthetic BTF"
+	cat "$err" >&2
+	test_fail
+fi
+
+if grep -q "unknown BTF id 2" "$err"; then
+	error_log "FAIL: struct decl_tag was dropped as unknown BTF id"
+	cat "$err" >&2
+	test_fail
+fi
+
+if ! grep -q "component_idx 0 for non-function BTF id 2 is unsupported" "$err"; then
+	error_log "FAIL: expected unsupported component_idx warning for non-function"
+	cat "$err" >&2
+	test_fail
+fi
+
+if ! grep -A 3 '/\* 5 \*/' "$out" | grep -q '/\* size: 0 \*/'; then
+	error_log "FAIL: unexpected size for const void type"
+	cat "$out" >&2
+	test_fail
+fi
+
+info_log "const void size and struct decl tags: ok"
+test_pass
-- 
2.47.3

