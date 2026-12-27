Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402138;
	b=AWuPnVx8+Y4jtcfE67bSA9C0F652mf5swNIfOD9VrFzhcCvZfmynyKZh27GPRMWITcLS
	 H6dE3kFe0pD760iZ804ayUC1zSkCIVWR2BwTWviYOYUhY9IGWtOstMtcqRdrUT+OTEG+w
	 xbP3G4XhuPwb9r43XvkbktDeCQ8Nqw1HmJeMpBMXkWoq6etHp5ZJaRhs2ZzYkIlNx4nhS
	 Oh7iRFGn/Rshx1JWPINSbFo+1u4pQmxhYLtBvDLDB3wHM+CZWpBcskHgiV09GkgqCj2Yi
	 jJ4pzP3C0qMyB4uO3tAD11uvVpJ2WYF1Ub6ZaF9tsijAAPTsV66OJcJt7YV6jDu517g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E2lmbX6GmUk9MnLnizS3fa/O/7JG5OR9TTc72QNeUMo=;
	b=eVucVCp3Bejnw6hH51hH+zlQxNe0UWOCo+uCmmVbTVggh8oUqmGuvXHG3Pc+EY7WXm5o
	 Mv6CHeQR0nQlS8qCijW+AjyEj5LNOOs8QOjz7DFQAavGP56AdSLKIT1P7PrqlgW1kw+Mv
	 2JG2a8V07B6hPVXscMtndgNyNREWWhtQN6Lp7uJKEIwRk68n2EKmXwJpV/VyqyuN3tjxY
	 DHmA+V7zzGuf5zhb5pHxb04x6JTVCBks7uydQzmQ/a7pdUZzFrn0fqCSmOs/ePLWHno8z
	 f2UAqeLbzalwMPxdTxIj/3mB+KNdy78tc4VTTneXJswmitkgs64AO+himsJe1Sp7ctg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGZSw0NB;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8AD606A31A
	for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 20:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A8AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGZSw0NB
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c5ad0c9ce1so3308770e87.2
        for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 12:08:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798402137; x=1799006937; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E2lmbX6GmUk9MnLnizS3fa/O/7JG5OR9TTc72QNeUMo=;
        b=CGZSw0NBxKtbFpd9oz0CstzTVYFuU5pUjEzzxgKYEiKSCY4gnQa9Fyc2qv8HY4x0O9
         x+hZthZzmRaKcddH9pVmsucHU/xbfoi86bMh++53H9glBEIEKUi/xfC29J2WuA6fk2OF
         bKEDgoWCVMSw0K8EEzhmO/1Dxo4mq0exUcvggIDQQo/FAvLzQWtiehquwZWGm756mzYk
         cMOb8R6NxT6Dlyh9zoG41LHOOcjUTnuWS3coOcOlLeNzt2ja/lm8Oe/HfK0q6GZDWpeu
         Ol9Ul/+LvDAtC8h3t4mV6BkbQ/v6XGLc6v6dKVSU5uduh9AfrWdoRRuMt7G6or5qzIzm
         DLaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402137; x=1799006937;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E2lmbX6GmUk9MnLnizS3fa/O/7JG5OR9TTc72QNeUMo=;
        b=MnlzmEN8qEWL7wfw2RV3CUbSkGzAAsXHhFB3BArizkAYYMwe4gZBtEkyTQKgkVt8Fp
         cikoyEgVuyZTGOh/pl1MmCfKHbFv3JL5DR0L+598sYaB+qUI3MNrSoZ6LBvWnzTLBj5t
         jMI97EnvYatOJ8FKZEmCzvlZqlrWhuFYWbrHx0O68yQDwlGfD8lGADThujyuC6VM2Yq8
         q6vPcJvALGuk03AadM0bsDR1oDZFxz5/+DxKmdBi428WcxF4SYLAjE5PM0/UbxKxxkal
         qIkF+bjUyACKZboJOAPYSzaewe292C59/+8U0NNcI2jp0VEm2VIv6kB5rIdam6PCxj7+
         jcxw==
X-Gm-Message-State: AB4q+uH4aKTA8CdtfmfDdS8TaLbsmC7G/3K23QIFbR29GCP5Or8h0lWM
	5jtc7ErMybsrX13jpNdIaRpe+UeMnyI7IH2B+XB+DCPmAeGEnFOQWDc0o0vFe+sFi2U=
X-Gm-Gg: AZFdTZcJ/VzUtfZmbzKk0xvclK8GdwiaKG/iV4Sr+RA5m8yIjt2VDxYZOTru0LKqKfA
	wl6OzWxl35IRw+MQqO4pSj9S1hrt9bnrlAm3Q6RR0tk4JJl1alWKMBxaBaOzUZMva7Q982a/r7O
	PQK/GL041qbirxAQ2CHGwdU7eFWnHPShkowDv2llzVPC1PkV2KXiNfVfoPPzJwg/EY+VHIOlq1J
	t8ciAyR4a3VjApqVzn3wyhV54znaeksxcV9dvOsR9mEWGEPZW+WD/fUGHRFQvEPfAWDOlFJwnft
	7b0wT7yk+/NjI4uCfL+I5mBworBVdBisCXahlVErtClemg87lRVgr3Zxl9vuMaw5vP3u7N21mzj
	xgZIKIdUK18Nzx18/V4o60Go9LXkYELcYS19Rl5iM+ubgdK5QBPI5E9XMJBxDlbpx8iTe1osehh
	/ee8s6Wtd5F/K6/R0dEt6Eu3Blz5wckBs1yXkPU2cauiXjEWp9lOlN9VbJKaBhMZ38eFXRCFE+b
	c3o4mDaKXX9h+Di+Wlzqpvc627FLK8H6IX7/IjEZ2JTVq3jNKi/50qsOfIRf1t0GqeL0mK3KhPs
	xuLnJTsU5NPobV9zMN3W6OypiB/TF9y2oB3uwfDXVnOTPZ1u3vvr/tFMRwwlb4SDK7Nw0FVwCl9
	NuXaZJxyCyZHn9oLTspdzvOoli26znV4s9KlWrWGr2WNv3dxeLQkI
X-Received: by 2002:a05:6512:b9b:b0:5c5:c9fb:ecee with SMTP id 2adb3069b0e04-5c5c9fbf576mr3135380e87.53.1798402136427;
        Sun, 27 Dec 2026 12:08:56 -0800 (PST)
Received: from localhost.localdomain ([80.247.205.32])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5dd1325e0sm1603440e87.53.2026.12.27.12.08.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:08:56 -0800 (PST)
From: Ichimoku Kagenou <elmokinghamae259@gmail.com>
To: dwarves@vger.kernel.org
Cc: acme@kernel.org,
	almagui@kernel.org,
	linux@alanderk.com,
	Ichimoku Kagenou <elmokinghamae259@gmail.com>
Subject: [PATCH 3/6] dwarves, dwarf_loader: Track offset-reordering per type for merged CUs
Date: Sun, 27 Dec 2026 15:08:31 -0500
Message-ID: <20261227200834.94025-4-elmokinghamae259@gmail.com>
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

When cus__merge_and_process_cu() merges multiple CUs (for LTO or
force_cu_merging), cu->language keeps the language of the first
non-filtered CU.  If a C CU precedes a Rust CU, cu__finalize() skips
cu__sort_types_by_offset() and pahole miscomputes Rust struct layouts
(e.g. reporting a BRAIN FART ALERT and bogus forced holes on TuplePair).
Conversely, if a Rust CU precedes a C or C++ CU, non-Rust types would
be sorted as well.

Add a 1-bit reorders_offsets flag into the existing 1-bit hole in
struct type (offset 158:7; sizeof(struct type) stays 216 bytes) and
initialize it to 0 in __type__init() and from the active sub-CU
language in type__init().  Temporarily switch cu->language while loading
each non-filtered sub-CU inside cus__merge_and_process_cu() (restoring
the first kept CU's language afterward so language filtering behaves
unchanged), pass a local has_reordered_offsets flag to cu__finalize(),
and gate type__sort_by_offset() on type->reorders_offsets.

Fixes: 9c71f2e161de ("dwarf_loader: Take the merged CU language from a CU that is kept")
Signed-off-by: Ichimoku Kagenou <elmokinghamae259@gmail.com>
---
 dwarf_loader.c | 66 +++++++++++++++++++++++++++++++++++---------------
 dwarves.c      |  1 +
 dwarves.h      |  1 +
 3 files changed, 48 insertions(+), 20 deletions(-)

diff --git a/dwarf_loader.c b/dwarf_loader.c
index 3490308..8bc4e8c 100644
--- a/dwarf_loader.c
+++ b/dwarf_loader.c
@@ -1016,6 +1016,16 @@ static struct namespace *namespace__new(Dwarf_Die *die, struct cu *cu, struct co
 	return namespace;
 }
 
+static bool language_reorders_offsets(uint16_t language)
+{
+	return language == DW_LANG_Rust;
+}
+
+static bool cu__language_reorders_offsets(const struct cu *cu)
+{
+	return language_reorders_offsets(cu->language);
+}
+
 static void type__init(struct type *type, Dwarf_Die *die, struct cu *cu, struct conf_load *conf)
 {
 	namespace__init(&type->namespace, die, cu, conf);
@@ -1030,6 +1040,7 @@ static void type__init(struct type *type, Dwarf_Die *die, struct cu *cu, struct
 	type->nr_members	 = 0;
 	type->nr_static_members	 = 0;
 	type->is_signed_enum	 = 0;
+	type->reorders_offsets	 = cu__language_reorders_offsets(cu);
 
 	Dwarf_Attribute attr;
 	if (dwarf_attr(die, DW_AT_type, &attr) != NULL) {
@@ -4802,11 +4813,6 @@ static int class_member__cache_byte_size(struct tag *tag, struct cu *cu,
 	return 0;
 }
 
-static bool cu__language_reorders_offsets(const struct cu *cu)
-{
-	return cu->language == DW_LANG_Rust;
-}
-
 struct member_sort_entry {
 	struct class_member *member;
 	size_t		     index;
@@ -4836,6 +4842,9 @@ static int type__sort_by_offset(struct tag *tag, struct cu *cu __maybe_unused,
 	uint32_t prev_offset = 0;
 	bool need_sort = false;
 
+	if (!type->reorders_offsets)
+		return 0;
+
 	type__for_each_data_member(type, current_member) {
 		if (current_member->is_static)
 			continue;
@@ -4890,11 +4899,12 @@ static void cu__sort_types_by_offset(struct cu *cu, struct conf_load *conf)
 	cu__for_all_tags(cu, type__sort_by_offset, conf);
 }
 
-static void cu__finalize(struct cu *cu, struct cus *cus, struct conf_load *conf)
+static void cu__finalize(struct cu *cu, struct cus *cus, struct conf_load *conf,
+			 bool sort_reordered)
 {
 	cu__for_all_tags(cu, class_member__cache_byte_size, conf);
 
-	if (cu__language_reorders_offsets(cu))
+	if (sort_reordered || cu__language_reorders_offsets(cu))
 		cu__sort_types_by_offset(cu, conf);
 }
 
@@ -5305,7 +5315,7 @@ static struct cu *dwarf_loader__decode_next_cu(struct dwarf_cus *dcus)
 	if (err)
 		goto out_error;
 
-	cu__finalize(dcu->cu, dcus->cus, dcus->conf);
+	cu__finalize(dcu->cu, dcus->cus, dcus->conf, false);
 
 	return dcu->cu;
 
@@ -5462,6 +5472,7 @@ static int cus__merge_and_process_cu(struct cus *cus, struct conf_load *conf,
 	Dwarf_Off off = 0, noff;
 	struct cu *cu = NULL;
 	bool kept_cu = false;
+	bool has_reordered_offsets = false;
 	size_t cuhl;
 
 	while (dwarf_nextcu(dw, off, &noff, &cuhl, NULL, &pointer_size,
@@ -5591,18 +5602,33 @@ static int cus__merge_and_process_cu(struct cus *cus, struct conf_load *conf,
 
 		/*
 		 * pahole filters the merged CU by language again, so it must
-		 * not keep the language of a CU filtered out here.
+		 * not keep the language of a CU filtered out here.  Still,
+		 * switch cu->language while loading each sub-CU so per-type
+		 * metadata (e.g. reorders_offsets) and cu__is_c() match it.
 		 */
-		if (!filtered && !kept_cu) {
-			cu->language = attr_numeric(cu_die, DW_AT_language);
-			cu->producer_clang = attr_producer_clang(cu_die);
-			kept_cu = true;
-		}
+		if (!filtered) {
+			uint16_t saved_lang = cu->language;
+			uint16_t sub_lang = attr_numeric(cu_die, DW_AT_language);
+
+			if (!kept_cu) {
+				cu->language = sub_lang;
+				cu->producer_clang = attr_producer_clang(cu_die);
+				saved_lang = sub_lang;
+				kept_cu = true;
+			} else {
+				cu->language = sub_lang;
+			}
+
+			if (language_reorders_offsets(sub_lang))
+				has_reordered_offsets = true;
 
-		Dwarf_Die child;
-		if (!filtered && dwarf_child(cu_die, &child) == 0 &&
-		    die__process_unit(&child, cu, conf, 0) != 0)
-			goto out_abort;
+			Dwarf_Die child;
+			if (dwarf_child(cu_die, &child) == 0 &&
+			    die__process_unit(&child, cu, conf, 0) != 0)
+				goto out_abort;
+
+			cu->language = saved_lang;
+		}
 
 		off = noff;
 	}
@@ -5626,7 +5652,7 @@ static int cus__merge_and_process_cu(struct cus *cus, struct conf_load *conf,
 	if (cu__resolve_func_ret_types_optimized(cu, conf) != LSK__KEEPIT)
 		goto out_abort;
 
-	cu__finalize(cu, cus, conf);
+	cu__finalize(cu, cus, conf, has_reordered_offsets);
 	if (cus__steal_now(cus, cu, conf) == LSK__ABORT)
 		goto out_abort;
 
@@ -5659,7 +5685,7 @@ static int cus__load_module(struct cus *cus, struct conf_load *conf,
 		return res;
 
 	if (type_cu != NULL) {
-		cu__finalize(type_cu, cus, conf);
+		cu__finalize(type_cu, cus, conf, false);
 		if (conf && conf->steal)
 			type_lsk = conf->steal(type_cu, conf);
 		/* Defer cu__delete() for LSK__DELETE until after main
diff --git a/dwarves.c b/dwarves.c
index fe4f5e4..b8d7d2e 100644
--- a/dwarves.c
+++ b/dwarves.c
@@ -434,6 +434,7 @@ void __type__init(struct type *type)
 	type->member_prefix = NULL;
 	type->member_prefix_len = 0;
 	type->suffix_disambiguation = 0;
+	type->reorders_offsets = 0;
 }
 
 struct class_member *
diff --git a/dwarves.h b/dwarves.h
index 07d85e6..0cad360 100644
--- a/dwarves.h
+++ b/dwarves.h
@@ -1368,6 +1368,7 @@ struct type {
 	uint8_t		 fwd_decl_emitted:1;
 	uint8_t		 resized:1;
 	uint8_t		 is_signed_enum:1;
+	uint8_t		 reorders_offsets:1;
 	struct list_head template_type_params;
 	struct list_head template_value_params;
 	struct list_head variant_parts;
-- 
2.47.3

