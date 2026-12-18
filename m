Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593615;
	b=SoL5Sgq0lVswewGc1v+RtuPrGukOIrq1tCBM/hfmeDhucEZRgW1ojZtCc47xg6ocq+yT
	 ovoWz81ECfOf6rTqtW6mmvnox0JeiJ3FxXr6AtiHrfZLz2DtE1Bf7jHkt+GQM1Ktt/mR5
	 R80NBBG6N5NfkbuSKNl+5PRnArAkQf0VJ4j2pLeZoYCJ0ZB8HTiNFat0vysnC7pxTCAmP
	 JNwHwLB+uIrLBMn4t/Y5hlbhaWQtJKb/StV07pbc9njQlfnVcrj51Yt/JqgDwWs9mcB4f
	 TlzDdL/jaCdfOdccQ8lENNCiYYktWMrH0LOcZlQYOwOhEn/oDGS1IbL8cOYEceUK1Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593615;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Vzl/EgtAB4uJvrmRxpEbRogjjziLGx60RHrS1RjRDyw=;
	b=jc5w+UiySm1fOa1fBELmVpfW1ezX9WAzdV7AovQ14m41eWbiuLekTWlXRh4VlZsQJZJx
	 XA60/IiB9G90w4hlOiK0y0VkWV4WNCwOWEQK/fh2TmiWwBaYywVNYk3U9hsqeSe5EdumL
	 WvdsO6Hr5QY7LBSVtoQEm/VBf0pA0tEuaD68Jt7imPmVb7cpdbh62GFgrnQ2RrSXE+AGn
	 /Fj+SzFPYS6ekCeiAGyMPVU8aJ6I5pIR0nk71qk5uV1XG2pH4alfjvtaVSB2VkJ6DQytf
	 VRxxOHQHz7oC3zDMkFlgdDYUZou5ERF5ElBgLws3Xu71Ol+fBcE2OykfM5CDc6BZHkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRlNfuXq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D6C606A32F;
	Fri, 18 Dec 2026 11:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRlNfuXq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22B801F000D9;
	Fri, 18 Dec 2026 11:33:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593615;
	bh=Vzl/EgtAB4uJvrmRxpEbRogjjziLGx60RHrS1RjRDyw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HRlNfuXq+YQqbfCUkMRV2MlUB1wyDgLCGrfWlFRd8WQjSAY+Qt2juG9J2K61hkd9u
	 /mCqcvkt+/HMs0mkwmqYy6X5jjm4Ei8aajFG36U5OVWpxAx/Uz+8eMNeUhJ1kbzhda
	 djN8Fpof/ySPi//Ko+7vd0kVOqLxafMqztD1kFO4+7aNwl7NOrAXqoH9eQgfO+IFwS
	 X0CqfrvP1TAMzA+bQirqxAbqRZ7Wiivd/YJF7YEvDFUq2sxZsnVgkuowYKx5CcbCFH
	 qNf718fHr2iHdGytWpxWeJYkd5xfjWMK6guTUnGDjPfRrAMgqYOdZPBUTpeadqTnwm
	 nkfUp7AFUi6Hg==
From: Jiri Olsa <jolsa@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Alan Maguire <alan.maguire@oracle.com>
Cc: bpf@vger.kernel.org,
	dwarves@vger.kernel.org
Subject: [PATCH dwarves 3/5] btf_encoder: Encode module address arguments relative to their section
Date: Fri, 18 Dec 2026 12:33:03 +0100
Message-ID: <20261218113305.37626-4-jolsa@kernel.org>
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

The address argument (DW_OP_addr) of an inlined function is not encoded
for relocatable objects like kernel modules, because there's no image
base the address could be relative to.

What we can describe is the section the address belongs to and the
offset in it, which is what the relocation of the address is based on
and what the consumer can resolve, because the address of each loaded
module section is known.

Encode the address for relocatable objects as the offset in its
section and store the section name in the name of the LOC_PARAM type.
For the following code in a relocatable object:

  struct obj global_obj = { 1, 2 };
  int global_bss[16];
  const char msg[] = "hello";

  use_ptr(&global_obj, global_bss, msg);

we now get:

  [19] LOC_PARAM '.data' size=8 flags=0x6 vlen=2 values='address 0x0'
  [20] LOC_PARAM '.bss' size=8 flags=0x6 vlen=2 values='address 0x20'
  [21] LOC_PARAM '.rodata' size=8 flags=0x6 vlen=2 values='address 0x0'

The LOC_PARAM without a name keeps the address relative to the image
base, so there's no change for vmlinux.

The LOC_PARAM with the name is added with btf__add_loc_param_opts
function. The address is not encoded when libbpf does not provide it.

Assisted-by: LLM
Signed-off-by: Jiri Olsa <jolsa@kernel.org>
---
 btf_encoder.c | 55 ++++++++++++++++++++++++++++++++++++++++++++-------
 dwarves.h     |  3 +++
 2 files changed, 51 insertions(+), 7 deletions(-)

diff --git a/btf_encoder.c b/btf_encoder.c
index 564ed41975a9..89b8e239245c 100644
--- a/btf_encoder.c
+++ b/btf_encoder.c
@@ -87,6 +87,8 @@ struct btf_encoder_func_annot {
 struct loc_param {
 	uint32_t flags;
 	uint32_t values[2];
+	/* Section the address value is relative to, 0 for the image base. */
+	uint32_t section_idx;
 	uint8_t nvalues;
 	uint8_t size;
 };
@@ -220,6 +222,10 @@ struct btf_encoder {
 };
 
 static int btf_encoder__add_locsec(struct btf_encoder *encoder);
+static bool btf_encoder__addr_to_section(struct btf_encoder *encoder,
+					 Dwarf_Addr addr, uint64_t flags,
+					 uint32_t *section_idx,
+					 uint32_t *section_offset);
 
 /* Half open interval representing range of addresses containing kfuncs */
 struct btf_kfunc_set_range {
@@ -3193,18 +3199,34 @@ static int btf_encoder__add_loc_param(struct btf_encoder *encoder,
 		lp->size = size;
 		lp->flags = BTF_LOC_PARAM_CONST;
 		if (param->loc_addr) {
+			uint32_t section_idx, section_offset;
+
 			/*
 			 * The address is encoded as an offset from the image
 			 * base. A relocatable object has no image base, its
-			 * sections are loaded separately, so there is no
-			 * offset that would describe the address.
+			 * sections are loaded separately, so the address is
+			 * encoded as an offset in its section and the section
+			 * name is stored in the LOC_PARAM name, which needs
+			 * libbpf with btf__add_loc_param_opts.
 			 */
-			if (encoder->is_rel || value < base) {
-				memset(lp, 0, sizeof(*lp));
-				return 0;
+			if (encoder->is_rel) {
+				if (!btf__add_loc_param_opts ||
+				    !btf_encoder__addr_to_section(encoder, value, SHF_ALLOC,
+								  &section_idx,
+								  &section_offset)) {
+					memset(lp, 0, sizeof(*lp));
+					return 0;
+				}
+				lp->section_idx = section_idx;
+				value = section_offset;
+			} else {
+				if (value < base) {
+					memset(lp, 0, sizeof(*lp));
+					return 0;
+				}
+				value -= base;
 			}
 			lp->flags |= BTF_LOC_PARAM_ADDR;
-			value -= base;
 		}
 		if (param->loc_signed)
 			lp->flags |= BTF_LOC_PARAM_SIGNED;
@@ -3363,6 +3385,15 @@ static int btf_encoder__loc_state_cmp(const void *a, const void *b)
 	return 0;
 }
 
+/* Needed for older libbpf to support weak declaration of btf__add_loc_param_opts() */
+#ifndef btf_loc_param_opts__last_field
+struct btf_loc_param_opts {
+	size_t sz;
+	const char *name;
+	size_t:0;
+};
+#endif
+
 static int btf_encoder__add_locsec(struct btf_encoder *encoder)
 {
 	struct btf_encoder_func_state *states = encoder->loc_states.array;
@@ -3398,7 +3429,17 @@ static int btf_encoder__add_locsec(struct btf_encoder *encoder)
 			/* A zero id in LOC_PROTO represents unavailable location data. */
 			if (!p->size)
 				continue;
-			param_ids[j] = btf__add_loc_param(encoder->btf, p->size, p->flags);
+			/* The address is relative to the section stored in the name. */
+			if (p->section_idx) {
+				LIBBPF_OPTS(btf_loc_param_opts, opts,
+					.name = encoder->secinfo[p->section_idx].name,
+				);
+
+				param_ids[j] = btf__add_loc_param_opts(encoder->btf, p->size,
+								       p->flags, &opts);
+			} else {
+				param_ids[j] = btf__add_loc_param(encoder->btf, p->size, p->flags);
+			}
 			if (param_ids[j] < 0) {
 				err = param_ids[j];
 				free(param_ids);
diff --git a/dwarves.h b/dwarves.h
index c7b254d25924..69e6036d441a 100644
--- a/dwarves.h
+++ b/dwarves.h
@@ -54,6 +54,7 @@ enum load_steal_kind {
 #endif
 
 struct btf_new_opts;
+struct btf_loc_param_opts;
 
 /*
  * Weak declarations of libbpf APIs that are version-dependent
@@ -66,6 +67,8 @@ __weak extern int btf__add_type_attr(struct btf *btf, const char *value, int ref
 __weak extern int btf__distill_base(const struct btf *src_btf, struct btf **new_base_btf, struct btf **new_split_btf);
 __weak extern struct btf *btf__new_empty_opts(struct btf_new_opts *opts);
 __weak extern int btf__add_loc_param(struct btf *btf, __u32 size, __u32 flags);
+__weak extern int btf__add_loc_param_opts(struct btf *btf, __u32 size, __u32 flags,
+					  const struct btf_loc_param_opts *opts);
 __weak extern int btf__add_loc_param_value(struct btf *btf, __u32 value);
 __weak extern int btf__add_loc_proto(struct btf *btf);
 __weak extern int btf__add_loc_proto_param(struct btf *btf, __u32 id);
-- 
2.56.1

