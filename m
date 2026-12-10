Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905170;
	b=eoyp5F7qSTks8GE5dAF1GmcUqGHUY1kSewVSWS6tISbVE33Lx/Ioa5ZXhswIr/VBko19
	 WHU2csNTg0gE8pUNsTxe2TUNOHx2sCwd8ibloa3N2Cni+Fvl4+i3PGXq8i8B2vBd2frot
	 MwkcHRIV8mGvxiE2mFbR129wzLdqcYFXmD0ZK4E8Whf4gzXFkce4XxfGZ0ki6fHcFEque
	 jb+mBFjwfU9SM1yPzCtrV+gQZr5+DwNNAYkPctppzWlRhipEjuBUMuu4ZQ8iGsR4yxHKN
	 ZOXSnFD1Trjvaovfcpb3Fu8+FpNUaR2ZwG+QSS+gKQPELLKec1DVZU9Xq9YHcQYLieQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905170;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lGdn9WqNGdXsosLchV/dQx+GiqsLzp8NdwzWGcBjxXY=;
	b=tg5wOVKXmWVW49/RtQutYgkIm2YkAhO+Zkoqe0mLGiJcyk+1WWFAbiReu4S8KO1UnCyu
	 eTYbRRU9BdnMJdZq5g33RuR1C3lImx/ZML/Ft+eIYzSPcw4Ge1OklDlml1v7XN5x3UfsI
	 Ka3sE8KBCK4KxB5adTapdVdXWYgZfLKgJOSRFQnUasV6+YV+5jF5QdpwpMcZYJnnHEPA7
	 nXKRaEUaxtPFdiiw5hlI1wXW5FBZTk4SMnIFAqIWkvyhyf+kmN3zdrZ9RunHiC2Zmrf/n
	 B5vod7fd/+2HdhTbv4rF1Dbf04LAtdgRcUfZObaVUs4/VUgIo/f+WxExowDpauqbTcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEnPBajY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08AA7606A329;
	Thu, 10 Dec 2026 12:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEnPBajY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0DD91F0092B;
	Thu, 10 Dec 2026 12:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905169;
	bh=lGdn9WqNGdXsosLchV/dQx+GiqsLzp8NdwzWGcBjxXY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aEnPBajYtIkVZsKX1EtfC1D76MhhTRh4AUmUYzwzOaqZZk8g65Pk6R8+qw/Q46DOG
	 C0MkxhTTRYTNet9JK3FgE/xL+5G2YqepE09OdTue+MVXeg0eNK9s0kTauhY6iHnUoV
	 v2PJOpIUmZfq+qBWkCgDXn6vfL3FDM7si9ognciC9aZ7CSG91YphJK9q0v7499YoIp
	 NVxdMx5vw4tqcWfVphguGCC81MJ0J6ZPVQ00XY+TbFySAzB8peaUz18q+X3/mjjx99
	 kAOV96JhLcgt1iitffE975LGe29lS1I42Uzd7WpY18XLA4aQyaN5BaguZfgY4/rZG6
	 suMGdYY/zZ+Bw==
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
Subject: [PATCH dwarves 5/9] dwarf_loader: Resolve DW_OP_fbreg locations at inline sites
Date: Thu, 10 Dec 2026 12:19:03 +0000
Message-ID: <20261210121908.2046792-6-almagui@kernel.org>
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

DW_OP_fbreg is relative to the frame base of the enclosing concrete
subprogram.  GCC describes that frame base as DW_OP_call_frame_cfa,
which no register holds across the whole function, so BTF location
consumers that only have pt_regs at an inline site cannot evaluate
BTF_LOC_PARAM_FBREG.

An inline site has a fixed address, so resolve the frame base there at
encode time.  When decoding a DW_OP_fbreg location of an inline site
parameter, evaluate the DW_AT_frame_base of the enclosing concrete
subprogram, which is now tracked while it is loaded, at the site
address: register frame bases (as clang uses) are used directly, and
DW_OP_call_frame_cfa is looked up in the CFI (.debug_frame, which dwfl
relocates for ET_REL, falling back to .eh_frame for other inputs).  The
register + offset is folded into the parameter offset, giving a plain
REG[|DEREF]|OFFSET location such as *(%rbp-64).  The CFI matters:
without frame pointers the CFA is rsp-based, with an offset that
depends on the address.

Locations whose frame base cannot be resolved, e.g. a CFA defined by a
DWARF expression in functions that realign the stack, are reported as
unavailable, and the encoder no longer emits BTF_LOC_PARAM_FBREG.

For an x86_64 GCC vmlinux with frame pointers, 37377 of 37379 fbreg
locations are resolved, all rbp-based; the 2 in xfrm_send_migrate(),
which realigns its stack, become unavailable.  BTF size is slightly
reduced.

Assisted-by: LLM
Signed-off-by: Alan Maguire <almagui@kernel.org>
---
 btf_encoder.c  |  19 +++-----
 dwarf_loader.c | 118 ++++++++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 122 insertions(+), 15 deletions(-)

diff --git a/btf_encoder.c b/btf_encoder.c
index d4f776f..2023bf5 100644
--- a/btf_encoder.c
+++ b/btf_encoder.c
@@ -3166,8 +3166,6 @@ static bool ftype__has_uncertain_arg_loc(struct cu *cu, struct ftype *ftype)
 	return false;
 }
 
-#define BTF_LOC_PARAM_FBREG	0xffffffff
-
 static int btf_encoder__add_loc_param(struct parameter *param, uint64_t base,
 				      struct loc_param *lp)
 {
@@ -3213,18 +3211,11 @@ static int btf_encoder__add_loc_param(struct parameter *param, uint64_t base,
 		}
 		return 1;
 	}
-	if (param->loc_stack) {
-		lp->size = size;
-		lp->flags = BTF_LOC_PARAM_REG;
-		if (param->loc_deref)
-			lp->flags |= BTF_LOC_PARAM_DEREF;
-		lp->values[lp->nvalues++] = BTF_LOC_PARAM_FBREG;
-		if (param->loc_offset) {
-			lp->flags |= BTF_LOC_PARAM_OFFSET | BTF_LOC_PARAM_SIGNED;
-			lp->values[lp->nvalues++] = param->loc_offset;
-		}
-		return 1;
-	}
+	/*
+	 * DW_OP_fbreg locations were resolved to register + offset at the
+	 * inline site by the DWARF loader, or dropped; never emit
+	 * BTF_LOC_PARAM_FBREG, which consumers cannot evaluate from pt_regs.
+	 */
 	return 0;
 }
 
diff --git a/dwarf_loader.c b/dwarf_loader.c
index d8cabd3..cac48f3 100644
--- a/dwarf_loader.c
+++ b/dwarf_loader.c
@@ -192,6 +192,12 @@ struct dwarf_cu {
 	uint32_t  nr_excluded_cus;
 	Dwarf	  *dw;
 	struct conf_load *conf;
+	/*
+	 * Innermost concrete DW_TAG_subprogram being loaded: the function
+	 * that inline expansions nested in it have been inlined into.
+	 */
+	Dwarf_Die subprog;
+	bool	  in_subprog;
 };
 
 static int dwarf_cu__init(struct dwarf_cu *dcu, struct cu *cu)
@@ -2033,6 +2039,85 @@ static bool dwarf_loc__covers(Dwarf_Addr start, Dwarf_Addr end, Dwarf_Addr addr)
 	return (start <= addr && addr < end) || (start == addr && end == addr);
 }
 
+/*
+ * Decode a single-op "register + offset" DWARF expression, as used for both
+ * DW_AT_frame_base and CFA rules.  @reg is a DWARF register number.
+ */
+static bool dwarf_op__reg_offset(const Dwarf_Op *op, unsigned int *reg, int64_t *offset)
+{
+	switch (op->atom) {
+	case DW_OP_reg0 ... DW_OP_reg31:
+		*reg = op->atom - DW_OP_reg0;
+		*offset = 0;
+		return true;
+	case DW_OP_regx:
+		*reg = op->number;
+		*offset = 0;
+		return true;
+	case DW_OP_breg0 ... DW_OP_breg31:
+		*reg = op->atom - DW_OP_breg0;
+		*offset = dwarf_op__snumber(op);
+		return true;
+	case DW_OP_bregx:
+		*reg = op->number;
+		*offset = (int64_t)(Dwarf_Sword)op->number2;
+		return true;
+	}
+	return false;
+}
+
+/*
+ * Return the CFA at DWARF address @pc as register + offset, from the CFI
+ * of the module the CU belongs to.  Called with libdw__lock held.
+ */
+static bool cu__cfa_at(struct cu *cu, Dwarf_Addr pc, unsigned int *reg, int64_t *offset)
+{
+	Dwarf_Addr dw_bias, cfi_bias;
+	Dwarf_Frame *frame;
+	Dwarf_CFI *cfi;
+	Dwarf_Op *ops;
+	GElf_Ehdr ehdr;
+	size_t nops;
+	bool ret = false;
+
+	if (cu->dwfl == NULL || dwfl_module_getdwarf(cu->dwfl, &dw_bias) == NULL)
+		return false;
+	/* dwfl applies ET_REL relocations to .debug_frame like other debug sections. */
+	cfi = dwfl_module_dwarf_cfi(cu->dwfl, &cfi_bias);
+	/* .eh_frame is SHF_ALLOC, so its ET_REL FDE addresses are not relocated. */
+	if (cfi == NULL && cu->elf && gelf_getehdr(cu->elf, &ehdr) && ehdr.e_type != ET_REL)
+		cfi = dwfl_module_eh_cfi(cu->dwfl, &cfi_bias);
+	if (cfi == NULL)
+		return false;
+
+	if (dwarf_cfi_addrframe(cfi, pc + dw_bias - cfi_bias, &frame) != 0)
+		return false;
+	if (dwarf_frame_cfa(frame, &ops, &nops) == 0 && nops == 1)
+		ret = dwarf_op__reg_offset(&ops[0], reg, offset);
+	free(frame);
+	return ret;
+}
+
+/*
+ * Evaluate the frame base of the subprogram enclosing an inline site at
+ * DWARF address @pc as register + offset.  Called with libdw__lock held.
+ */
+static bool dwarf_cu__frame_base_at(struct dwarf_cu *dcu, Dwarf_Addr pc,
+				    unsigned int *reg, int64_t *offset)
+{
+	Dwarf_Attribute attr;
+	Dwarf_Op *ops;
+	size_t nops;
+
+	if (!dcu->in_subprog ||
+	    dwarf_attr(&dcu->subprog, DW_AT_frame_base, &attr) == NULL ||
+	    dwarf_getlocation_addr(&attr, pc, &ops, &nops, 1) != 1 || nops != 1)
+		return false;
+	if (ops[0].atom == DW_OP_call_frame_cfa)
+		return cu__cfa_at(dcu->cu, pc, reg, offset);
+	return dwarf_op__reg_offset(&ops[0], reg, offset);
+}
+
 /*
  * Decode the location of @parm.  For a function parameter (@site_addr 0)
  * the first location list entry approximates the location at entry, and
@@ -2115,6 +2200,27 @@ static void parameter__decode_location(Dwarf_Attribute *attr, struct conf_load *
 							  size);
 			break;
 		case DW_OP_fbreg:
+			/*
+			 * DW_OP_fbreg is relative to the frame base of the
+			 * enclosing subprogram.  GCC describes that as
+			 * DW_OP_call_frame_cfa, which no register holds across
+			 * the whole function, so a consumer that only has
+			 * pt_regs at the inline site cannot use it.  Resolve it
+			 * there into register + offset, e.g. rbp+16 once the
+			 * frame is set up, rsp+N before; if it cannot be, the
+			 * parameter is unavailable.
+			 */
+			if (site_addr) {
+				unsigned int reg;
+				int64_t fb_offset;
+
+				if (dwarf_cu__frame_base_at(cu->priv, site_addr, &reg, &fb_offset))
+					parameter__record_loc_reg(parm, DW_OP_reg0 + reg,
+								  fb_offset + dwarf_op__snumber(expr),
+								  had_deref || !had_stack_value,
+								  size);
+				break;
+			}
 			if (selected && size) {
 				int64_t loc_offset = dwarf_op__snumber(expr);
 
@@ -3502,10 +3608,20 @@ static struct tag *die__create_new_function(Dwarf_Die *die, struct cu *cu, struc
 		/* For clang, we determine if function signature changes via DW_AT_calling_convention
 		 * set to DW_CC_nocall.
 		 */
+		struct dwarf_cu *dcu = cu->priv;
+		Dwarf_Die saved_subprog = dcu->subprog;
+		bool saved_in_subprog = dcu->in_subprog;
+		int err;
+
 		if (cu->producer_clang)
 			function->proto.signature_changed = function__signature_changed(function, die);
 
-		if (die__process_function(die, &function->proto, &function->lexblock, cu, conf) != 0) {
+		dcu->subprog = *die;
+		dcu->in_subprog = true;
+		err = die__process_function(die, &function->proto, &function->lexblock, cu, conf);
+		dcu->subprog = saved_subprog;
+		dcu->in_subprog = saved_in_subprog;
+		if (err != 0) {
 			function__delete(function, cu);
 			function = NULL;
 		}
-- 
2.56.0

