Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149812;
	b=vaVcyWiMXKn15Tkd7Kr0C63X/Weq36une5F0NNaG2PBsfKMY7+fx/cktl8MbaVaZ0Chl
	 dwLumw9+uj55CtjB0YceXKQVL5wV4fq51rQv158zFfMKyVk/SLpu9pvxos4Jli0sA4oH1
	 ahX6TgvP82gYl/9YjC6Ip1qoXyqc5IHeCIEs1uYShPDWFSbYO6E+aL/ccmmJAYiX06d+4
	 jIHtMXZmeM77oy09jGgB/t4stiQGkqhn3Jz/mTOWaOIFnnGv1H0Opurp7+StAmPt6BHZK
	 Kv1HLbURx2G24LE1pfDEgtxk62wqEEngXOWEFxoLMRqzkawGG7xM0G4OnDAbmCDgynA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149812;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E64GiIMNb3L8crjR/2ENsuKLT5IBOrD6cBfhnyF2stc=;
	b=ZUBoROZIM0ZNLk80qAezrU1EIb/SHimmA8qTgueho2G8Xjdm2+YHXDIuHRiYEbRHO2nr
	 HWYFSsa93pcn0OsrPzt02RZk+IgPwAXV2Ab3VMdJloZWArwIf6Pi45s1YrK/vQyNtWlcT
	 Q8EX5TT9zjcfF5YAu8z4VLiWMAhcXUiP7Z5g2ybBywmqgop91is+E7/yi33A5o31qQtoY
	 8u6SsnB8wZL7xgfwghYhnk4AdQUkvS4uLTehxZl+sQY5nRUMMZX8C0hiwZeflwiyfF0hq
	 O1FRpFpEovf82EY5I93t3ki5fFKyOYk+89Hk1gPT9i51AvBXOhXANyImyqgUKEfOO6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2AWmOOJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB70606A325;
	Tue,  1 Dec 2026 18:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2AWmOOJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F6251F00893;
	Tue,  1 Dec 2026 18:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796149812;
	bh=E64GiIMNb3L8crjR/2ENsuKLT5IBOrD6cBfhnyF2stc=;
	h=From:To:Cc:Subject:Date;
	b=h2AWmOOJ+5+M5VtZg79DF/zbMMXkuCkFMf1EYEQWCZl/BNb5z5CwaWHxlQm4r3cM5
	 01HU0l2W297H1iY4FcDllKhHidqKsXaRc83t0tQ+Jx/Xij6Cp3Yp6zupKQQQVtxa0M
	 NP6HZRf80FmGw8DOJVKq6TS92rOkWlyKLgtW+EGFPl5+CO/wvo0DojZyU3a8zyCs4A
	 4LFm22xxRfCnhgGyWtLihvTm1qWefb3BPNHS6x5JMpoyI/x6u2bofpq96SY72sfD6U
	 l3Xo0smClW99q4HaYJG+YX83XyiREBZKmUUirVDa4xrdHaZdZgIijAAC2pdyr9zkaC
	 tvPwEZh8vv7fg==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Alan Maguire <alan.maguire@oracle.com>
Cc: Jiri Olsa <jolsa@kernel.org>,
	Clark Williams <williams@redhat.com>,
	dwarves@vger.kernel.org,
	bpf@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Stephen Brennan <stephen.s.brennan@oracle.com>
Subject: [PATCH v1 1/1] btf_encoder: Print the u32 overflow check offset as a u64
Date: Tue,  1 Dec 2026 15:30:06 -0300
Message-ID: <20261201183006.401544-1-acme@kernel.org>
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

From: Arnaldo Carvalho de Melo <acme@redhat.com>

The offset ignored in btf_encoder__encode_cu_variables() is a uint64_t,
printed with %zu.  That matches on 64-bit, where size_t is also 64-bit,
but on 32-bit x86 uint64_t is unsigned long long and gcc rejects it:

  btf_encoder.c:2893:88: error: format '%zu' expects argument of type
  'size_t', but argument 4 has type 'uint64_t' [-Werror=format=]

which breaks a Debug (-Werror) build on i386 since that check was added.
Use PRIu64, inttypes.h is already included.

Fixes: 5b5238c0aaff1dfd ("btf_encoder: Explicitly check addr/size for u32 overflow")
Cc: Alan Maguire <alan.maguire@oracle.com>
Cc: Stephen Brennan <stephen.s.brennan@oracle.com>
Cc: Jiri Olsa <jolsa@kernel.org>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 btf_encoder.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/btf_encoder.c b/btf_encoder.c
index 85376281da076cb2..ca102eb194b80f8d 100644
--- a/btf_encoder.c
+++ b/btf_encoder.c
@@ -2890,7 +2890,7 @@ static int btf_encoder__encode_cu_variables(struct btf_encoder *encoder)
 		}
 		if (addr > UINT32_MAX) {
 			if (encoder->verbose)
-				fprintf(stderr, "Ignoring variable '%s' - its offset %zu doesn't fit in a u32\n",
+				fprintf(stderr, "Ignoring variable '%s' - its offset %" PRIu64 " doesn't fit in a u32\n",
 					name, addr);
 			continue;
 		}
-- 
2.56.0

