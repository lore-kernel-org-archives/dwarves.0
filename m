Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905163;
	b=XgGz5pMdL0iDNUmVMfxau1L42eVfGuQH6ylKdneQ3H6Bz5bEK7qxAz+ZCHAGjhNsJ/3v
	 G9awy1AxWa5uZz3dOULISf9R3ZURCmOi6VuITB1ZeiUZ/TFYwlLPNrRC3iOR8GNK76Zmg
	 lYXmpIjpbJ0bHC6qj1OLe/lzhHnaUHmSiAi9IFKWL73KPGDrCNr6XF2uHnWRkvy2FKPx5
	 BEcoxirINSq6K7D39Mgxa18c1pqM5PNRekC/n7S5yHnHmPfekO09QZgf7VJeniTtCsUvF
	 K13idKWGWn18cNuXkO/LkL6jsZ0Ak8jkl2+JP3NrGJisO0RJbWnAbq33azDngD2KCpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905163;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AMzQnpUmLzAnXim/WA4yOlmhQCbFY9S6AuPG7Re8At0=;
	b=Qi4PItnR20otp3IIfFo7CEeN8v/y6KXUiXhbfr99YAurYfmr3DHo39FBexrUFbVsk9Od
	 ac9EmemNGwXAUWz9aPoGKH8AKwyV3KRsQXqJgnNJThKW7QPUTGvVvODTXHdGVPZsMazAJ
	 YeRJcm5eGV5Cd5rInzOew91+le7+Nxl/nLXy+0XQqGyzG4XNJrU84KxPUm27/KLgQqeMw
	 b8Y0YW2t5sLFGgMW8ge5LbF050qGePdKmdh1MPIUN+HKr51V0AkREdMfrLrNgL4eOP7wv
	 F+jNsxGe3A3DridyIrCokxEmU66gNCTlJQceY5HcOhje6d+9DEiACngUpTD2sCCCONw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6ce3+wJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6852D606A325;
	Thu, 10 Dec 2026 12:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6ce3+wJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 431DC1F0092B;
	Thu, 10 Dec 2026 12:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905163;
	bh=AMzQnpUmLzAnXim/WA4yOlmhQCbFY9S6AuPG7Re8At0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k6ce3+wJsgWrvg961jDOSmdk/UqKo5wr/cxVS1naOXI05XI6t8LFF7ag90t5apeA3
	 /WrIpdeO9Jb9N45PIE59+69xHtT3V+c0OOh448ZZZXLP7moGdXJ/WEI7ItWcJZNDxm
	 6YZA/AIVImEfDhEPqv6qB2j22m6V+vop1qE9DGbDJW2sGz1VMpq4gzR1R003Z8hoz7
	 y+93y92Jwj4uAlHmiMHI3ku8tmmLNdXo7bv4fm53RnfWVUAQgkDjkUGOukZu1ykW6m
	 rQC3DhfUr3+1YZYsg9+kS5hiwT4jhDw246BH4XMOdca8WEYhaMuao2rQ8c0c3djENX
	 yGshaVj6mykOg==
From: Alan Maguire <almagui@kernel.org>
To: acme@kernel.org,
	ast@kernel.org,
	andrii@kernel.org,
	eddyz87@gmail.com,
	jolsa@kernel.org
Cc: qmo@kernel.org,
	dwarves@vger.kernel.org,
	daniel@iogearbox.net,
	ihor.solodrai@linux.dev,
	yonghong.song@linux.dev,
	song@kernel.org,
	bpf@vger.kernel.org,
	Alan Maguire <almagui@kernel.org>
Subject: [PATCH dwarves 3/9] dwarf_loader: Use the location live at the inline site for its parameters
Date: Thu, 10 Dec 2026 12:19:01 +0000
Message-ID: <20261210121908.2046792-4-almagui@kernel.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210121908.2046792-1-almagui@kernel.org>
References: <20261210121908.2046792-1-almagui@kernel.org>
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

Parameter locations are taken from the first entry of a location list.
For a function parameter that approximates the location at entry, but
for a parameter of an inline expansion the first entry can describe a
different address range than the inline site, so the encoded location
need not hold where the inline is entered and probed.

Pass the site address down to the location decoding of inline
expansion parameters and use the location list entry that holds there,
reporting no location if none does.  An empty range at the site address
counts: it is valid between two location views at that address, and
views do not change machine state, so the location holds there; GCC
commonly describes inline parameters this way right at DW_AT_entry_pc.

Function parameters are decoded as before.

For an x86_64 GCC vmlinux, of 797640 located inline site parameters,
12647 had a location that does not hold at the site and are now
reported as unavailable, 628 now get the location that holds there
instead, and 3 gain a location.

Assisted-by: LLM
Signed-off-by: Alan Maguire <almagui@kernel.org>
---
 dwarf_loader.c | 63 ++++++++++++++++++++++++++++++++++++--------------
 1 file changed, 46 insertions(+), 17 deletions(-)

diff --git a/dwarf_loader.c b/dwarf_loader.c
index 4c76fea..63f98a8 100644
--- a/dwarf_loader.c
+++ b/dwarf_loader.c
@@ -1935,7 +1935,7 @@ static void parameter__finish_piece_decode(struct parameter *parm, Dwarf_Die *di
  * The later function-level pass decides whether the source aggregate is still
  * ABI-preserved or should be replaced by the single used member candidate.
  */
-static void parameter__multi_exprs(Dwarf_Op *expr, int loc_num, struct cu *cu,
+static void parameter__multi_exprs(Dwarf_Op *expr, bool selected, struct cu *cu,
 				   size_t exprlen, struct parameter *parm)
 {
 	int regs[2], nregs = 0;
@@ -1946,7 +1946,7 @@ static void parameter__multi_exprs(Dwarf_Op *expr, int loc_num, struct cu *cu,
 	case DW_OP_lit0 ... DW_OP_lit31:
 	case DW_OP_constu:
 	case DW_OP_consts:
-		if (loc_num == 0) {
+		if (selected) {
 			uint64_t value = expr[0].atom;
 
 			if (expr[0].atom >= DW_OP_lit0 && expr[0].atom <= DW_OP_lit31)
@@ -1966,11 +1966,11 @@ static void parameter__multi_exprs(Dwarf_Op *expr, int loc_num, struct cu *cu,
 
 		switch (expr[0].atom) {
 		case DW_OP_reg0 ... DW_OP_reg31:
-			if (loc_num == 0)
+			if (selected)
 				parameter__record_loc_reg(parm, expr[0].atom, 0, false, size);
 			return;
 		case DW_OP_breg0 ... DW_OP_breg31:
-			if (loc_num == 0)
+			if (selected)
 				parameter__record_loc_reg(parm,
 							  expr[0].atom - DW_OP_breg0 + DW_OP_reg0,
 							  dwarf_op__snumber(&expr[0]),
@@ -2017,29 +2017,57 @@ static void parameter__multi_exprs(Dwarf_Op *expr, int loc_num, struct cu *cu,
 		}
 	}
 
-	if (loc_num == 0 && reg_pieces && nregs == ARRAY_SIZE(regs) &&
+	if (selected && reg_pieces && nregs == ARRAY_SIZE(regs) &&
 	    piece_size == parm->type_byte_size)
 		parameter__record_loc_reg_pair(parm, DW_OP_reg0 + regs[0],
 					       DW_OP_reg0 + regs[1]);
 }
 
+/*
+ * Does a location list entry [@start, @end) hold at @addr?  An empty range
+ * at @addr is valid between two location views there; views do not change
+ * the machine state, so such an entry holds at @addr as well.
+ */
+static bool dwarf_loc__covers(Dwarf_Addr start, Dwarf_Addr end, Dwarf_Addr addr)
+{
+	return (start <= addr && addr < end) || (start == addr && end == addr);
+}
+
+/*
+ * Decode the location of @parm.  For a function parameter (@site_addr 0)
+ * the first location list entry approximates the location at entry, and
+ * pieces are accumulated over all entries.  For a parameter of an inline
+ * expansion only its location where execution enters the inline,
+ * @site_addr, matters: use the entry that holds there; if none does, the
+ * parameter has no location at the site.
+ */
 static void parameter__decode_location(Dwarf_Attribute *attr, struct conf_load *conf,
 				       struct cu *cu, Dwarf_Die *die,
-				       struct parameter *parm)
+				       struct parameter *parm, Dwarf_Addr site_addr)
 {
 	Dwarf_Addr base, start, end;
 	Dwarf_Op *expr, *entry_ops;
 	Dwarf_Attribute entry_attr;
 	size_t exprlen, entry_len;
 	ptrdiff_t offset = 0;
+	bool found = false;
 	int loc_num = -1;
 
 	libdw__lock_lock();
 	while ((offset = __dwarf_getlocations(attr, offset, &base, &start, &end, &expr, &exprlen)) > 0) {
 		bool had_stack_value = false, had_deref = false;
 		uint8_t size = 0;
+		bool selected;
 
 		loc_num++;
+		if (site_addr) {
+			if (found || !dwarf_loc__covers(start, end, site_addr))
+				continue;
+			found = true;
+			selected = true;
+		} else {
+			selected = loc_num == 0;
+		}
 		if (exprlen == 0)
 			continue;
 
@@ -2067,7 +2095,7 @@ static void parameter__decode_location(Dwarf_Attribute *attr, struct conf_load *
 			continue;
 
 		if (exprlen != 1) {
-			parameter__multi_exprs(expr, loc_num, cu, exprlen, parm);
+			parameter__multi_exprs(expr, selected, cu, exprlen, parm);
 			continue;
 		}
 
@@ -2075,11 +2103,11 @@ static void parameter__decode_location(Dwarf_Attribute *attr, struct conf_load *
 
 		switch (expr->atom) {
 		case DW_OP_reg0 ... DW_OP_reg31:
-			if (loc_num == 0)
+			if (selected)
 				parameter__record_loc_reg(parm, expr->atom, 0, false, size);
 			break;
 		case DW_OP_breg0 ... DW_OP_breg31:
-			if (loc_num == 0)
+			if (selected)
 				parameter__record_loc_reg(parm,
 							  expr->atom - DW_OP_breg0 + DW_OP_reg0,
 							  dwarf_op__snumber(expr),
@@ -2087,7 +2115,7 @@ static void parameter__decode_location(Dwarf_Attribute *attr, struct conf_load *
 							  size);
 			break;
 		case DW_OP_fbreg:
-			if (loc_num == 0 && size) {
+			if (selected && size) {
 				int64_t loc_offset = dwarf_op__snumber(expr);
 
 				parm->loc_stack = 1;
@@ -2098,19 +2126,19 @@ static void parameter__decode_location(Dwarf_Attribute *attr, struct conf_load *
 			}
 			break;
 		case DW_OP_lit0 ... DW_OP_lit31:
-			if (loc_num == 0)
+			if (selected)
 				parameter__record_loc_const(parm, expr->atom - DW_OP_lit0,
 							    size, false, false);
 			break;
 		case DW_OP_const1u ... DW_OP_consts:
-			if (loc_num == 0)
+			if (selected)
 				parameter__record_loc_const(parm, dwarf_op__const_value(expr),
 							    size,
 							    dwarf_op__const_signed(expr->atom),
 							    false);
 			break;
 		case DW_OP_addr:
-			if (loc_num == 0)
+			if (selected)
 				parameter__record_loc_const(parm, expr->number, cu->addr_size,
 							    false, true);
 			break;
@@ -2130,7 +2158,7 @@ static void parameter__decode_location(Dwarf_Attribute *attr, struct conf_load *
 
 static struct parameter *parameter__new(Dwarf_Die *die, struct cu *cu, struct conf_load *conf,
 					struct ftype *ftype, int param_idx,
-					bool decode_location)
+					bool decode_location, Dwarf_Addr site_addr)
 {
 	struct parameter *parm = tag__alloc(cu, sizeof(*parm));
 
@@ -2187,7 +2215,7 @@ static struct parameter *parameter__new(Dwarf_Die *die, struct cu *cu, struct co
 			parameter__record_attr_const_value(&attr, cu, parm);
 		parm->has_loc = dwarf_attr(die, DW_AT_location, &attr) != NULL;
 		if (parm->has_loc)
-			parameter__decode_location(&attr, conf, cu, die, parm);
+			parameter__decode_location(&attr, conf, cu, die, parm, site_addr);
 	}
 
 	return parm;
@@ -2207,7 +2235,7 @@ static int formal_parameter_pack__load_params(struct formal_parameter_pack *pack
 			continue;
 		}
 
-		struct parameter *param = parameter__new(die, cu, conf, NULL, -1, false);
+		struct parameter *param = parameter__new(die, cu, conf, NULL, -1, false, 0);
 
 		if (param == NULL)
 			return -1;
@@ -2833,7 +2861,8 @@ static struct tag *die__create_new_parameter(Dwarf_Die *die,
 					     int param_idx)
 {
 	struct parameter *parm = parameter__new(die, cu, conf, ftype, param_idx,
-					       ftype != NULL || exp != NULL);
+					       ftype != NULL || exp != NULL,
+					       exp != NULL ? exp->site_addr : 0);
 
 	if (parm == NULL)
 		return NULL;
-- 
2.56.0

