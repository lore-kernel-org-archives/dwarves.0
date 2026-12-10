Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905156;
	b=W/MGMakJKnKFAL99PccbhGyQAjijKu6lkgp9Ws5sjcl7a+C4GnnpQfpGKnXncUbe3ir0
	 OV81GyfnGiz8tC8AmRMC4LP+0bLrWl1Zq/z5DgCGaZ+gkXF6fqXlm35EQjCwa4B0wtv39
	 IpeePvTLS/3diOQwzJcszAxxaMvPs35Esz9EqQV7+k1tAGYI++ZnCn79M+090KiqwyGop
	 sSEO4hCia+WGXeqd16mzB9agGpJKP/fj+TPeZPIeFS+NEEdM7l+nFRF7jTuJ8UgmYOo/H
	 vkjhFJMiA1SAUAsiTAZO6jd9yOnywCQeW13CTFVMd2e7X5pFGnFPlOs3siKIs8mmgZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905156;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hQIhagxvxGE9gLkzhdx0iQpWiitxwJuIiW+n61D7sN4=;
	b=VKzas9x+GOg1G3jYYEQtqMeIqExEyua7F9FPvnaaC7sylern43Sqyi06Lku7lKR2hK/x
	 u13yr0j68O9Ef/wLfu3eUr3uX/60IoaaYTML8H5tIIkTnzNXoauWo3kBW5gQUoft/aYV5
	 efhIqXvxc6RepoORhSCprulElsApLEh8CVIjNO3S2gjLuA6+vCcDbYzIQqHqcj5xXbBY3
	 ZCCd2zIpXWzLczb+klly8xfqOG0GpV6mNS1gyhnz+7qojKrPXPXkqYixHkPc9wB9m4EKG
	 Dp3KnLHHipobeT774t+C4VfO3UlYWG7ZtHWqPgmu6tH05x1/wtP2tB0dCjMm8kPpSkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYzHQ8nw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF47606A31A;
	Thu, 10 Dec 2026 12:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYzHQ8nw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 646481F00A04;
	Thu, 10 Dec 2026 12:19:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905156;
	bh=hQIhagxvxGE9gLkzhdx0iQpWiitxwJuIiW+n61D7sN4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HYzHQ8nw5kKYGJQEK2KJNb1OWKyaGKxi8hEnftUklxRNLL8R/EKMyNERzAkyfsbv9
	 WlhtkVj4ThRYZHFWwYDgUhszONI9pCXAD64nD6P4dHRhJV3dCcT9KkH8cSU/XmZwWS
	 KH1OvukjqdPonPia7yTRIcXO7Fzk4P1BV8BgdA3/cJAhGkqTDCSZ0gHhV7Pg/YmhSb
	 iZhk3ZDSUaw/YcbSeVLpY08K/1IiO7QdnvP6k4GnrUrVmua6E9qyvJzzQn6hD3llK7
	 gTjFkDfhazB0h1+3/Dr3gltfpClqZEUH8LymChV0djktWujMsi3U6nC2pymbHU0LmN
	 IgbpAvBegvd7Q==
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
Subject: [PATCH dwarves 1/9] btf_encoder: Apply the module bias to inline site addresses
Date: Thu, 10 Dec 2026 12:18:59 +0000
Message-ID: <20261210121908.2046792-2-almagui@kernel.org>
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

btf_encoder__inline_addr_to_section() passes the DWARF address of an
inline site to dwfl_module_address_section(), which takes an address in
the module as dwfl reported it: the DWARF address plus the module's
bias.  The bias is 0 for an ET_EXEC file such as an x86_64 vmlinux, but
not for an ET_DYN one such as an arm64 vmlinux, which is linked with
-pie: dwfl gives it a bias of 0x10000.  The site addresses of such a
file then fall 0x10000 further into the module, and are encoded at that
offset in the section found there, 0x10000 short of the site: e.g. the
class_preempt_notrace_constructor() inlined into
trace_event_raw_event_initcall_level() is encoded as being in
io_pollfree_wake().  Only addresses below the bias, for which dwfl finds
no section, so that the ET_DYN fallback matches them directly, are
encoded right.

Add the bias to the address first.  Before this, only 1978 of the
772083 inline sites of an arm64 vmlinux built with clang were at the
address the DWARF gives them; now they are.  x86_64 vmlinux BTF is
unchanged, as are modules, whose bias is 0.

Fixes: 1797505f1f75 ("pahole: Support inline BTF location encoding")
Assisted-by: LLM
Signed-off-by: Alan Maguire <almagui@kernel.org>
---
 btf_encoder.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/btf_encoder.c b/btf_encoder.c
index d76e102..c1dc51d 100644
--- a/btf_encoder.c
+++ b/btf_encoder.c
@@ -3233,16 +3233,20 @@ static bool btf_encoder__inline_addr_to_section(struct btf_encoder *encoder,
 						uint32_t *section_idx,
 						uint32_t *section_offset)
 {
-	Dwarf_Addr offset, bias;
+	Dwarf_Addr offset, bias, dw_bias = 0;
 	Elf_Scn *section;
 	GElf_Ehdr ehdr;
 	size_t idx;
 
 	/*
 	 * DWFL accounts for ET_REL relocations and identifies the actual
-	 * executable section for ET_EXEC inputs.
+	 * executable section for ET_EXEC inputs.  It takes module addresses,
+	 * which differ from DWARF addresses by the module's bias: e.g. 0x10000
+	 * for an arm64 vmlinux, whose first PT_LOAD is at file offset 0x10000.
 	 */
-	offset = addr;
+	if (dwfl_module_getdwarf(encoder->cu->dwfl, &dw_bias) == NULL)
+		dw_bias = 0;
+	offset = addr + dw_bias;
 	section = dwfl_module_address_section(encoder->cu->dwfl, &offset, &bias);
 	idx = section ? elf_ndxscn(section) : 0;
 	if (idx && idx < encoder->seccnt &&
-- 
2.56.0

