Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798388805;
	b=UftgQ53poV6+OZsBVaeH0bykh7HmBgoPkVAkXdi/YpYv/0BjTk0I1xOhpa/me6pg9kjl
	 PVFcQD33O5lnEbfs1mXMNdakNA6C1GLuXpna+9KwX2kKCFJ5ZhBI4iuRLoxOlPCWQplFx
	 U5zJbcMx/FWiiBCW0FDq3CQYZCmQY0BN5iH2GGV3x/+c2mK08aznp4u1hjr5etjU0gJKj
	 8AVBEQunBHdcv0r0aDZp/waCrQCuRIXFhXv4XUY7gr3k+4P6gFpq/UaXWBk1RPVCH5ggi
	 Uo2L/e0pReZTRpAIFGd9ppQc4CAmguPtLZDE2xvRD0V08g5Qe/l2fNYVFnDJnbQWtcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798388805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RV9bEgKvjMVITkhAcZEOMwDLVhW7aM0p+em2bIssVcU=;
	b=HPhkdQEyLCd9yD99QCU4CgZMiNiM1hpoKPYdgWxx/ERhAqx5Y7ZxyPrnTiYcg3NL1GPx
	 zIBBprfRJBeZMkzWM36w/+eaFmQcG/820CzD8gWi84Bgunyc7ydCFJwM19i23mBliRGc/
	 e0ei1pBG3UYI1uZyJ0p8/Le/XBb32eMMrSuMUlMJW2YYqc2F3f9zmKuT89bSdlWsZqchg
	 dfpAanbUHpeOfP7zmFNUpkcpXg0r2rB9x/g9fO4TXmQa1ynHDNc7nxE6mhXS2dVWOD8bN
	 RqidfDHH7CvX7Z1pxov5C0l/PDsWrPst06oYLXtT7S9Mjr1xoAuyk/Ngvt3+LC74N7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D/hHUycS";
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1296A606A31A
	for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 16:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1296A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D/hHUycS
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3c9992c6956so2882311fa.0
        for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 08:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798388803; x=1798993603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RV9bEgKvjMVITkhAcZEOMwDLVhW7aM0p+em2bIssVcU=;
        b=D/hHUycSzlva5Y1PWtuviHuRD+mNCXIH8B5P2uKtazRqPGa/aEA1CIh4JQ8/zlzQne
         fvJ5dpeNvgmpTWwXlkn5tpKBJJLzCc/7PqDLYUXmdbLYYAlmpixfakk7ejw+35Yvf9Hz
         7poj46pbGLHAqy/Vx6N8NY6tFaFC+wRbQFTYATsCGmxrR2DH+v3AHLQ9eS0X8pmCm0eH
         XwLhipBAtHdcXHDgjorVDZvT3YSIqn1xA3NeizIsqbQjt4mBijM3aAVTb+QeBYk5oZv9
         F5vRZKZDEUMfDwDTHvpmf2/Se0bxXI9LH0RVZVUq8rUr3tv1JHYsNTS0KACmW9U1edHA
         2Xxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798388803; x=1798993603;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RV9bEgKvjMVITkhAcZEOMwDLVhW7aM0p+em2bIssVcU=;
        b=yRoMtgSXFjOkd7mZgRqhhVYplU4DMAlUbUm6zdiUfDR74qiCMZNsP/UQ1fnjHpvooh
         i5qAlshzBagBI0PCBhKdSHNc+YrTLgXxWgI9bLQZ2iqjlbkVKZMqyqnR2GtazC78vsPR
         ydejN/exTEVMcO5rXM7aeL/a/UuKr147utNoLeoVZB+otRRbXRfBNHDX+lQg7vjQ+nE2
         p8d/yTaSMLveBmEPXhci/gc739v+suUqLBRDQKr/vM1ROjK8x0q8ABdNDDSHkIZoZovc
         DDiY/2fG9WtKQLW55rsltgmCdZTFuOeBiDzSyFchzE/2GKjhWQL3Dq1S8/troQA8kfEg
         cvEQ==
X-Gm-Message-State: AB4q+uFk1c6NHpMRXZduaA0s5r/0zsqrwjnfZ+iCd11tPWYTCa1WPY28
	oj3lDKQsvRdxXu6Lm9EKFkNyoGnT+vEmatFPyO7BBVksPwXqZtR1Hn8xwHm9y+1aHX8=
X-Gm-Gg: AZFdTZcpDkcafKQZFH+30BPRNVXQ120yDYlucmtWOaaUZ1K6nWQNROX/XljY7FbmxYX
	KNsWhDiwT6xDsHlMB9Pjn9inBCofLy4B+bZCTaJMvtaaIGK3YLVaEyLGFHiOUgaj5d4kWrcQdEx
	J9AW08dHy6fjdtj9xzzeur1uJ0gDgtTUm/4ge5uQG/tdqRVtCPNzXUv7SAMcWdn+VCNdnBI3D/U
	xkhTZO0NlxxCnEIxlfvbPBpod0yDvQbhICfjDaPV2/rRH2GKlSXV9/bFtGHZw45bATcmSEUEDr6
	My4ZqAPmcMt7BOokR4ZlwxEKxku1wptXLiVPc0zaGJFC4oOkWp8K9mWmBPx/IVB8XIzf+MmtIjb
	YLX5ua7WU6cwPnpyETNSEafWACviA1mabNyWKdG2OGtdY5YtiGVLzCxR3AFTUu0NMrG34xWRIM1
	QaqxyeG3Bm2UdowaMY6O7WhbkyYIwOS1Vgxhb6jVRyxqH/1VXPBnAU1ipXwt5H7U8QBgVNony+I
	Z1NjUbtfAo3MZNjOr00wwCqQ5g+NJwqSyl4IRVRnCJT94T7iuYM7n0HWFJFwn26y/sW6GJ1yxKI
	tiP3KrR3MEeMC2pLrEYZxzfUyh+VTdnJKoSXmHk5XEAJtpfGZFsfnR9iI/33AKdBFI+Yjq/O3/O
	4lu+qsz0JM8Cj9PBZhthBN7ztPtGthw/NODqw1u9IlSiIEGQ6x4ot
X-Received: by 2002:a2e:a902:0:b0:3b0:3ea6:94b6 with SMTP id 38308e7fff4ca-3c254b20930mr41701701fa.25.1798388802860;
        Sun, 27 Dec 2026 08:26:42 -0800 (PST)
Received: from localhost.localdomain ([80.247.205.32])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bf722cbe44sm58848101fa.1.2026.12.27.08.26.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:26:42 -0800 (PST)
From: Ichimoku Kagenou <elmokinghamae259@gmail.com>
To: dwarves@vger.kernel.org
Cc: acme@kernel.org,
	almagui@kernel.org,
	Ichimoku Kagenou <elmokinghamae259@gmail.com>
Subject: [PATCH 0/4] dwarves, btf: Fix tag__size() OOB read, decl_tag lookup, and NUL termination
Date: Sun, 27 Dec 2026 11:25:47 -0500
Message-ID: <20261227162552.35944-1-elmokinghamae259@gmail.com>
X-Mailer: git-send-email 2.47.3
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

This series fixes three independent bugs in BTF loading, size calculation,
and function decl tag encoding, and adds a standalone regression test:

1. dwarves: Guard tag__size() against non-type tags with type == 0.
   Reproduced as an ASan heap-buffer-overflow when running
   `pdwtags -F btf /sys/kernel/btf/vmlinux`.
2. btf_loader: Restore cu__type() lookup (before falling back to
   cu__tag()) for non-function types (regression from 1e392004663d),
   and warn on unsupported component_idx >= 0 for non-functions
   instead of misattaching member tags to the parent type.
3. btf_encoder: NUL-terminate tmp_value in btf_encoder__add_func(),
   matching tmp_name earlier in the file (spotted by code inspection;
   not runtime-reproduced locally due to no clang / gcc >= 16).
4. tests: Add a synthetic raw-BTF regression test covering const void
   size calculation and struct BTF_KIND_DECL_TAG handling.

Testing on Debian (gcc 14.2.0, x86_64, mawk, no bpftool/clang):
- All 4 commits build cleanly via
  `LC_ALL=C ./scripts/build-check-series.sh origin/master`
  (commit 3/4 only had its commit message amended afterwards)
- tests/btf_void_and_decl_tag.sh fails on unpatched build-dbg and
  passes under ASan/UBSan build-asan
- `pdwtags -F btf /sys/kernel/btf/vmlinux` under ASan no longer hits the
  tag__size() heap-buffer-overflow (exits 0)
- `LC_ALL=C PATH=$PWD/build-asan:$PATH ./tests/tests` (78 tests, prior to
  adding test 4/4): 77 pass/skip; only test 74 (reproducible_build.sh)
  fails due to missing bpftool in this environment

(Note: the pre-existing UBSan shift-exponent-32 warning in
btf_loader.c:class__infer_alignment() is addressed separately in the
earlier BTF/prefcnt patch series.)

Ichimoku Kagenou (4):
  dwarves: Guard tag__size() against non-type tags with type 0
  btf_loader: Restore decl tag lookup for non-function types
  btf_encoder: NUL-terminate tmp_value in btf_encoder__add_func()
  tests: Add regression test for void qualifier size and struct decl
    tags

 btf_encoder.c                  |  1 +
 btf_loader.c                   | 25 ++++++----
 dwarves.c                      |  7 ++-
 tests/btf_void_and_decl_tag.sh | 89 ++++++++++++++++++++++++++++++++++
 4 files changed, 112 insertions(+), 10 deletions(-)
 create mode 100755 tests/btf_void_and_decl_tag.sh

-- 
2.47.3

