Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905176;
	b=biTlhYcYotynJd7SKaxlgnP1huQkOZfeaZqc3yxaLJPjlszBf+pkombYt1NFHLC1oDa0
	 jgYlVxQJR3zsX4z7agQcPMJunQur2w79xrf/pQmD/op7Op00CjmRJfR2gZwj8ZaLEke8J
	 +X5zA5P8nQjZ7ocyffteD3UPbaWOzo1Ov2KUIX5M/9JuR6z+mP+QyTrB3iPAkTIp9QjR/
	 jJ4MjwfAfidToirrfRZUtTB6tVPQkzJ7b3l15OrJ3gI6OYzDRpeCPMmJYCXPNovtAoj0H
	 rc8KxMftiAIihlcPIBroyuVB/eVddEzKuUDI4aUO44dgE0okznliUF+ovwzPv3tXi7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905176;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GJUMuzgDbAHyZ1VM0GnJyTbvARyyKgjIW+g/WkHdlAI=;
	b=aSegqRYgPywNNPN035DOANGvobmuI0Xku6B2GtxgZXWJRZevczkVK1l6UWrNC0coPK2c
	 KYSvx9qRPayT9GG0f3vtn/S5Gonoc1rHBiJg7wbZlhXZ1jpArrxA4waQ3aCSz5SaFEh9j
	 W95yaq7mqnP6IfGZieBPtn7wJrGvpIUKZUTWBeFsGcnt8C2/Sn4OKU9ohg5vcwgjZ3ktf
	 PZ4etM/Hp6HlLTPdQXL4+RPXfyDWRYmf9uUrn5IbO4HoxHKsIGlS5noMc3SPUxnIXDMKT
	 gI5faYICNlY6qGtXyz51ja2mIjH9+1v+/MREYslGlYtmzSJ4cTIxohUjdrxN/igkyAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nqAoQwGk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B814606A327;
	Thu, 10 Dec 2026 12:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nqAoQwGk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E0E21F00936;
	Thu, 10 Dec 2026 12:19:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905176;
	bh=GJUMuzgDbAHyZ1VM0GnJyTbvARyyKgjIW+g/WkHdlAI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nqAoQwGkk6duyKu86Uj0TfNa5MOWU/JNYp/Plv2yKIjxqp4+f604CjpqGslxlG8Ha
	 l6UqCnvLp1cFeOn+yTUmVs/R5xU8x/5+0zauolIdGAQ4X8+u0O+LIXdBygt7Jc7hbN
	 OZbd2sV4AJIfOgvxzAtvb/TDq/czoRbIDG3JPPjn1ChHMC7c98KVAoEngbMn89kg9V
	 gx96OT0OTXzCuTnwqXOIWbHyMM2Ec+wB3bdsWNzJpZynOCS87fbTZ6KpbTZZvQH4Kx
	 8vgylbrGnp5UaMnslNlXTU2kanMkqVRmJ0Wa4qz1oNpdFl6D5Ye3reUpA+qhfrqGbo
	 1IpDX2na6k/Vg==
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
Subject: [PATCH dwarves 7/9] dwarf_loader: Only locate inline site parameters by values they hold
Date: Thu, 10 Dec 2026 12:19:05 +0000
Message-ID: <20261210121908.2046792-8-almagui@kernel.org>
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

A location expression of more than one operation was passed to
parameter__multi_exprs(), which records its first register, or its first
constant, as the location of the whole parameter.  That suits function
parameters, whose registers it checks the ABI with, but for an inline site
it claims a location that does not hold the value:

 - parameter__decode_location() strips DW_OP_stack_value before passing
   the rest on, so a computed value is encoded as a load from its first
   register: clang's DW_OP_breg0 0, DW_OP_convert u64, DW_OP_convert u32,
   DW_OP_stack_value for an int held in rax becomes *(%rax).
 - an expression computing the value, e.g. DW_OP_breg5 0,
   DW_OP_const4u 0xffffffff, DW_OP_and, DW_OP_stack_value, is likewise
   encoded as a load from its register, or the first of DW_OP_lit2,
   DW_OP_lit3, DW_OP_shl as the constant.
 - of pieces, the first register is used for the whole value even when
   it holds only part of it, e.g. a 16-byte struct of which only the
   second half is in rbx (DW_OP_piece 8, DW_OP_reg3, DW_OP_piece 8) is
   encoded as %rbx.

And a value in memory whose address is loaded, e.g. DW_OP_breg5 0,
DW_OP_deref without DW_OP_stack_value for a value at *(rdi), is encoded
as *(%rdi), one load short.  So is a value stored in a global, e.g.
DW_OP_addr X, or DW_OP_addr X, DW_OP_deref_size 4, DW_OP_stack_value,
which is encoded as the address X: only DW_OP_addr X, DW_OP_stack_value
has the value X.

At inline sites, strip integer conversions that keep the bytes of the
parameter, and a single piece that holds all of it, then locate the
parameter only by a single operation or a complete register pair, and
not when that takes two loads, or a load from a DW_OP_addr; otherwise
it is unavailable.  Function parameters are decoded as before.

Where the site of an inline is not its DW_AT_entry_pc but only its
lowest address, as with clang, which does not emit DW_AT_entry_pc, also
do not read a parameter from memory by a single location expression,
e.g. DW_OP_fbreg 16 for a struct in a stack slot.  Such an expression
claims to hold over the whole inline, but clang can hoist an instruction
of the inline above the stores of its arguments, so at the site the
slot may not be written yet.

For an x86_64 vmlinux built with GCC 16, 32738 of 782764 inline site
parameter locations, all of them wrong, become unavailable: 20315
*(reg), 9538 *(reg+off), 1393 addresses of globals holding the value,
1102 constants, 388 registers and 2 reg+off, and 356 more loads short of
the value.  E.g. find_next_bit()'s addr was encoded as &uv_nmi_cpu_mask,
rather than the cpumask pointer stored there.  275 parameters gain a
location from a whole piece.  For an arm64 vmlinux built with clang,
8056 loads become the registers holding the values, 17329 locations
become unavailable and 10 are gained.  Not reading memory by a single
expression at sites without DW_AT_entry_pc drops 4055 more locations for
the arm64 vmlinux, all of them loads, and 3 for the x86_64 one.
Function BTF is unchanged for both.

Assisted-by: LLM
Signed-off-by: Alan Maguire <almagui@kernel.org>
---
 dwarf_loader.c | 142 +++++++++++++++++++++++++++++++++++++++++++++----
 dwarves.h      |   1 +
 2 files changed, 133 insertions(+), 10 deletions(-)

diff --git a/dwarf_loader.c b/dwarf_loader.c
index cac48f3..0d28542 100644
--- a/dwarf_loader.c
+++ b/dwarf_loader.c
@@ -1768,6 +1768,64 @@ static bool dwarf_expr__has_stack_value(Dwarf_Op *expr, size_t exprlen)
 	return false;
 }
 
+/*
+ * Does the DW_OP_convert @op leave the low @size bytes of the value it
+ * converts unchanged?  An integer conversion does when its type is at least
+ * that wide; the generic type, operand 0, is an address-sized integer.
+ */
+static bool dwarf_op__convert_keeps_value(Dwarf_Attribute *attr, Dwarf_Op *op,
+					  uint8_t size, uint8_t addr_size)
+{
+	Dwarf_Word encoding;
+	Dwarf_Attribute enc;
+	Dwarf_Die type;
+
+	if (op->atom != DW_OP_convert && op->atom != DW_OP_GNU_convert)
+		return false;
+	if (op->number == 0)
+		return size <= addr_size;
+	if (dwarf_getlocation_die(attr, op, &type) != 0 ||
+	    dwarf_formudata(dwarf_attr(&type, DW_AT_encoding, &enc), &encoding) != 0)
+		return false;
+	switch (encoding) {
+	case DW_ATE_boolean:
+	case DW_ATE_signed:
+	case DW_ATE_signed_char:
+	case DW_ATE_unsigned:
+	case DW_ATE_unsigned_char:
+		return dwarf_bytesize(&type) >= size;
+	default:
+		return false;
+	}
+}
+
+/*
+ * Is the expression a value of @size bytes held whole in two registers: one
+ * address-sized piece in the first, the rest in the second?
+ */
+static bool dwarf_expr__is_reg_pair(Dwarf_Op *expr, size_t exprlen,
+				    uint16_t size, uint8_t addr_size)
+{
+	return exprlen == 4 && size > addr_size && size <= 2 * addr_size &&
+	       dwarf_op__is_reg(expr[0].atom) && expr[1].atom == DW_OP_piece &&
+	       expr[1].number == addr_size &&
+	       dwarf_op__is_reg(expr[2].atom) && expr[3].atom == DW_OP_piece &&
+	       expr[1].number + expr[3].number == size;
+}
+
+/* Is the last operation the only piece, and does it hold all @size bytes? */
+static bool dwarf_expr__is_whole_piece(Dwarf_Op *expr, size_t exprlen, uint8_t size)
+{
+	if (exprlen < 2 || !size || expr[exprlen - 1].atom != DW_OP_piece ||
+	    expr[exprlen - 1].number < size)
+		return false;
+	for (size_t i = 0; i < exprlen - 1; i++) {
+		if (expr[i].atom == DW_OP_piece || expr[i].atom == DW_OP_bit_piece)
+			return false;
+	}
+	return true;
+}
+
 static uint8_t parameter__loc_size(const struct parameter *parm, const struct cu *cu)
 {
 	uint16_t size = parm->type_byte_size ?: cu->addr_size;
@@ -2128,7 +2186,8 @@ static bool dwarf_cu__frame_base_at(struct dwarf_cu *dcu, Dwarf_Addr pc,
  */
 static void parameter__decode_location(Dwarf_Attribute *attr, struct conf_load *conf,
 				       struct cu *cu, Dwarf_Die *die,
-				       struct parameter *parm, Dwarf_Addr site_addr)
+				       struct parameter *parm, Dwarf_Addr site_addr,
+				       bool site_is_entry)
 {
 	Dwarf_Addr base, start, end;
 	Dwarf_Op *expr, *entry_ops;
@@ -2156,6 +2215,11 @@ static void parameter__decode_location(Dwarf_Attribute *attr, struct conf_load *
 		if (exprlen == 0)
 			continue;
 
+		size = parameter__loc_size(parm, cu);
+		/* A single piece that holds all of an inline parameter is it. */
+		if (site_addr && dwarf_expr__is_whole_piece(expr, exprlen, size))
+			exprlen--;
+
 		/*
 		 * Expressions can have form
 		 * DW_OP_fbreg -40, DW_OP_stack_value ; or
@@ -2170,22 +2234,65 @@ static void parameter__decode_location(Dwarf_Attribute *attr, struct conf_load *
 		had_stack_value = expr[exprlen - 1].atom == DW_OP_stack_value;
 		if (had_stack_value)
 			exprlen--;
+		/*
+		 * Conversions of the value that keep the bytes of an inline
+		 * parameter, e.g. clang's DW_OP_breg0 0, DW_OP_convert u64,
+		 * DW_OP_convert u32, DW_OP_stack_value for an int held in
+		 * rax, do not change it.
+		 */
+		while (site_addr && had_stack_value && exprlen > 1 &&
+		       dwarf_op__convert_keeps_value(attr, &expr[exprlen - 1],
+						     size, cu->addr_size))
+			exprlen--;
 		if (exprlen > 0) {
 			had_deref = expr[exprlen - 1].atom == DW_OP_deref ||
 				    expr[exprlen - 1].atom == DW_OP_deref_size;
 			if (had_deref)
 				exprlen--;
 		}
+		/*
+		 * Without DW_OP_stack_value the expression computes the
+		 * address of the value: after an explicit DW_OP_deref, e.g.
+		 * DW_OP_breg5 0, DW_OP_deref for a value at *(rdi), reading
+		 * it takes two loads, which an inline site location cannot
+		 * describe.
+		 */
+		if (site_addr && had_deref && !had_stack_value)
+			continue;
+		/*
+		 * A single expression, e.g. DW_OP_fbreg 16 for a struct in a
+		 * stack slot, claims to hold over the whole inline.  When the
+		 * site is only the lowest address of the inline, not its
+		 * DW_AT_entry_pc, the slot may not be written yet there: clang
+		 * can hoist an instruction of the inline above the stores of
+		 * its arguments.  Do not read such a parameter from memory.
+		 */
+		if (site_addr && !site_is_entry && start == 0 && end == (Dwarf_Addr)-1 &&
+		    exprlen == 1 && (had_deref || !had_stack_value) &&
+		    (expr->atom == DW_OP_fbreg ||
+		     (expr->atom >= DW_OP_breg0 && expr->atom <= DW_OP_breg31)))
+			continue;
 		if (exprlen == 0)
 			continue;
 
 		if (exprlen != 1) {
-			parameter__multi_exprs(expr, selected, cu, exprlen, parm);
+			/*
+			 * Function parameters take the registers they are
+			 * passed in from the pieces of such an expression.  At
+			 * an inline site that only locates a value held whole
+			 * in a register pair; otherwise the expression computes
+			 * the value, or holds only some of it.
+			 */
+			if (!site_addr)
+				parameter__multi_exprs(expr, selected, cu, exprlen, parm);
+			else if (dwarf_expr__is_reg_pair(expr, exprlen,
+							 parm->type_byte_size,
+							 cu->addr_size))
+				parameter__record_loc_reg_pair(parm, expr[0].atom,
+							       expr[2].atom);
 			continue;
 		}
 
-		size = parameter__loc_size(parm, cu);
-
 		switch (expr->atom) {
 		case DW_OP_reg0 ... DW_OP_reg31:
 			if (selected)
@@ -2244,6 +2351,14 @@ static void parameter__decode_location(Dwarf_Attribute *attr, struct conf_load *
 							    false);
 			break;
 		case DW_OP_addr:
+			/*
+			 * Only DW_OP_addr X, DW_OP_stack_value has the value X.
+			 * Without DW_OP_stack_value, or after DW_OP_deref, the
+			 * value is stored at X, which takes a load that an
+			 * inline site location cannot describe.
+			 */
+			if (site_addr && (!had_stack_value || had_deref))
+				break;
 			if (selected)
 				parameter__record_loc_const(parm, expr->number, cu->addr_size,
 							    false, true);
@@ -2271,7 +2386,8 @@ static void parameter__decode_location(Dwarf_Attribute *attr, struct conf_load *
 
 static struct parameter *parameter__new(Dwarf_Die *die, struct cu *cu, struct conf_load *conf,
 					struct ftype *ftype, int param_idx,
-					bool decode_location, Dwarf_Addr site_addr)
+					bool decode_location, Dwarf_Addr site_addr,
+					bool site_is_entry)
 {
 	struct parameter *parm = tag__alloc(cu, sizeof(*parm));
 
@@ -2328,7 +2444,8 @@ static struct parameter *parameter__new(Dwarf_Die *die, struct cu *cu, struct co
 			parameter__record_attr_const_value(&attr, cu, parm);
 		parm->has_loc = dwarf_attr(die, DW_AT_location, &attr) != NULL;
 		if (parm->has_loc)
-			parameter__decode_location(&attr, conf, cu, die, parm, site_addr);
+			parameter__decode_location(&attr, conf, cu, die, parm, site_addr,
+						   site_is_entry);
 	}
 
 	return parm;
@@ -2348,7 +2465,7 @@ static int formal_parameter_pack__load_params(struct formal_parameter_pack *pack
 			continue;
 		}
 
-		struct parameter *param = parameter__new(die, cu, conf, NULL, -1, false, 0);
+		struct parameter *param = parameter__new(die, cu, conf, NULL, -1, false, 0, false);
 
 		if (param == NULL)
 			return -1;
@@ -2389,17 +2506,20 @@ static struct formal_parameter_pack *formal_parameter_pack__new(Dwarf_Die *die,
  * emits for an inline entered between instructions of the caller, and
  * otherwise fall back to the start address.
  */
-static uint64_t inline_expansion__entry_addr(const struct inline_expansion *exp,
+static uint64_t inline_expansion__entry_addr(struct inline_expansion *exp,
 					     Dwarf_Die *die)
 {
 	Dwarf_Addr entry, base, start, end;
 	ptrdiff_t offset = 0;
 
+	exp->site_is_entry = false;
 	if (!dwarf_hasattr(die, DW_AT_entry_pc) || dwarf_entrypc(die, &entry) != 0)
 		return exp->ip.addr;
 	while ((offset = dwarf_ranges(die, offset, &base, &start, &end)) > 0) {
-		if ((start <= entry && entry < end) || entry == start)
+		if ((start <= entry && entry < end) || entry == start) {
+			exp->site_is_entry = true;
 			return entry;
+		}
 	}
 	return exp->ip.addr;
 }
@@ -2428,6 +2548,7 @@ static struct inline_expansion *inline_expansion__new(Dwarf_Die *die, struct cu
 		exp->ip.addr = 0;
 		exp->high_pc = 0;
 		exp->site_addr = 0;
+		exp->site_is_entry = false;
 		exp->nr_parms = 0;
 		INIT_LIST_HEAD(&exp->parms);
 
@@ -2975,7 +3096,8 @@ static struct tag *die__create_new_parameter(Dwarf_Die *die,
 {
 	struct parameter *parm = parameter__new(die, cu, conf, ftype, param_idx,
 					       ftype != NULL || exp != NULL,
-					       exp != NULL ? exp->site_addr : 0);
+					       exp != NULL ? exp->site_addr : 0,
+					       exp != NULL && exp->site_is_entry);
 
 	if (parm == NULL)
 		return NULL;
diff --git a/dwarves.h b/dwarves.h
index 7edfa70..cf284be 100644
--- a/dwarves.h
+++ b/dwarves.h
@@ -875,6 +875,7 @@ struct inline_expansion {
 	size_t		 size;
 	uint64_t	 high_pc;
 	uint64_t	 site_addr;	/* where execution enters the inline */
+	bool		 site_is_entry;	/* site_addr is DW_AT_entry_pc */
 	struct list_head parms;
 	struct function	 *function;
 	uint16_t	 nr_parms;
-- 
2.56.0

