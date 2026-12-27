Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402143;
	b=RgpL0o8on7bSdwd3QMPWF6aFbUq1jPivV9GSlxhgXwg2sgbZyBqKe488TTZiP9cBIaCM
	 UOPxaL02TrSUNsoWZK6rE76Sks9gS5H8EOFuuKtNvFFRPVpqWdxJEmRalhekldk+ZxWqX
	 hWbKwJWB5FBBYp+Y4uZ2q+OK4G19wmGpddU6qJ5zi95Cvj9Tuc6wyraJzA2z2YPXFW/xi
	 T/jCWkZ7LiDIHxbqcjAaK0GuUEaIXR2MY2hDN+s+XkBlF8iHIYZxWqDAlqvMNDeQwnQSU
	 rgg4A+0I3UUFY9ZQ9urkrZdVsqfgDnEZOfUoafe9OBen8YnL+Hk9hdTVgN9nvgZ91BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y/0IpzLZkT09x4ZXPKqgMo86JRtjmCd+oYJ2P8oAoPE=;
	b=fk88Hqav/vynuKKfqg91MTQjxU5znV2aejU09ipYC6AowYTSFrKWDjLZ3O/5irkLQZRT
	 beQQKT13JVUVrfgAf7BcKWunIjB8F+9bwvj78m6jku6ATC/44XZT3IocJ1nVuRc5L3/nq
	 4Quf1xfgJo9jadXnxcUd5zhM2qrA1f0U3S/d7TF6lZe3GCW5IfIQV8pKdiqKBCN3ga9bs
	 MY74CWBOE45OvnGu+ApphDUh2Yj0zQ78EehlXnT5a5NHHoNgU5LEjKRzE277Ga4rjJa5K
	 O+pHk9bQsOCLqZY/HsIlA5DyEy3lp5w+IO6Fe/wB9qDDWky1iBlp53vAYgxTq5FypCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bR2VCjM9;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ECBB606A31A
	for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 20:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ECBB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bR2VCjM9
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3c31b235ab3so36215041fa.0
        for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 12:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798402141; x=1799006941; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y/0IpzLZkT09x4ZXPKqgMo86JRtjmCd+oYJ2P8oAoPE=;
        b=bR2VCjM98Lz8tO51KE8nkgM9SJc46/4XXC6gHSSk4ryXqi38qUJMlSKW3lHwgTo5Wr
         aH16QaKFgt9Q7B86XPdt5RsrmQYMzEZdFG7pWhI6WsApzQH980Ce2Y17A1hpLBeNbSKw
         MTReeTPdmDoFnZXbNzeN02IfrSfU4d3+b391lIr8v+UkNegjiBPuGIro/IUwSDB7Fs+o
         kSxfYCM2dxHc3tmSebwZbAvv1xV9r1WMf4juQZf2CIsWo9CfXLnSHG7sMPjNcbVvSPqv
         qQWfo7095CVnXWig1b0j1dm3+RJcbTtJm4bYj5Xoz86qIMF/erLMqOoMIfrlcWwjBKNU
         OSCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402141; x=1799006941;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y/0IpzLZkT09x4ZXPKqgMo86JRtjmCd+oYJ2P8oAoPE=;
        b=H0B+qo/WGNdozlxQbl031wJHbfDDuAKsO60TDP6tYLmp1hTBI8yGVIOiHIJxIysBAH
         mMY9wdq04OIXNYvC3Pej2+UkCkQ9XFBqRraTG/EnD4mxopF+Tf25eu3h7VYUbOT5BfbC
         bSRecxIu57d3EX5Dl2E+MgGlXbOnLhnwtMYDE6KCmzgPmjoCOpGpasJG0/t0f93Nr6mu
         baSCnJrqIsaB0on7Bc3TgfvWDniXwNVX1O3wxfRY8xqHA11GJDzjiIViw4XhC94o95Dq
         xuanHybnoH7OJjkKAOogQi4sE9TYfs1tuj+fGcQXX6ZDAcEpGM/AlLZMT0+Niup6IuHZ
         UmSA==
X-Gm-Message-State: AB4q+uFWMxj27KgRkJR+UhwaHEB5VT0l2G5kUQzgObvyBz6g+MdR5sWh
	cF8HCO4AxJYtxkswYFOxIVOj+78gMsnu4AZyhbCiiDUZ6cTqSXJhSfxaRPDZMjb6y4Y=
X-Gm-Gg: AZFdTZcJ8rmp9d+z6cDpgh+gO07AL9ivHVENLck5X9ymtbd4118DvuYW7d+fd08MPKv
	F1/8Npjam2+K1GGtav4wLTL7DULLyA7sqvNCEKt85JOaQV5k1Wn2DTY4FQRQk48W1d0SIGtzlPu
	Xh9FVCp9Ak+mlr5dqdmGCwu7NpfDNenOpHxfahhhET+e1HszhefPtPWnnniXrsLVTm+5yKthZA6
	ZflNykThttCHqmupHZdQ5FhUvP0dBVGULJU7u9/FSVxxmm/kgzTaJxSmu4S82C3XmhSyJ3bOPnL
	mZs7wwZKR0tP3QQMsby3Fx2rt2Vls1ZLdnBlnYmPdXGYxLRmxUhcXgvkRuJQa4UNfBGIeUK6ZFP
	4eP0yiZzb63a/TlW/wcL90g2tgA2ununG+fxYzJKf+Pc6G+3G7534t3akpbkRC5RnCnzHs/Ws8n
	HIkrbL4sQkfTVYn/4FqDQrBBlSAUqguuadUr5dJk8Fypp4Qgf17YuWSqI95LjzZl81uW4IFedbg
	b+XcP883GPC9nsXTcm4YSO6MhEr5es6Fs8rUXJOU8d1qAn0S+J1kGnu2aIr1oiFYSFjx4mcdNZe
	la5kHMdgEXlnQTBhuUJqGNbdlExSRNY8jRWk1XofPsLSHNfqpzv7D8N2Q7bKz4Ke2TAsKCcxHHV
	JuOLsUz8Vo8PzkOY9D1IdqewMhrLXxTz2b0cAoaOW1QenTumIGxVfFLPuENnIxmOZl99F32oYzr
	2x
X-Received: by 2002:a05:6512:3983:b0:5c5:5a6b:801f with SMTP id 2adb3069b0e04-5c59ec2cc1emr3508978e87.23.1798402141080;
        Sun, 27 Dec 2026 12:09:01 -0800 (PST)
Received: from localhost.localdomain ([80.247.205.32])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5dd1325e0sm1603440e87.53.2026.12.27.12.08.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:09:00 -0800 (PST)
From: Ichimoku Kagenou <elmokinghamae259@gmail.com>
To: dwarves@vger.kernel.org
Cc: acme@kernel.org,
	almagui@kernel.org,
	linux@alanderk.com,
	Ichimoku Kagenou <elmokinghamae259@gmail.com>
Subject: [PATCH 6/6] tests: Add regression test for Rust DWARF foundation fixes
Date: Sun, 27 Dec 2026 15:08:34 -0500
Message-ID: <20261227200834.94025-7-elmokinghamae259@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261227200834.94025-1-elmokinghamae259@gmail.com>
References: <20261227200834.94025-1-elmokinghamae259@gmail.com>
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

Add a self-contained test (skipped when rustc is unavailable) covering
DW_AT_linkage_name loading, long generic parameter formatting in
pfunct, non-member tag preservation in type__sort_by_offset(), per-type
offset sorting across merged C+Rust and Rust+C CUs, and tag__size()
preserving size 1 on a Rust enum with variant_parts.

Signed-off-by: Ichimoku Kagenou <elmokinghamae259@gmail.com>
---
 tests/rust_dwarf_foundation.sh | 192 +++++++++++++++++++++++++++++++++
 1 file changed, 192 insertions(+)
 create mode 100755 tests/rust_dwarf_foundation.sh

diff --git a/tests/rust_dwarf_foundation.sh b/tests/rust_dwarf_foundation.sh
new file mode 100755
index 0000000..3c3e608
--- /dev/null
+++ b/tests/rust_dwarf_foundation.sh
@@ -0,0 +1,192 @@
+#!/bin/sh
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Verify foundational Rust DWARF handling:
+#  1) DW_AT_linkage_name loading in function__new()
+#  2) type__sort_by_offset() keeping non-member tags (methods) in place
+#  3) per-type reorders_offsets tracking across merged C + Rust CUs
+#  4) tag__size() not applying C++ EBO size-0 heuristic to variant_parts
+#  5) dwarves_fprintf buffers not truncating long generic parameter types
+
+. "$(dirname "$0")/test_lib.sh"
+outdir=$(make_tmpdir)
+
+trap cleanup EXIT
+
+title_log "Rust DWARF foundation fixes."
+
+CC=${CC:-cc}
+LD=${LD:-ld}
+for tool in rustc pahole pdwtags pfunct "$CC" "$LD"; do
+	if ! command -v "${tool%% *}" > /dev/null 2>&1; then
+		info_log "skip: $tool not available"
+		test_skip
+	fi
+done
+
+cat > "$outdir/test_rust.rs" << 'RS_EOF'
+#![no_std]
+#![allow(dead_code)]
+
+use core::marker::PhantomData;
+
+pub struct ReorderedGeneric<T, const N: usize> {
+    pub a: u8,
+    pub b: u64,
+    pub c: u16,
+    pub d: u32,
+    pub e: u8,
+    pub arr: [u8; N],
+    pub marker: PhantomData<T>,
+    pub unit: (),
+}
+
+impl<T, const N: usize> ReorderedGeneric<T, N> {
+    #[inline(never)]
+    pub fn sum_fields(&self) -> u64 {
+        self.a as u64 + self.b + self.c as u64 + self.d as u64 + self.e as u64
+    }
+}
+
+pub enum TinyOpt {
+    None,
+    Some(()),
+}
+
+pub enum MyResult {
+    Ok(u64),
+    Err(u16),
+    Empty,
+}
+
+pub struct TuplePair(pub u32, pub u64);
+
+pub struct ImplA {
+    pub v: u32,
+}
+
+pub struct OuterVeryLongGenericContainerTypeNameForBufferTruncation<A, B, C> {
+    pub first: A,
+    pub second: B,
+    pub third: C,
+}
+
+pub struct InnerVeryLongGenericPayloadTypeNameForBufferTruncation<X, Y> {
+    pub left: X,
+    pub right: Y,
+}
+
+pub type DeepType = OuterVeryLongGenericContainerTypeNameForBufferTruncation<
+    InnerVeryLongGenericPayloadTypeNameForBufferTruncation<u64, MyResult>,
+    ReorderedGeneric<ImplA, 4>,
+    TuplePair,
+>;
+
+#[inline(never)]
+pub fn use_all(
+    r: &ReorderedGeneric<ImplA, 4>,
+    t: TinyOpt,
+    m: MyResult,
+    d: &DeepType,
+) -> u64 {
+    let x = match t {
+        TinyOpt::None => 0,
+        TinyOpt::Some(()) => 1,
+    };
+    let y = match m {
+        MyResult::Ok(v) => v,
+        MyResult::Err(e) => e as u64,
+        MyResult::Empty => 2,
+    };
+    let _ = (d.first.left, d.second.sum_fields(), d.third.0);
+    r.sum_fields() + x + y
+}
+
+pub mod mod_a {
+    #[inline(never)]
+    pub fn work(x: u32) -> u32 { x + 1 }
+}
+
+pub mod mod_b {
+    #[inline(never)]
+    pub fn work(x: u64) -> u64 { x + 2 }
+}
+RS_EOF
+
+cat > "$outdir/c_anchor.c" << 'C_EOF'
+struct c_anchor {
+	int	x;
+};
+
+struct c_anchor g_c;
+C_EOF
+
+if ! rustc --edition=2021 --crate-type=lib --emit=obj \
+     -C debuginfo=2 -C symbol-mangling-version=v0 \
+     "$outdir/test_rust.rs" -o "$outdir/rust.o" 2>/dev/null; then
+	error_log "FAIL: rustc compilation failed"
+	test_fail
+fi
+
+if ! $CC -g -c "$outdir/c_anchor.c" -o "$outdir/c_anchor.o" 2>/dev/null ||
+   ! $LD -r "$outdir/c_anchor.o" "$outdir/rust.o" -o "$outdir/c_plus_rust.o" 2>/dev/null ||
+   ! $LD -r "$outdir/rust.o" "$outdir/c_anchor.o" -o "$outdir/rust_plus_c.o" 2>/dev/null; then
+	error_log "FAIL: C/link step failed"
+	test_fail
+fi
+
+# 1) DW_AT_linkage_name + 5) long generic type buffer in pfunct
+pfunct_out=$(pfunct --all "$outdir/rust.o" 2>/dev/null)
+work_links=$(echo "$pfunct_out" | grep -c 'work(.*linkage=_RNv' || true)
+if [ "$work_links" -lt 2 ]; then
+	error_log "FAIL: expected DW_AT_linkage_name for both mod_a::work and mod_b::work (got $work_links)"
+	test_fail
+fi
+info_log "DW_AT_linkage_name: ok"
+
+if ! echo "$pfunct_out" | grep -q 'OuterVeryLongGenericContainerTypeNameForBufferTruncation<.*TuplePair> \* d'; then
+	error_log "FAIL: long generic parameter type was truncated in pfunct output"
+	test_fail
+fi
+info_log "dwarves_fprintf buffer size: ok"
+
+# 2) type__sort_by_offset() must keep sum_fields after data member 'unit'
+pdw_out=$(pdwtags "$outdir/rust.o" 2>/dev/null)
+rg_block=$(echo "$pdw_out" | awk '/^struct ReorderedGeneric</{f=1} f{print} f && /^\}/{exit}')
+unit_ln=$(echo "$rg_block" | grep -n 'unit ' | head -n 1 | cut -d: -f1)
+sum_ln=$(echo "$rg_block" | grep -n 'sum_fields<' | head -n 1 | cut -d: -f1)
+if [ -z "$unit_ln" ] || [ -z "$sum_ln" ] || [ "$sum_ln" -le "$unit_ln" ]; then
+	error_log "FAIL: sum_fields moved before data member unit (unit_ln=$unit_ln sum_ln=$sum_ln)"
+	test_fail
+fi
+info_log "type__sort_by_offset keeps non-member tags: ok"
+
+# 3) merged-CU C + Rust must still sort Rust TuplePair without BRAIN FART ALERT
+merged_out=$(pahole --btf_features=force_cu_merging -C TuplePair "$outdir/c_plus_rust.o" 2>/dev/null)
+if echo "$merged_out" | grep -q 'BRAIN FART ALERT'; then
+	error_log "FAIL: merged C+Rust CU triggered BRAIN FART ALERT on TuplePair"
+	test_fail
+fi
+m1_ln=$(echo "$merged_out" | grep -n '__1 ' | head -n 1 | cut -d: -f1)
+m0_ln=$(echo "$merged_out" | grep -n '__0 ' | head -n 1 | cut -d: -f1)
+if [ -z "$m1_ln" ] || [ -z "$m0_ln" ] || [ "$m1_ln" -ge "$m0_ln" ]; then
+	error_log "FAIL: merged C+Rust CU did not sort TuplePair members (__1=$m1_ln __0=$m0_ln)"
+	test_fail
+fi
+# Also verify Rust-first merged CU still prints C struct cleanly
+c_out=$(pahole --btf_features=force_cu_merging -C c_anchor "$outdir/rust_plus_c.o" 2>/dev/null)
+if ! echo "$c_out" | grep -q 'int.*x;'; then
+	error_log "FAIL: Rust-first merged CU dropped C struct c_anchor"
+	test_fail
+fi
+info_log "merged-CU per-type offset sorting: ok"
+
+# 4) tag__size() must not apply C++ EBO size-0 heuristic to TinyOpt
+tiny_end=$(echo "$pdw_out" | awk '/^struct TinyOpt \{/{f=1} f && /^\}/{print; exit}')
+if ! echo "$tiny_end" | grep -q '/\* size: 1 \*/'; then
+	error_log "FAIL: expected /* size: 1 */ for TinyOpt, got: $tiny_end"
+	test_fail
+fi
+info_log "tag__size variant_parts EBO guard: ok"
+
+test_pass
-- 
2.47.3

