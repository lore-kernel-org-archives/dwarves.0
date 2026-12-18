Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593590;
	b=JgdfFCXNUHw3eWM00qwYKB1CTOjTIjSUfUdHFhXOUpsyyz0XHPh0exn1UF5eP0ZimKEb
	 jCgBFRxdO5VIyS3oGSbCcRnOQEk9EtntGdhHTi9v+84vin+PpLZQvqbRTcuVADPrGQ3lA
	 EDQd5+R+OxZCm/CIv9J4zByyT82LOnx9GaZOkOjEhYSXGHlQxJrlZIc9IwVH7FBPWcDhy
	 z3+e+gOEkhgkq4IM04uXroW+47ehKbttGlvm8WNBPGt3+NRNtozz+DkBG/l4yiu+6Z4es
	 KWiFOBm576d4vd7wAkgNS2a85XUJxGxXdMqVi1npPZfdb7ccVdaz+CWBkQvUQN4MtCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593590;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HJlBB4rnakFJ9NBgyaJm1FWrQ2R3K6jt6+F84QzkJkg=;
	b=xNbCRpjZlh/fZyvHVYUpZpkLunzemgm/ePZNbEGaJhelINaP7RdrsnjgbMwP5Q05iF8v
	 Fh4XliXsbXQDupmbJAkb4LbFEjOszLBlAKJjB56ly1zZJJg2Bxgdk8eDmVs9xYfXGZqbp
	 iy9gNGyCYHsC24ryPZfO8z1OInPE8umWGURxfdioOPtBPzBpPj3PTtJ55YYl2lOH0a4Gz
	 d2K/oYVbyg0q6aB1pXcaG8Ic7cbkypE5XnmKxUTOR3JazMODyUpbRyOekXqFVj/Cdzp/p
	 wnoGs3LoJgB4CD0l3XOEVzVlsz6zxsMVAEP0PW1a2M2KHpRLWuYHO6DzZnlytxKssfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILVYDq7q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213C6606A69C;
	Fri, 18 Dec 2026 11:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILVYDq7q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 394561F000E8;
	Fri, 18 Dec 2026 11:33:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593589;
	bh=HJlBB4rnakFJ9NBgyaJm1FWrQ2R3K6jt6+F84QzkJkg=;
	h=From:To:Cc:Subject:Date;
	b=ILVYDq7qPSgBActjv5/HRzf+UYrN2CQ/HCnHSI2NKEnqsML94QZjdU77IrnAvQI6T
	 Fnox2mls8oMdprGO9z26mzMmb2aoUZixAjRqs3t0C7RsoGEm3R3ql6PrHnz63t8ErO
	 h60cJcGpe8A8xfFfWhcO7ea2PG0BPIW+Muq47Gyfqw+/RimwwfSSVRzplLORys8/tT
	 mC9gT/RM0thcLFTgVHyJ9t3gzyQ/UtHHH2v0SHv2NUyVB+ffvkPOy/VeA5wXcDRK3G
	 yxwL22w8OQ5GIWAG2MkYhHvZ1C4FrvbqgYcv4qVveZWvdjGJej7afVYTRWk631k+a5
	 Mt4AIf6glfY6A==
From: Jiri Olsa <jolsa@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Alan Maguire <alan.maguire@oracle.com>
Cc: bpf@vger.kernel.org,
	dwarves@vger.kernel.org
Subject: [PATCH dwarves 0/5] btf_encoder: Encode module inline address arguments
Date: Fri, 18 Dec 2026 12:33:00 +0100
Message-ID: <20261218113305.37626-1-jolsa@kernel.org>
X-Mailer: git-send-email 2.56.1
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

hi,
the address argument (DW_OP_addr) of an inlined function is encoded
as an offset from the image base. That works for vmlinux, but not for
kernel modules, which are relocatable objects with sections loaded
separately, so the encoded value can't be used.

This patchset encodes such address as an offset in its section and
stores the section name in the name of the LOC_PARAM type:

  [19] LOC_PARAM '.data' size=8 flags=0x6 vlen=2 values='address 0x0'
  [20] LOC_PARAM '.bss' size=8 flags=0x6 vlen=2 values='address 0x20'
  [21] LOC_PARAM '.rodata' size=8 flags=0x6 vlen=2 values='address 0x0'
  
There's no change for vmlinux.
  
The kernel changes that allow the LOC_PARAM name in the kernel and
add the btf__add_loc_param_opts function to libbpf are merged, but
we still need one more patch on top of that [1]. The libbpf submodule
needs to be synced once that patch is merged.

The kernel LOC_PARAM name check fix [2] is marked for stable, because
the 7.4 kernel without it rejects the LOC_PARAM name as invalid. So
this should be released once the fix is in 7.4 stable.

thanks,
jirka


[1] https://lore.kernel.org/bpf/20261217093539.1178532-1-jolsa@kernel.org/
[2] https://lore.kernel.org/bpf/20261216114153.1076562-2-jolsa@kernel.org/
---
Jiri Olsa (5):
      btf_encoder: Don't encode address arguments without a base
      btf_encoder: Factor out address to section lookup
      btf_encoder: Encode module address arguments relative to their section
      pfunct: Print the section of section-relative addresses
      tests: Check address arguments of relocatable object in btf_inline.sh

 btf_encoder.c       | 94 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++-------------
 dwarves.h           |  3 +++
 pfunct.c            | 35 ++++++++++++++++++++++++++++++----
 tests/btf_inline.sh | 54 ++++++++++++++++++++++++++++++++++++++++++++++++++---
 4 files changed, 166 insertions(+), 20 deletions(-)
