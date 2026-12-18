Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593624;
	b=hnJAu416p+XwZpIrAhOUgPnIgjHcGNLtI06DCuRKtmqBpK/xfZs3bKKL4OlCtYm3uesm
	 54rogHrbLysUxx2qZHBDL2ovnJDFhQrRHQMllszKfVphDaapLy7/k4JB3y1kxQwe5FkdD
	 ZDOsfSVgugL80+GPMqzVCCX1eUylUBhY7qFX5s71Kmd6lvTb1K2/yWCXIYZoETLsmICbD
	 eeRFFRvgflhcQjTO/dfVmKRH4SAiJif5YUPDyTTkM5CQUn4EmKlDtpqPf1hLqMU81ewrz
	 rONYcDetpb40PfPdGuj2uJwmwoYSXwmcrw+PgX6xjn3DXKNPX3jD8lFOGLbm8dFAPxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593624;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LG6B5Lk9d/jc4j6rDKkWwaGNrWuGTH8i2mlOFy/WznI=;
	b=XB+267tlcZRD1InNRipUnKkr10IUUcUpTKjYMThTG1UT5vF0qNx1y4FWwrmVWqVVfg2/
	 45MpA5Juqk5dFEbHjhUD687BD6FSRaVtXeLsLRgkVm60HGx3e7qLOClWnei8fp9LRGmq6
	 VCMFfQG9wJ1qRv5UKY5nKdI/PYYrBkSf3iJPMVYvKS/51eNRs6QpXri2rlYbGIVMu+77Z
	 fem5Amfkh6grx1CI1Hq97XZsZmICHG0kQndVLfzpJqbXjyHNtJYmGiu2aiIJg7KWocUOR
	 D2M4zJgKlg5teqapmM6k/R40Fi9UvA8zPY7PByVVbm2ze/C9ogILIJYXpGknKHwi0RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RewctnJS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B12F606A32E;
	Fri, 18 Dec 2026 11:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RewctnJS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D06A1F000D9;
	Fri, 18 Dec 2026 11:33:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593624;
	bh=LG6B5Lk9d/jc4j6rDKkWwaGNrWuGTH8i2mlOFy/WznI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RewctnJStl6Uye7vqY1J7ysVXT0KzouhwSi3Ewab8oEkzvUzyjDRZAn5yzVQXjH2s
	 bueJOepA1WU59ZpDIxfI1oqUsvpsy7/u2+O4SH6xXNxCTuYdSHttnaDrGy4hIFyt9+
	 WkLLNRBCToH/NDeHhsXpW88vDCjZpzDGKs1w1ioWDL4FQRasCHl6ZTdHpGYm5VzLvR
	 faZw7hBAenvsO+y/gdj7y9bMmCou/6vHo/8Axw2H8TVcI97LvUdW7imX1MVZaU+Fim
	 tTKwn2mz5e3BwYAp6XdbBLx0IXqXiuCEB5xxf2y8oIXimhYJwOuw15aZRRS/fdrygQ
	 xPkOQ164sVHUQ==
From: Jiri Olsa <jolsa@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Alan Maguire <alan.maguire@oracle.com>
Cc: bpf@vger.kernel.org,
	dwarves@vger.kernel.org
Subject: [PATCH dwarves 4/5] pfunct: Print the section of section-relative addresses
Date: Fri, 18 Dec 2026 12:33:04 +0100
Message-ID: <20261218113305.37626-5-jolsa@kernel.org>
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

The address argument of an inline site in a relocatable object is now
encoded as an offset in the section, which is stored in the name of
its LOC_PARAM type. The --inline_sites output still treats the value
as relative to the object base, or prints it with the section of the
inline site.

Use the section from the LOC_PARAM name, print the address when we
have the address of the section (through --elf or --running) and the
section with the offset otherwise:

  $ pfunct --inline_sites t.o.btf
  0x10 [.text +0x10] use_ptr(struct obj * o [addr .data+0], \
  int * arr [addr .bss+0x20], const char  * s [addr .rodata+0])

Assisted-by: LLM
Signed-off-by: Jiri Olsa <jolsa@kernel.org>
---
 pfunct.c | 35 +++++++++++++++++++++++++++++++----
 1 file changed, 31 insertions(+), 4 deletions(-)

diff --git a/pfunct.c b/pfunct.c
index b86fa9787f44..21917477509b 100644
--- a/pfunct.c
+++ b/pfunct.c
@@ -873,9 +873,15 @@ static const char *btf_reg_name(uint32_t reg, const struct elf_register_names *r
 	return buf;
 }
 
+/*
+ * @section is the name of the section the address location is relative
+ * to and @section_addr its address if we have it, @section is NULL for
+ * an address relative to the object base.
+ */
 static bool btf_inline_site__fprintf_loc(const struct btf_type *type,
 					 const struct btf_inline_site *site,
 					 uint64_t object_addr_base,
+					 const char *section, uint64_t section_addr,
 					 const struct elf_register_names *regs, FILE *fp)
 {
 	const uint32_t *values = (const uint32_t *)(type + 1);
@@ -891,7 +897,13 @@ static bool btf_inline_site__fprintf_loc(const struct btf_type *type,
 			value |= (uint64_t)values[1] << 32;
 		if (flags & BTF_LOC_PARAM_ADDR) {
 			fputs("addr ", fp);
-			if (object_addr_base != UINT64_MAX)
+			if (section && section_addr)
+				fprintf(fp, "%#llx",
+					(unsigned long long)(section_addr + value));
+			else if (section)
+				fprintf(fp, "%s+%#llx", section,
+					(unsigned long long)value);
+			else if (object_addr_base != UINT64_MAX)
 				fprintf(fp, "%#llx",
 					(unsigned long long)(object_addr_base + value));
 			else
@@ -943,6 +955,8 @@ static void btf_inline_site__fprintf(const struct btf_inline_site *site,
 	uint64_t section_addr = 0;
 	uint64_t object_addr_base = UINT64_MAX;
 	const struct elf_function *containing_function = NULL;
+	GElf_Shdr shdr;
+	size_t index;
 
 	if (!site->function)
 		return;
@@ -957,9 +971,6 @@ static void btf_inline_site__fprintf(const struct btf_inline_site *site,
 			object_addr_base = running->addr_base;
 	}
 	if (elf_symtab) {
-		GElf_Shdr shdr;
-		size_t index;
-
 		if (elf_section_by_name(elf_symtab->elf, &shdr, site->section_name, &index))
 			section_addr = shdr.sh_addr;
 		object_addr_base = elf__addr_base(elf_symtab->elf);
@@ -982,6 +993,8 @@ static void btf_inline_site__fprintf(const struct btf_inline_site *site,
 	ftype__for_each_parameter(ftype, param) {
 		struct tag *type = cu__type(cu, param->tag.type);
 		const struct btf_type *location = NULL;
+		uint64_t loc_section_addr = 0;
+		const char *loc_section = NULL;
 		char typebuf[128];
 
 		if (i)
@@ -991,9 +1004,23 @@ static void btf_inline_site__fprintf(const struct btf_inline_site *site,
 			fprintf(fp, " %s", parameter__name(param));
 		if (i < btf_vlen(proto))
 			location = btf__type_by_id(cu->priv, param_ids[i]);
+		/* The name is the section the address location is relative to. */
+		if (location && location->name_off)
+			loc_section = btf__name_by_offset(cu->priv, location->name_off);
+		if (loc_section) {
+			if (running) {
+				loc_section_addr = running_object__section_addr(running,
+										loc_section);
+			} else if (elf_symtab &&
+				   elf_section_by_name(elf_symtab->elf, &shdr,
+						       loc_section, &index)) {
+				loc_section_addr = shdr.sh_addr;
+			}
+		}
 		fputs(" [", fp);
 		if (!location || btf_kind(location) != BTF_KIND_LOC_PARAM ||
 		    !btf_inline_site__fprintf_loc(location, site, object_addr_base,
+						 loc_section, loc_section_addr,
 						 regs, fp))
 			fputs("unavailable", fp);
 		fputc(']', fp);
-- 
2.56.1

