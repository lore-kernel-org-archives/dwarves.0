Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509926;
	b=a8Er2RTz+glpz/hd47ATEb1sMpUD+Wg4fVlgpx5lklzWZa75YlAKxEIH+G5G93vHr9Mn
	 Zx9MSspfhcCn4xdDdcBrgFjg6eERCZnid8bniPt0PRE5ciua4z2Md0PCoIuMjpLPHR4+W
	 udqNmFNYsmGuXJ8ilSajC8TnYvcQFxqRybMsWBGaAFO7+zPe07Q5BM0Ma24Uk60X1aXZI
	 GtteP6VnUAicCa27vuUFIH+WGqu7zz8JtHDLQs+VdOosBc1a6ECwg0gS0PZQQr8hlqUu6
	 lUVhzyyhrgUH+8PIzj7yq2XWdGcrayY4R11YneRBHUpQ3PYXIjzjRc3iH+2C+o55kug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jUghepdVNx8PgCqRlSsI7va99Xqkjo/10wJjzbc+rxQ=;
	b=xIETJCCxUSUjiw6rSaZR1nh5rCobd8JuVaZ4fSZZ/euTSeUzqlkABp/BhV4LQoX4Eg3K
	 T30HbX6hWKTh1C0g8cDToJr9NtiRj5I87DkOsj4OuXIKxirROrbfFtFYA+lMWuk9MKMG/
	 RB/AbjTlR8clDF8SMxrIMzg9Hmr3X1af+iNUtbtVJpvRMuFPOJVql64q/h71/QA3fGUIv
	 zV9dfIv1bQmRrlgYlSOu3WsYk0udGMtkZsXNrDxRcYUJV8tb0E1pXQqjsxQ0SOHQUqXj3
	 Dufo5svtxXHx6wqPhRq47kRPGqDoqikEFHIEICBl2dDr5Bcd3tyxWfCr3qNcfHGSxhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTxqL4VF;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D83606A68E
	for <dwarves@vger.kernel.org>; Tue, 29 Dec 2026 02:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73D83606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTxqL4VF
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c5c2755cafso3988443e87.1
        for <dwarves@vger.kernel.org>; Mon, 28 Dec 2026 18:05:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509924; x=1799114724; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jUghepdVNx8PgCqRlSsI7va99Xqkjo/10wJjzbc+rxQ=;
        b=vTxqL4VFFodXyPj6Tw165/3a6d9qhb0clYYHaWa3AgeGEddzAj+04hnat5tsUdBtM7
         z1sDOc2L63CsPEL7vZAJEEolBpXPIE5dRmvDvFaUBAI7/WO9Y4FEYsDCkmjr4Pj/KQhh
         NpSzOOr3zL/7C3wbiTg4Nd/M4YvNWQiWynitO3MRNzp0AL+Njxadw7PE07y0yGJWdMY5
         2dGkZoF4/01AaXUO7/EdOxwA+0ePQSEkDoa4RJuFZjeKE0QTTCJ1uv7ouqcuKRUCYhy0
         cEfTlRfI+qebs4ldfKt9CqPssqSLtr5bYHyOSVjQ0+bDM6QjHCvIW7GkqFheluTIDg6s
         tEMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509924; x=1799114724;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jUghepdVNx8PgCqRlSsI7va99Xqkjo/10wJjzbc+rxQ=;
        b=NiggTwsOCDSHanAUumVK4xCmyEvTHmkgpBYTKkq8LWlDa24Ylur7YDj7C63MNneBgN
         Q25VBaZKPyONhwzvyt0p8lEdHjlWO/Cb8Rb5MDmK6BGfjdE5RNnAEXjWLEq8MAQxktDn
         DELuRqRplqoCNeILmLR57nMY29H4Ygmh95djnft8cM43z9i/KERbfMFvNNQV65DM1Azd
         iKN2AQ4wmvxwG/45hKkkPou0PGZkrFyAVy8/AGw/H0A+kePtphpw2ILurGXHvvwe8dxf
         /mOtojcvb9AicKSDq91G/ydHtS9KWbAp3ROwdIAnPlGlLV//XEMsKQROabvrN2ZzhAFI
         OfFw==
X-Forwarded-Encrypted: i=1; AL+hErFf95N9XKrbQHbfFdHh+FyDz2pnC147xLabarwflvqZ1Zj49T1AtgtrymxNOe1lHlEMTC6lDXge@vger.kernel.org
X-Gm-Message-State: AB4q+uEh6oRagGWbIXQPEyxX2eAE0OMh3jTQz3MUn5kJTjB3VDntAS82
	NXWNZAMOS5r1BQMtHP+u85ZL8kI0ZJJOd5pU6ZEUKGBtrFTmdXgHVoi3
X-Gm-Gg: AZFdTZcDLyhwYBcuIGwODmSwCqK/MGhXsOvRfvOx/jTb0wDri2Pp+DSMk+NziXqa6ur
	4/AaoE+RreokGOCIVw8cakC+fCvzxDnxp4mR70KvLt51xiO8uYCkBfObDjL5DKnbioGsc126mWs
	A0ohMFe/kHCVRprfa9tZcA29lYXK0dk9Zstka3p6zqwXXQhl0c1zFlq72WT4ha+qW5nr9/Id2Qm
	sxGzxY7EOFxo701nr7m19NogzmVeQNn1iTj/YwikaghJ5tBhdXdNNl37ZMTtS7AK8Q6FVSdxwUZ
	5EckCAjziE+RqqDww2jSTTRQNfVsj01pu2T4F7RcbBmsWH7g6ST4/fpVKCRwaM/bOG6JrJCLpUL
	DYgFBWcCHBhI8yakcxNkFGLAAN4t9bNk4BNOhoGpf6WiyRxThdTYRcPxeP53lCalLzHmfNp3GHF
	KqjnkBnvQQeGEWi9eC2+OTxV40BuK5EsFQQYf0U9E4hSYVOmDAy9OgqHCJhrVZp5PKEJDcyS+7j
	KcPoe7TvSUr2OoeLCnk09IgoUStl440fuFJWbRJMaJuX9OOfTNxMIxGO9jG97OxFyp9QJ808XvI
	FYcgvV6Ekq/envjV/yhnw0xisaisvWEjZl/lCvCJ3Wb+S2OdrHdW5G1gWb/qbp00n+z51AaN1pr
	wMhTYHPuwvuOjSGZu5Siu1CyO1nDZ3W2jjwBgbTxiD98Wh5kP7EUY
X-Received: by 2002:a05:6512:3c9b:b0:5c5:cfe1:da83 with SMTP id 2adb3069b0e04-5c5cfe1dbbdmr2458681e87.29.1798509924171;
        Mon, 28 Dec 2026 18:05:24 -0800 (PST)
Received: from localhost.localdomain ([144.31.74.242])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm71375811fa.16.2026.12.28.18.05.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:05:23 -0800 (PST)
From: Ichimoku Kagenou <elmokinghamae259@gmail.com>
To: Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	dwarves@vger.kernel.org,
	Alan Maguire <almagui@kernel.org>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	rust-for-linux@vger.kernel.org
Subject: [PATCH bpf-next 1/2] libbpf: include FWD-safe 1-hop member signature in btf_hash_struct()
Date: Mon, 28 Dec 2026 21:05:16 -0500
Message-ID: <20261229020518.52512-2-elmokinghamae259@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229020518.52512-1-elmokinghamae259@gmail.com>
References: <20261229020518.52512-1-elmokinghamae259@gmail.com>
X-Mailing-List: dwarves@vger.kernel.org
List-Id: <dwarves.vger.kernel.org>
List-Post: <mailto:dwarves@vger.kernel.org>
List-Help: <mailto:dwarves+help@vger.kernel.org>
List-Subscribe: <mailto:dwarves+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dwarves+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dwarves+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btf_hash_struct() currently hashes only the struct/union name, size,
vlen, and each member's name_off and offset, ignoring member types.
For Rust binaries and CONFIG_RUST=y kernels, monomorphized enum variants
(e.g. Option<T>::Some emitted as STRUCT "Some" size=8 vlen=1 [__0@0])
and bindgen Option<extern "C" fn(...)> vtable fields share identical
shallow metadata and collapse into a single hash bucket:

  - vmlinux (CONFIG_RUST=y): max bucket K=1,171 (687,386 pairs)
    -> K=4 (772 pairs, 890x reduction)
  - Rust .ko modules (rnull_mod, rust_print): K=338/324 (57k/52k pairs)
    -> K=2 (6/5 pairs, >9,500x reduction)
  - ripgrep (rg, -O2 -C debuginfo=2): K=292 (79,648 pairs)
    -> K=6 (113 pairs, 704x reduction)

This drives btf_dedup_struct_type() toward O(N^2) equivalence checks.

Extend btf_hash_struct() with a bounded, FWD- and ENUM-equivalence-safe
1-hop member type signature (btf_hash_member_type()):
- Bounds-checks type_id against btf__type_cnt(btf) without mutating errno
  and caps pointer/qualifier/array walks at depth 4 for fuzzer safety.
- Normalizes STRUCT/UNION/FWD to (STRUCT|UNION, name_off) without size or
  vlen, preserving FWD <-> STRUCT/UNION equivalence.
- Normalizes ENUM/ENUM64 to (ENUM, name_off) without size, vlen, or kflag,
  preserving forward-enum <-> full ENUM/ENUM64 equivalence per
  btf_compat_enum().
- For FUNC_PROTO, hashes vlen, return type, and up to 8 parameter names
  and types (with allow_fnproto=false to prevent nested recursion),
  dispersing Option<extern "C" fn(...)> vtables while handling void return
  and variadic (type_id == 0) parameters safely.
- Caps per-struct member type hashing to the first 8 fields so large C
  structs avoid unnecessary pointer chasing.
- Reads only raw btf_type_by_id() and canonical name_off (never d->map[]
  or d->hypot_map[]).

Verified byte-for-byte identical BTF output (sha256sum match across all
12 tested targets: vmlinux C-only, vmlinux C+Rust, 4 Rust .ko standalone
and split BTF, ripgrep, and synthetic huge_merged.o):

  - vmlinux (CONFIG_RUST=y, perf stat -r 3):
      wall:   3.4068s -> 3.2371s (-5.0%)
      cycles: 12.66B  -> 12.10B  (-4.5%, -565M cycles)
      insns:  26.15B  -> 25.13B  (-3.9%, -1.02B insns)
      btf_dedup_is_equiv(): 4.87% -> 3.55% (-30.4% cycles)
  - vmlinux (--lang_exclude=rust): 3.277s -> 3.181s (-3.0%, no regression)
  - Rust .ko standalone: 19.2% to 30.2% faster (e.g. 26.5ms -> 18.5ms)
  - Synthetic Rust enum stress (huge_merged.o, btf-default):
      wall: 5.28s -> 0.63s (8.38x faster), RSS 90,388K -> 90,540K

Link: https://lore.kernel.org/bpf/20261227230048.7236-1-elmokinghamae259@gmail.com/
Signed-off-by: Ichimoku Kagenou <elmokinghamae259@gmail.com>
---
 tools/lib/bpf/btf.c | 132 +++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 117 insertions(+), 15 deletions(-)

diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
index 57295da34c..ffc0aeaa11 100644
--- a/tools/lib/bpf/btf.c
+++ b/tools/lib/bpf/btf.c
@@ -4875,21 +4875,120 @@ static bool btf_equal_loc_param(struct btf_type *t1, struct btf_type *t2)
 }
 
 /*
- * Calculate type signature hash of STRUCT/UNION, ignoring referenced type IDs,
- * as referenced type IDs equivalence is established separately during type
- * graph equivalence check algorithm.
+ * Compute a shallow, FWD- and ENUM-equivalence-safe signature hash for a
+ * referenced member type without consulting d->map[] or d->hypot_map[].
+ * Any two types that btf_dedup_is_equiv() can treat as equivalent MUST
+ * produce the same hash.
+ *
+ * Base BTF strings are immutable (hashed in btf_dedup_prep()), and
+ * btf_dedup_strings() maps matching split BTF strings to base BTF offsets
+ * before btf_dedup_struct_types() runs, so name_off is canonical across both.
+ */
+static long btf_hash_member_type(const struct btf *btf, __u32 type_id,
+				 bool allow_fnproto)
+{
+	__u32 type_cnt = btf__type_cnt(btf);
+	long h = 0;
+	int depth;
+
+	for (depth = 0; depth < 4; depth++) {
+		const struct btf_type *t;
+		__u16 kind;
+
+		if (!type_id || type_id >= type_cnt)
+			return hash_combine(h, 0);
+
+		t = btf_type_by_id(btf, type_id);
+		kind = btf_kind(t);
+
+		switch (kind) {
+		case BTF_KIND_PTR:
+		case BTF_KIND_CONST:
+		case BTF_KIND_VOLATILE:
+		case BTF_KIND_RESTRICT:
+			h = hash_combine(h, kind);
+			type_id = t->type;
+			continue;
+		case BTF_KIND_TYPE_TAG:
+			h = hash_combine(h, kind);
+			h = hash_combine(h, t->name_off);
+			type_id = t->type;
+			continue;
+		case BTF_KIND_ARRAY: {
+			const struct btf_array *a = btf_array(t);
+
+			h = hash_combine(h, kind);
+			h = hash_combine(h, a->nelems);
+			type_id = a->type;
+			continue;
+		}
+		case BTF_KIND_STRUCT:
+		case BTF_KIND_UNION:
+			h = hash_combine(h, kind);
+			return hash_combine(h, t->name_off);
+		case BTF_KIND_FWD:
+			h = hash_combine(h, btf_kflag(t) ? BTF_KIND_UNION :
+							   BTF_KIND_STRUCT);
+			return hash_combine(h, t->name_off);
+		case BTF_KIND_ENUM:
+		case BTF_KIND_ENUM64:
+			h = hash_combine(h, BTF_KIND_ENUM);
+			return hash_combine(h, t->name_off);
+		case BTF_KIND_INT:
+			h = hash_combine(h, kind);
+			h = hash_combine(h, t->name_off);
+			h = hash_combine(h, t->size);
+			return hash_combine(h, *(const __u32 *)(t + 1));
+		case BTF_KIND_FLOAT:
+			h = hash_combine(h, kind);
+			h = hash_combine(h, t->name_off);
+			return hash_combine(h, t->size);
+		case BTF_KIND_TYPEDEF:
+			h = hash_combine(h, kind);
+			return hash_combine(h, t->name_off);
+		case BTF_KIND_FUNC_PROTO: {
+			__u32 vlen = btf_vlen(t);
+
+			h = hash_combine(h, kind);
+			h = hash_combine(h, vlen);
+			if (allow_fnproto) {
+				const struct btf_param *p = btf_params(t);
+				__u32 i, n = vlen < 8 ? vlen : 8;
+
+				h = hash_combine(h, btf_hash_member_type(btf, t->type, false));
+				for (i = 0; i < n; i++, p++) {
+					h = hash_combine(h, p->name_off);
+					h = hash_combine(h, btf_hash_member_type(btf, p->type,
+										 false));
+				}
+			}
+			return h;
+		}
+		default:
+			h = hash_combine(h, kind);
+			return hash_combine(h, t->name_off);
+		}
+	}
+	return h;
+}
+
+/*
+ * Calculate type signature hash of STRUCT/UNION, incorporating a bounded
+ * FWD- and ENUM-safe shallow signature of the first 8 member types while
+ * ignoring raw referenced type IDs, as full type graph equivalence is
+ * established separately during btf_dedup_is_equiv().
  */
-static long btf_hash_struct(struct btf_type *t)
+static long btf_hash_struct(const struct btf *btf, struct btf_type *t)
 {
 	const struct btf_member *member = btf_members(t);
-	__u32 vlen = btf_vlen(t);
+	__u32 i, vlen = btf_vlen(t);
 	long h = btf_hash_common(t);
-	int i;
 
 	for (i = 0; i < vlen; i++) {
 		h = hash_combine(h, member->name_off);
 		h = hash_combine(h, member->offset);
-		/* no hashing of referenced type ID, it can be unresolved yet */
+		if (i < 8)
+			h = hash_combine(h, btf_hash_member_type(btf, member->type, true));
 		member++;
 	}
 	return h;
@@ -5099,7 +5198,7 @@ static int btf_dedup_prep(struct btf_dedup *d)
 			break;
 		case BTF_KIND_STRUCT:
 		case BTF_KIND_UNION:
-			h = btf_hash_struct(t);
+			h = btf_hash_struct(d->btf, t);
 			break;
 		case BTF_KIND_ARRAY:
 			h = btf_hash_array(t);
@@ -5752,12 +5851,13 @@ static void btf_dedup_merge_hypot_map(struct btf_dedup *d)
 	}
 }
 
-static inline long btf_hash_by_kind(struct btf_type *t, __u16 kind)
+static inline long btf_hash_by_kind(const struct btf *btf,
+				    struct btf_type *t, __u16 kind)
 {
 	if (kind == BTF_KIND_TYPEDEF)
 		return btf_hash_typedef(t);
 	else
-		return btf_hash_struct(t);
+		return btf_hash_struct(btf, t);
 }
 
 static inline bool btf_equal_by_kind(struct btf_type *t1, struct btf_type *t2, __u16 kind)
@@ -5772,10 +5872,12 @@ static inline bool btf_equal_by_kind(struct btf_type *t1, struct btf_type *t2, _
  * Deduplicate struct/union and typedef types.
  *
  * For each struct/union type its type signature hash is calculated, taking
- * into account type's name, size, number, order and names of fields, but
- * ignoring type ID's referenced from fields, because they might not be deduped
- * completely until after reference types deduplication phase. For each typedef
- * type, the hash is computed based on the type’s name and size. This type hash
+ * into account type's name, size, number, order, names of fields, and a
+ * bounded FWD/ENUM-safe shallow signature of the first 8 field types,
+ * while ignoring raw type IDs referenced from fields because they might
+ * not be deduped completely until after reference types deduplication
+ * phase. For each typedef type, the hash is computed based on the type's
+ * name and size. This type hash
  * is used to iterate over all potential canonical types, sharing same hash.
  * For each canonical candidate we check whether type graphs that they form
  * (through referenced types in fields and so on) are equivalent using algorithm
@@ -5812,7 +5914,7 @@ static int btf_dedup_struct_type(struct btf_dedup *d, __u32 type_id)
 		kind != BTF_KIND_TYPEDEF)
 		return 0;
 
-	h = btf_hash_by_kind(t, kind);
+	h = btf_hash_by_kind(d->btf, t, kind);
 	for_each_dedup_cand(d, hash_entry, h) {
 		__u32 cand_id = hash_entry->value;
 		int eq;
-- 
2.47.3

