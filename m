Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593598;
	b=MAAHYQIDEPCsO+nTUMovLlOiVd2gQSSAM+9AAa4t7H/hz2kbC232e0fBLcGwwYbbNkQY
	 MYmwm4LRLdh2pYjJUfD+u1uLpnpZmRkX/0W4H7ypfLRC9OMC+16CAHx+Q57pqkIvun/tl
	 lCWRQ6cM7wcmxzKicRBb4aVAx3klVkycfpFlEpK6FSUOLr0Ep48qBgOZ2wTCyuCPKG6ZY
	 Pm/DBRkGnYaZ17AAQAYdIiUxA/9GWsIIQ5OYieWy5c9gi7rCJfTR8XesNvvq+Xbn8d5n3
	 Hh+KGPyeItb5j0LzUxzgLbeLc8DohP/JLgDNUqMU5osZpom5TeHHANR/PTwsRwIqTkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593598;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=J4DxQHm4BiXJGM9T2rcqYccp03fStXn+5A6Gq/WgQ+U=;
	b=Ux/mX40cmj0+wRwjIfCs7NufUiD9nSUJ42ePpqF7qEFR5NJLA8vWHZP5U9SCoFy1kXeF
	 FBR0fGPQH7lC2ujd/wdolisI/pnoqlrfEjkRuOdnCeO7qqgFPbNYhDdmnJtcJZ5xc6F4h
	 DvflsYHgkuXlagC74AchEc3mFrBHxYzaXX1JBvsOPYO5igFvAYU9YQflPgvw+gu41Jdi0
	 vaYO8q+9l3hz/18JUeQrFO8/yMHiBjvw7E5y40G3BIXDjvuoYUWfP5jkqfeUiJDgFjPWP
	 HKynBODo7iegy0dC/EXIU4AWqgB/xQZSXbi6QqbT15ycyLoAcDTmlothNeYYbtst24A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ja2iIVNT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 641D3606A33A;
	Fri, 18 Dec 2026 11:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ja2iIVNT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2D8A1F000DA;
	Fri, 18 Dec 2026 11:33:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593598;
	bh=J4DxQHm4BiXJGM9T2rcqYccp03fStXn+5A6Gq/WgQ+U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ja2iIVNTQPsT/J9M5X5gRcqRSdKYu1cr6FlGQTrnlDLhRI07/gkwa42bNbWwemq45
	 xbWRyAI9qxZNTQKvaELkpB+lHcZ4bqmDhVeSftDw37agJKrAvjjQ4JbtyIZKlsj3nN
	 f2s0HBHq+Q4Zt9Byy9zCwwpqvNf6aAf/9jrmKWGlz+Aq8w9gY/9zmmLF7HC+5HjFPH
	 hE8sE2Xv6VuSjBoIruZnMya83KOckARtaRVxTajtW5jngr6RKesF3fv6K2EpPMDX3g
	 V5Xnm8oKN9W3cgOEDES0zawIasj6JKTjWVs1GeYtyAxL41qj7Wpduq5U3frJkuKImp
	 HkwHmKlsEwtPA==
From: Jiri Olsa <jolsa@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Alan Maguire <alan.maguire@oracle.com>
Cc: bpf@vger.kernel.org,
	dwarves@vger.kernel.org
Subject: [PATCH dwarves 1/5] btf_encoder: Don't encode address arguments without a base
Date: Fri, 18 Dec 2026 12:33:01 +0100
Message-ID: <20261218113305.37626-2-jolsa@kernel.org>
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

An inlined function argument whose value is an address (DW_OP_addr) is
encoded as BTF_LOC_PARAM_CONST | BTF_LOC_PARAM_ADDR, with the value
stored as an offset from the lowest allocated section address, so the
consumer can add the runtime base of the image to it.

That works for vmlinux, but not for kernel modules. A module is a
relocatable object, the address we get from DWARF comes from the
section layout libdwfl makes up to apply the relocations, and the
loaded module has no single base, its sections are placed in separate
allocations. The encoded offset can't be turned into a runtime address.

Don't encode the address for relocatable objects, the argument ends up
without location and the consumer knows it's not available.

Also when the address is below the base we kept the absolute address
in the value, which is documented to be an offset. Treat that as
argument without location as well.

Assisted-by: LLM
Signed-off-by: Jiri Olsa <jolsa@kernel.org>
---
 btf_encoder.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/btf_encoder.c b/btf_encoder.c
index c23b12e7e7cc..b23d7c297f81 100644
--- a/btf_encoder.c
+++ b/btf_encoder.c
@@ -208,6 +208,7 @@ struct btf_encoder {
 	struct elf_secinfo *secinfo;
 	size_t             seccnt;
 	uint64_t           addr_base;
+	bool               is_rel;
 	int                encode_vars;
 	struct btf_encoder_func_states func_states;
 	struct btf_encoder_func_states loc_states;
@@ -3091,6 +3092,7 @@ struct btf_encoder *btf_encoder__new(struct cu *cu, const char *detached_filenam
 		}
 
 		encoder->addr_base = addr_base == UINT64_MAX ? 0 : addr_base;
+		encoder->is_rel = ehdr.e_type == ET_REL;
 
 		if (!found_percpu && encoder->verbose)
 			printf("%s: '%s' doesn't have '%s' section\n", __func__, cu->filename, PERCPU_SECTION);
@@ -3174,10 +3176,12 @@ static bool ftype__has_uncertain_arg_loc(struct cu *cu, struct ftype *ftype)
 
 #define BTF_LOC_PARAM_FBREG	0xffffffff
 
-static int btf_encoder__add_loc_param(struct parameter *param, uint64_t base,
+static int btf_encoder__add_loc_param(struct btf_encoder *encoder,
+				      struct parameter *param,
 				      struct loc_param *lp)
 {
 	uint8_t size = param->loc_size ?: sizeof(uint64_t);
+	uint64_t base = encoder->addr_base;
 	uint64_t value;
 
 	memset(lp, 0, sizeof(*lp));
@@ -3189,9 +3193,18 @@ static int btf_encoder__add_loc_param(struct parameter *param, uint64_t base,
 		lp->size = size;
 		lp->flags = BTF_LOC_PARAM_CONST;
 		if (param->loc_addr) {
+			/*
+			 * The address is encoded as an offset from the image
+			 * base. A relocatable object has no image base, its
+			 * sections are loaded separately, so there is no
+			 * offset that would describe the address.
+			 */
+			if (encoder->is_rel || value < base) {
+				memset(lp, 0, sizeof(*lp));
+				return 0;
+			}
 			lp->flags |= BTF_LOC_PARAM_ADDR;
-			if (value >= base)
-				value -= base;
+			value -= base;
 		}
 		if (param->loc_signed)
 			lp->flags |= BTF_LOC_PARAM_SIGNED;
@@ -3310,7 +3323,7 @@ static int btf_encoder__add_inline_expansion(struct btf_encoder *encoder,
 	}
 	inline_expansion__for_each_parameter(ie, param) {
 		if (param->idx < loc->nparams)
-			btf_encoder__add_loc_param(param, encoder->addr_base,
+			btf_encoder__add_loc_param(encoder, param,
 						   &loc->params[param->idx]);
 	}
 	err = btf_encoder__save_func(encoder, ie->function, NULL, loc);
-- 
2.56.1

