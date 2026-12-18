Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593607;
	b=dL2s0+IAAwOkmk8pUVXcEK0WkXdLcc6w4JbfGlEYdWubDmLiQMXyp5YIxSdT2vhlBkAQ
	 9YkXxC3I2jl480ENMqrz52Q5qKD04b4zpj31v+M2FC6rU18kn8Kqr+lyUDbUhxTZ+cScx
	 Duapf+jIOBV2GhfCtDf0jSb7hk6Rs2yZPDwE7p0Zkoig4yLyZZgeJC8WY0tx6l/AJm77e
	 McEu0qPzcMDvdIbVGYgDez8i/P4ehO+ZWpfwMQpokcn9V3ts5JASXM0+finE7EsgOeB1P
	 dMkYlb4uOk39FMVNRx3MDlgEtUkdHqv29ei0Qs98DhCELmFouKlt95H3Hemrw4+TaDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593607;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iLovGswYt9nyzd7uzH3EEOlcDvwTfY3g2Zd1BV32TOA=;
	b=z2b5NmDGWHGB4OVfHfpfr5QHHwJGr47USDQSMvrnF9/U4gdiGbwkUIj8LazMXzWsSgYm
	 jN2GzpwjXvJ+poqK29ORiwi+mzMQiuwKiijt05AwZ0Pnr7YljtcqDp/SPJYqiA/xwd5CI
	 Nm4s7Hl/ybUjRkPyA1Yqg+PY84YDu9h36upLyhHo719nLcV5iT3Krnrkk/8MM3EKaVeqI
	 3gT4LOlViBTWKhfSM++BmTRA/8/8EX2oLuGi5+t7ouXyVWY1qf7nPcKv44qtYXWNpBwIc
	 bMA8QKlCS/46wlRQjAHbctY419RhJvvGyiqtlgltBOdVROfjX6zqSGGOfaunjMnQPrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eF0ZbAB3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB13606A32E;
	Fri, 18 Dec 2026 11:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eF0ZbAB3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38B5C1F000D9;
	Fri, 18 Dec 2026 11:33:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593606;
	bh=iLovGswYt9nyzd7uzH3EEOlcDvwTfY3g2Zd1BV32TOA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eF0ZbAB3ctF1GU58+Wfjp0j/gIeO7RmbOLZhRe7u2fK3YI5w9jSltMZTuBeo7fv3a
	 pXbYP0Wih9ZJV7/wY+UVOzuByJ8bvq/zoa0fsdOTIVmNv3HSASP3bCbZCxP11D31H1
	 6/5jOydMWTwsuJHZE/Q/plkx9SsW5Ub6pS5hecqnOtqIdY8Z08c0lGHANP54Me9S4D
	 p8tylQ4/j20XRhhsJ9cnjvibrhmvwUqjpLN1qA0bgLas3A70vM4KWURRUSRSqaYYZe
	 NLlz+Yz9RJRhheuBPchuR2kAU0z8hnfQuENhyEVuJhudh5+PNGQWfikeP0dtFJMCEm
	 UdtZt0YbyuOhw==
From: Jiri Olsa <jolsa@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Alan Maguire <alan.maguire@oracle.com>
Cc: bpf@vger.kernel.org,
	dwarves@vger.kernel.org
Subject: [PATCH dwarves 2/5] btf_encoder: Factor out address to section lookup
Date: Fri, 18 Dec 2026 12:33:02 +0100
Message-ID: <20261218113305.37626-3-jolsa@kernel.org>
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

The btf_encoder__inline_addr_to_section function finds the executable
section and the offset in it for the address of an inlined instance.

Move the lookup to btf_encoder__addr_to_section function that takes
the section flags to match, so it can be used for addresses in data
sections in following change.

There's no functional change intended.

Assisted-by: LLM
Signed-off-by: Jiri Olsa <jolsa@kernel.org>
---
 btf_encoder.c | 30 ++++++++++++++++++++++--------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/btf_encoder.c b/btf_encoder.c
index b23d7c297f81..564ed41975a9 100644
--- a/btf_encoder.c
+++ b/btf_encoder.c
@@ -3247,10 +3247,14 @@ static int btf_encoder__add_loc_param(struct btf_encoder *encoder,
 	return 0;
 }
 
-static bool btf_encoder__inline_addr_to_section(struct btf_encoder *encoder,
-						Dwarf_Addr addr,
-						uint32_t *section_idx,
-						uint32_t *section_offset)
+/*
+ * Find the section with all the @flags set that @addr belongs to and
+ * the offset of @addr in that section.
+ */
+static bool btf_encoder__addr_to_section(struct btf_encoder *encoder,
+					 Dwarf_Addr addr, uint64_t flags,
+					 uint32_t *section_idx,
+					 uint32_t *section_offset)
 {
 	Dwarf_Addr offset, bias;
 	Elf_Scn *section;
@@ -3259,27 +3263,27 @@ static bool btf_encoder__inline_addr_to_section(struct btf_encoder *encoder,
 
 	/*
 	 * DWFL accounts for ET_REL relocations and identifies the actual
-	 * executable section for ET_EXEC inputs.
+	 * section for ET_EXEC inputs.
 	 */
 	offset = addr;
 	section = dwfl_module_address_section(encoder->cu->dwfl, &offset, &bias);
 	idx = section ? elf_ndxscn(section) : 0;
 	if (idx && idx < encoder->seccnt &&
-	    (encoder->secinfo[idx].flags & SHF_EXECINSTR) &&
+	    (encoder->secinfo[idx].flags & flags) == flags &&
 	    offset <= UINT32_MAX)
 		goto found;
 
 	/*
 	 * DWARF PCs in ET_DYN files are link-time addresses, whereas DWFL
 	 * expects runtime addresses. Match PIE and shared-object addresses
-	 * directly against their executable ELF sections instead.
+	 * directly against their ELF sections instead.
 	 */
 	if (gelf_getehdr(encoder->cu->elf, &ehdr) == NULL ||
 	    ehdr.e_type != ET_DYN)
 		return false;
 
 	idx = get_elf_section(encoder, addr);
-	if (!idx || !(encoder->secinfo[idx].flags & SHF_EXECINSTR))
+	if (!idx || (encoder->secinfo[idx].flags & flags) != flags)
 		return false;
 
 	offset = addr - encoder->secinfo[idx].addr;
@@ -3291,6 +3295,16 @@ found:
 	return true;
 }
 
+/* Inlined instances are located in executable sections. */
+static bool btf_encoder__inline_addr_to_section(struct btf_encoder *encoder,
+						Dwarf_Addr addr,
+						uint32_t *section_idx,
+						uint32_t *section_offset)
+{
+	return btf_encoder__addr_to_section(encoder, addr, SHF_EXECINSTR,
+					    section_idx, section_offset);
+}
+
 static int btf_encoder__add_inline_expansion(struct btf_encoder *encoder,
 					     struct inline_expansion *ie)
 {
-- 
2.56.1

