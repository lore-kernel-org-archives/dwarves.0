Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402133;
	b=JbfItXJgZ+VEZkPhqaq7EEN/KROJhYkw+WpakUfHIYYep1YavtwyDs4i1rGohCYqtldy
	 9GcS9W2RN/zNXxfSVojhqqVI7l6W3KAWI6X1qoupsye+JPwr4qEbLa57ilFyPJAyT7opC
	 5TQmCYziKVPY0ZwPNLRE5xPx+l2pgxF5vyVpP8LmWx70XzoOgGzYlGxdI8OLSMe+SQbkx
	 isZM9wbaQjHIDBw9vFY85hPmtbG8UU6ZvbkOXA+5k2iE8DrBXzBLROCBoEf8B0bWtlIkD
	 ByQ0upPKaklARfmrMdz5XwAeUwbLndfJ3HONUjsoX2Zxe9f0EDeQSc14veO38Gl+coA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SGADNL5ZN3sO90nMbkQoDMt6QY4nBTVFBBLETH6lklc=;
	b=SkgykJ+NMFgYzoSgnQpw2M6KM/xwYcBGm+j+nWyaKrqchShTfSZjZsB8rgjj5fco8Dft
	 c7lGpPcfLKtq5umJyCooHoMPMS3atAu8e+8I9Rdmqhh8kYPo3grUpRVTxsMEDsJKXINBE
	 L7TbwdFEA8CaZv1UgOmxHkxikkL4H6e4T1aLXii3N4Cpk1tOL/zxXst+xY2vHJ6zFrmhm
	 SNRt9TerWFoNxNJhRvhVBTYP4t6vIW0mYwyX8aQoQJ7t5DVFxWgOUidOoGuvyt+7IetFE
	 XjG2RknwRXxx4sQPaM3lbXSn6g7zspuK9QffZaRdikf88aosWHs+5JM90oDMdULSKgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQsleUCX;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9240D606A31A
	for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 20:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9240D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQsleUCX
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c5d07c1fbeso1520403e87.2
        for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 12:08:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798402131; x=1799006931; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SGADNL5ZN3sO90nMbkQoDMt6QY4nBTVFBBLETH6lklc=;
        b=vQsleUCXdY2wzmYrkzu+mCPeVMR2wQ/16ooa1UXHeQ910GrY3z+4ZOOpLRmp4laZmP
         vzYQS8FdpiVY6n9pa5Vge1EiGpVQjkKl1WLzk0GR2RGJNvo6l/nPaCeTtE4efgVtP1aP
         ZqcMK1eqXXWj7fzjuYpxLPchcv33uxEAMJLW+TWMVQL7vyuKfPH9JaEgX7XCK5anv0Sr
         nz2DXKXPr3n/uG82GxQ7IWs42njqNCjfyS3x1MUTzkcIWIRPiTUFgx2xiU+xXWhMxNE/
         Yi8BB60rqkgrVHL4K8HA+DquToeGbESxbLnyzGC2BP2a/Hv3npbOgwWiZz6eVsB9arnR
         rHpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402131; x=1799006931;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SGADNL5ZN3sO90nMbkQoDMt6QY4nBTVFBBLETH6lklc=;
        b=br0uOIRZUi2nl2hJf2ZiLQRIT7a2EP7dJEdix2Bed6l2VHymk0JIBLQt5Tptn9yymJ
         KsVb2SxlkqvntpIYe7jXpzR4VbcpXEPu/ATCDzuCo87P7wjT9CBesP12Nik2Yumn+PWr
         It8zZVmM+ycAYk0lvbwGqJsz007D8SidvCuni86UQBPSDwbakBCnlIXO5AnN9Apf4aRP
         Hy3/YxAJTMuK+u+Wb8sT6PVaHuyaSnqAeiqk1qz8scFgV+wumPeqGC+OuBps4RNJ2DGB
         2wkgIkkBe0VULHKDW6V2VtHpzA8LMHerIyrfvtGz+32EU+gdBQamYGkNO6fV6/+Sra71
         iEqg==
X-Gm-Message-State: AB4q+uFl2cXQZrcIzblTvXEaa/x6Elc8sAkY6bHr/904/bzwdMyoVYe1
	4dYvytzjxNmePhs/GiXYp2cu4BcVN0jniSZfuPgbZewb3VJcb0tde3Cn5zJZCKLgbkE=
X-Gm-Gg: AZFdTZdD0CqNY6lXAyNL/JsGMyAWy1UOeMFqz1G1fRmhh17r6txd+6V6ZxU74yx6Pp1
	l1v/LGdO1VWX6yf5hz3256P+Ct30iR9hWWEh92lA3pCSBNuQgGnh1ZhNgjqds+JnJyBMtNDcTQc
	zTe4MigTiDdOKlbRBVUFnVerJPbgg5nJWwyx5GYOS/pKwtHxap0ri/II3locmU6Nbiq0aVV6jqf
	H6ls7JZI+2KZgbxOgcC1d9xwB4mOose3UBB+7LMaVE+HiaVxyrpxS9If4djxVK2G1em/Ru+bRKN
	FuoOyyq3cPkNAcb2qTq7jgpE91+A7hHKbZ5fXjFVj3ig7alBK8MqfdCiTe2m/j2u9qCxnFRXGfg
	IOqspxbDbrhm+wAsrsdBjGkJmBsgOxuEL6SHgOh3qFUl+FoXLoXrMRp5tYHJFQeAsPJRwN5Y4TD
	O/2tFaGBfxhUWC3RkBCiJzL/PhCq4JykxdAFXhnHYFGpp8pANE+M02frWl5H/EncnmtLIch/58s
	mdn8NWuMs3COvDNM595bQ+8qkfFJzFPP+w6TxwYkI+stthTqaVt8vUQq1ZRxmSGgtgK4Z1pw8xe
	gBRllNpg8Bnx0KX6iML3pkYT8qnDkpfl48KiDMeADhY2QEKZW6+KwE182oNClReg4bWtgYZo6X+
	Y2szjEfPdH3tTjQaG0fDemwV9ubjDw0xO2pRPS8aMOjdIvRuVfN9A
X-Received: by 2002:a05:6512:2209:b0:5c3:9bcb:7f54 with SMTP id 2adb3069b0e04-5c5a3d00ce4mr3611995e87.15.1798402130369;
        Sun, 27 Dec 2026 12:08:50 -0800 (PST)
Received: from localhost.localdomain ([80.247.205.32])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5dd1325e0sm1603440e87.53.2026.12.27.12.08.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:08:50 -0800 (PST)
From: Ichimoku Kagenou <elmokinghamae259@gmail.com>
To: dwarves@vger.kernel.org
Cc: acme@kernel.org,
	almagui@kernel.org,
	linux@alanderk.com,
	Ichimoku Kagenou <elmokinghamae259@gmail.com>
Subject: [PATCH 0/6] dwarves, dwarf_loader, fprintf: Fix Rust DWARF foundation bugs
Date: Sun, 27 Dec 2026 15:08:28 -0500
Message-ID: <20261227200834.94025-1-elmokinghamae259@gmail.com>
X-Mailer: git-send-email 2.47.3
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

This series fixes five foundational DWARF loading and formatting bugs
reproduced with rustc 1.101.0 (several of which also affect C++), and
adds a self-contained regression test:

1. dwarf_loader: Read standard DW_AT_linkage_name (0x6e) in
   function__new(), falling back to DW_AT_MIPS_linkage_name.
2. dwarf_loader: Fix type__sort_by_offset() so it only sorts non-static
   DW_TAG_member entries using a stable O(N log N) qsort with list_head
   markers, avoiding the bogus cast of non-member tags (methods, etc.)
   to struct class_member * and the O(N^3) goto restart loop.
3. dwarves, dwarf_loader: Add a 1-bit reorders_offsets flag in the
   existing 1-bit hole in struct type (offset 158:7; size stays 216
   bytes) and track sub-CU language inside cus__merge_and_process_cu()
   so Rust types in C+Rust merged CUs are sorted without sorting C/C++
   types in Rust+C merged CUs.
4. dwarves: Skip the C++ empty base optimization heuristic in
   tag__size() when variant_parts is non-empty, preserving size 1 on
   1-byte Rust enums such as TinyOpt.
5. dwarves_fprintf: Enlarge stack formatting buffers (tmpbf/tbf/sbf
   from 128 to 512 bytes; namebf/namebfptr from 256/258 to 512/514) to
   match existing 512-byte bf buffers and stop truncating long generic
   and templated parameter types.
6. tests: Add tests/rust_dwarf_foundation.sh (skipped when rustc is
   unavailable) covering all five fixes above.

Base commit: 23e59e8 (origin/master).  Note: this series is independent
of the earlier Phase 0 BTF/decl_tag series, though patch 4/6 modifies a
different condition inside tag__size() in dwarves.c.  Note also that
patch 3/6 addresses the same single-language merged-CU limitation
Alan Derk pointed out on Nov 5 regarding rust_bindgen_replace under
LTO, by switching cu->language per sub-CU while loading DIEs.

Testing on Debian (gcc 14.2.0, x86_64, rustc 1.101.0, mawk, no
bpftool/clang):
- All 6 commits build cleanly via
  `LC_ALL=C ./scripts/build-check-series.sh origin/master`
- tests/rust_dwarf_foundation.sh fails on unpatched build-dbg (exit 1)
  and passes on patched build-dbg and build-asan (exit 0; build-asan
  run directly without tests/tests's `ulimit -v 1572864`)
- `diff -u` of build-dbg vs build-asan pahole output on
  build-dbg/pahole is empty
- `LC_ALL=C PATH=$PWD/build-dbg:$PATH ./tests/tests`: 78/79 pass/skip
  (including new test 72); only test 71 (reproducible_build.sh) fails
  with `bpftool: command not found` and `started -1`

Ichimoku Kagenou (6):
  dwarf_loader: Read standard DW_AT_linkage_name in function__new()
  dwarf_loader: Sort only non-static data members in
    type__sort_by_offset()
  dwarves, dwarf_loader: Track offset-reordering per type for merged CUs
  dwarves: Skip empty base optimization for types with variant_parts
  dwarves_fprintf: Enlarge stack buffers for long type names
  tests: Add regression test for Rust DWARF foundation fixes

 dwarf_loader.c                 | 139 +++++++++++++++++++-----
 dwarves.c                      |   4 +-
 dwarves.h                      |   1 +
 dwarves_fprintf.c              |  12 +--
 tests/rust_dwarf_foundation.sh | 192 +++++++++++++++++++++++++++++++++
 5 files changed, 312 insertions(+), 36 deletions(-)
 create mode 100755 tests/rust_dwarf_foundation.sh

-- 
2.47.3

