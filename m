Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905160;
	b=c5O3tNEZ3ooHl5jkg1Xv9uAlDOMUVJ4W2caezkXGeJPxgaoJE4gUVEXndGUosZI77RHN
	 H5yokDt/96Er8ZItjYHk1wJ7srR+RV3lSc5JIkJ/s/GE7UH2HSSQdYsiCPGLuOgKWhMqw
	 ksnPE2lSiPwba7laNVc98Tv16nJgGf2PCotxNRleo4Y69JsJfKU2vl6WTdIUzDTXCmPE9
	 BMGR/lnjZI0Ls4BGL5bO/8Ew4dUxP+4VwQjeQHp8B9VPbewMztGM7hPo2SUXNStZhl76J
	 mY37R6PtOmtU8G1PRyZgUDBM02vvnMk5dCCoskeznp2S3dDkGdKicuDOXgpZT4CKtOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905160;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7u/ZOC2LNBpQiI2f+hoqpy8FPxsEUTZaEwIFm2UWs1I=;
	b=uNAoImyBrEXCVDEAeZWpYYsOW+mNFe5lZ32zwHYyFVu/sH10UTexDsjSs204e28k26ug
	 XcFSw9F8p5xM2o4da8tTOCtF8YSq+iKkTtEQqga/Gp+7FtxKQvgUGK82Y5mdPkV7DcjcM
	 J774qdBjhnSaz7XRGSyeLdeNuCj6rM/VAK0Pbz/E03VW74gSkmJayjsJvcokSz4JxnNeg
	 6atQdWXdqSQz7I65a9xCRD3PnlLa1g53LLYkmaJEgJyI6osGbNcsHVrv4Za+uW2EL1W8Q
	 m5I1ujGKay5Ct2WOlK0paqwwUECm2Z40zXGDawpxWT7QhxNsf1+qsh7i8liA5OTKyMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VZoRwvx/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F339B606A31A;
	Thu, 10 Dec 2026 12:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZoRwvx/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C15D81F00A06;
	Thu, 10 Dec 2026 12:19:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905159;
	bh=7u/ZOC2LNBpQiI2f+hoqpy8FPxsEUTZaEwIFm2UWs1I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VZoRwvx/o78wdsV2sBwkHEL+l4CLmjsINRX1PnsMBas16NoXAIOvZpHHAHpRix0fS
	 IBepkh5L2k8YhjBdq8vuRoerA00BhvtYeSJkGGbufRBGquChQQHkxMkmRD+SJQPLW3
	 hylM/iUmy/iawYe8A64iY8f/nX7ffSFKXbXSVcyEGzXro2FzemZhPk9SSzTVc8vdv3
	 lM0efIFaA2HP17zajol/Vhs7kkBtzmnJon0ADWA+hhFuvRHWys7Jza9pttAntgy3V8
	 8ouvYxo3RdyMj4STWjw4UrQgs8h9ACEdN8O4XNmx0nupO+Y0CS4hEsvGMzDoVf9kXF
	 zFzmxWpcuzMPQ==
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
Subject: [PATCH dwarves 2/9] dwarf_loader: Use DW_AT_entry_pc as the inline site address
Date: Thu, 10 Dec 2026 12:19:00 +0000
Message-ID: <20261210121908.2046792-3-almagui@kernel.org>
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

Inline sites are encoded at the lowest address of the inline expansion,
but with instruction scheduling that is often not where execution
enters it: argument setup and other code attributed to the inline can
be moved earlier, so at the lowest address the parameters are not
where the location information says they are.  E.g. task_pid_nr()
inlined into trace_initcall_start_cb() spans [0x4a,0x52) and
[0x5f,0x5f), with DW_AT_entry_pc 0x5f; at 0x4a "current" has not yet
been loaded into %rax, where tsk lives at 0x5f.

A tracer probing an inline needs the parameters at its entry, so record
the entry address separately from the start address (which is still
used for the extent of the inline when printing it), taking it from
DW_AT_entry_pc when present, and use it as the BTF site address.

GCC can also put DW_AT_entry_pc after all of the inline's code, when
that has been scheduled ahead of it, e.g. at the return of the calling
function: that is no entry.  As gdb does, only use DW_AT_entry_pc
within the ranges of the inline, or at the start of an empty one, which
GCC emits for an inline entered between instructions of its caller, as
for task_pid_nr() above; otherwise keep the lowest address.

For an x86_64 GCC vmlinux this moves the site address of 71023 of
565313 inline sites; 102 have a DW_AT_entry_pc after their code.  At the
lowest addresses, 123334 of the 797640 parameter locations encoded today
do not hold: for 123162 the location lists have no location there, and
for 172 a different one.  At the entry addresses that falls to 13275,
which the following change addresses.

Assisted-by: LLM
Signed-off-by: Alan Maguire <almagui@kernel.org>
---
 btf_encoder.c  |  2 +-
 dwarf_loader.c | 30 ++++++++++++++++++++++++++++++
 dwarves.h      |  1 +
 3 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/btf_encoder.c b/btf_encoder.c
index c1dc51d..d4f776f 100644
--- a/btf_encoder.c
+++ b/btf_encoder.c
@@ -3286,7 +3286,7 @@ static int btf_encoder__add_inline_expansion(struct btf_encoder *encoder,
 	int err;
 
 	if (!ie->function || !ie->name ||
-	    !btf_encoder__inline_addr_to_section(encoder, ie->ip.addr,
+	    !btf_encoder__inline_addr_to_section(encoder, ie->site_addr,
 						 &section_idx, &section_offset))
 		return 0;
 	ftype = &ie->function->proto;
diff --git a/dwarf_loader.c b/dwarf_loader.c
index dd9c2f0..4c76fea 100644
--- a/dwarf_loader.c
+++ b/dwarf_loader.c
@@ -2236,6 +2236,33 @@ static struct formal_parameter_pack *formal_parameter_pack__new(Dwarf_Die *die,
 	return pack;
 }
 
+/*
+ * Return the address at which execution enters an inline expansion; this
+ * is where a tracer probes it and where its parameter locations must hold.
+ * Instruction scheduling often moves code belonging to the inline (or to
+ * the caller, attributed to it) ahead of that point, so the lowest address
+ * of its ranges can be reached before the arguments are set up.
+ * DW_AT_entry_pc names the actual entry, but GCC can also put it after all
+ * of the inline's code, scheduled ahead of it.  As gdb does, only use it
+ * within the inline's ranges, or at the start of an empty one, which GCC
+ * emits for an inline entered between instructions of the caller, and
+ * otherwise fall back to the start address.
+ */
+static uint64_t inline_expansion__entry_addr(const struct inline_expansion *exp,
+					     Dwarf_Die *die)
+{
+	Dwarf_Addr entry, base, start, end;
+	ptrdiff_t offset = 0;
+
+	if (!dwarf_hasattr(die, DW_AT_entry_pc) || dwarf_entrypc(die, &entry) != 0)
+		return exp->ip.addr;
+	while ((offset = dwarf_ranges(die, offset, &base, &start, &end)) > 0) {
+		if ((start <= entry && entry < end) || entry == start)
+			return entry;
+	}
+	return exp->ip.addr;
+}
+
 static struct inline_expansion *inline_expansion__new(Dwarf_Die *die, struct cu *cu, struct conf_load *conf)
 {
 	struct inline_expansion *exp = tag__alloc(cu, sizeof(*exp));
@@ -2259,6 +2286,7 @@ static struct inline_expansion *inline_expansion__new(Dwarf_Die *die, struct cu
 
 		exp->ip.addr = 0;
 		exp->high_pc = 0;
+		exp->site_addr = 0;
 		exp->nr_parms = 0;
 		INIT_LIST_HEAD(&exp->parms);
 
@@ -2287,6 +2315,8 @@ static struct inline_expansion *inline_expansion__new(Dwarf_Die *die, struct cu
 					exp->ip.addr = start;
 			}
 		}
+
+		exp->site_addr = inline_expansion__entry_addr(exp, die);
 	}
 out:
 	return exp;
diff --git a/dwarves.h b/dwarves.h
index 07d85e6..7edfa70 100644
--- a/dwarves.h
+++ b/dwarves.h
@@ -874,6 +874,7 @@ struct inline_expansion {
 	const char	 *name;
 	size_t		 size;
 	uint64_t	 high_pc;
+	uint64_t	 site_addr;	/* where execution enters the inline */
 	struct list_head parms;
 	struct function	 *function;
 	uint16_t	 nr_parms;
-- 
2.56.0

