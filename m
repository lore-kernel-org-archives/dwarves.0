Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509925;
	b=B+ZnkyFcidnroMMrGOgdVwpCBuREOH9KifjzlkyUc9j18fJKHWRatQJOJoh/o7RXzMMh
	 71oTSu3E9JLgltpiPqGAg/RhbLpi9db0pe09hjbSBzmYY2Ajn+u8Mlt+Fg2uyzXGaRrDC
	 U4ATjq14sQTGdb04BFfOe0dVLpmzSOnZfo+2fp2lxR1gp+HLNNi6COq+udqs7njZvUAf8
	 tro3iPaU0o08c2fQeqJOaVg8bUXO3Km8f1s42NsW22rfDZ6vhmKAa3hSAQgo0G2l2uSj8
	 Ptc7PdSF8t5sT+7DpKS+fp7pU6b5wemroqEDVpfmaBWsc6tOVNgrY29Yea4H01BKYvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JYS4uaDXDxod1qYOGxiNkDTAy3doNB9+UagZddv8xpM=;
	b=bCco0OUUscInsR6u3VeatFxeHwDmk9BhbksAbGialhC6K9dma9WMGq44op5A/NOIrvt/
	 AAdtlZRE3nxcYuU9WfTDgHGNOww16rhWFhEYRbwjYuRbkLfK+kpZtLJ2w7Q0ZLoRUyPcC
	 d+tX2pS9pdqOmN295+3z8+BPbrDA0E1fhs+ZFF3wic2V7EQ3ch6QyGO9+j8FvdNdjySn1
	 arN0AGQImekQeX2PqQDAKs0Ilj7cUj/NEs3NcNkDyomcCRbEHXHob6yS2CwCYc+3D1eig
	 zD/CUexLozeghPurJ2tkBBdPmoVvcYJRWd2BAb/cMJgsHtxAbYhl2cg6Q/abuvIkZBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fWdjF/d7";
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79833606A682
	for <dwarves@vger.kernel.org>; Tue, 29 Dec 2026 02:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79833606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWdjF/d7
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3bed8664bbcso48417061fa.1
        for <dwarves@vger.kernel.org>; Mon, 28 Dec 2026 18:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509922; x=1799114722; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JYS4uaDXDxod1qYOGxiNkDTAy3doNB9+UagZddv8xpM=;
        b=fWdjF/d76BlzrepViL4PDaCEwTBT7KhZocGe2eCEsFnS6y32NdchAtU/qqZWmNkHJX
         NfFpySgS/XDBIAYegAE01BP6HbnE/VflKHdhbpPHfwob5Pf1yI89MROBrlkbT/GV77n7
         k3rcH9h0QNklr2YVrAklJS9QoCLbZd3GMPuZd+j/lpSu3nzjby3vXB4x/CbAre4JEUqN
         6ZqSVfQ+/33T9Mr6ar8/oVUbrmjJpeOPXKGA5XVs5ZZdYGzhRYrw6H+ZTKxar4DsA+ux
         t80avC0WfbyEdyhxbYe8DECwDVRFPaHeBXudZE4mopj0clWcZv4wvqNN9ctwZF++LTYY
         PD/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509922; x=1799114722;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JYS4uaDXDxod1qYOGxiNkDTAy3doNB9+UagZddv8xpM=;
        b=SHDiOJwlanaf9Pwm8mE/B+BqOZrGwGXIAcVtrjWAh5B5KnFsFHFKOEIZzuDKhZLBCl
         +1z6CmqWlvtynQH1y6w6OqmoOePUqGo6m/ZttneLJiVN2ylIvKw9gg0bX8udPgCwzMpK
         d7G7dezDKo51xtm1g724qfODKVRlcsLCL3M5ze6mQAi9QEFQDy2x0bE3AJ4ChQOs7zFx
         E7kizXQBoD4bNGVYY3FP9+Gp5EqouEBCjQyBmbvNeJAhjM4OQhNb8m4du4kk/FrK6imu
         +QNlsfXHAzplxt8yQDfjSWfPottdH/SC8mAI+IrO+EVmqTuKWYAZ+7u0A5vZh/ghFMkZ
         DdpQ==
X-Forwarded-Encrypted: i=1; AL+hErFA7LVNmvSUT8PHO5HPoB/CoE6XpTsmsbVGki4WnomsS48nP6Z7WF6vqb6YEohAvaVi4IRAQPMo@vger.kernel.org
X-Gm-Message-State: AB4q+uGcaY5EYgQ/PAGrZY7TWt2dWY4z2T8oaPRiAYjjTxRjaO/rZP55
	A52TQ8Ehruoqxv1Xkc2RnF8UI23B76/bYK50XtHAiVYPhF3EUSxSdnLQ
X-Gm-Gg: AZFdTZfHesljW/p5Bt1zisjQTMDcW+y52wHI8vMFubX/seP5AJEiwaI4er53MHGt8Vz
	t9BQrNlKPF9u7nEHaXOzE0UQ9QkNJXBt9dFgZexR8MXyMKNX/M4ojrAVjWvLwNhl+hUV1pTQ9wq
	jwwNvhP3nVih/idapahK9p/FosqkMQn/tp6zohU/8vZRNZ3Ch1X/JUZg1qO6lMft13JirmkJgyQ
	BmHxLBqWxP+YKf3CkhHL6EUqeOYyld77R6jMq9sDWWV2Svd36LswObazXEV/ufAtk14TDGu+xgS
	dxA1+J+QWb2KsZZuH+iJtaKbNxSAF0QY3ffNftIN8NqbxTGZ8vXZCm9ciD9cRcvZ84hO101RWUb
	h364e/H5ew3dURgWkmMAsK5vsWOfi2r9eb4f+xWYWvLgDyLLNljOYZGTOl8I2HMINY0doTDV9dd
	OVcZlhfQ+OWAmmgBnwk6O3D9bPgJN95yKh87oy5q7+FrBH1CouDO+hvjduE3QDXkgoS9F/VO/GL
	uOtjyWbUdRGdTyNkj3d9Qm1v0rEE5ap/J0VgOI1INQFC06F9VYoWgc5W3kRJxPgzmgcW1EcDLpk
	E1CcfiM/PSEOA/lH6n91ycsAWzxiIPo1YPYJ9LCGr1WFfhAfj8Iptc2vzw9XsBhFKhyFwHyMZWa
	JGgUy9f+R4/z0ZS/UvohrYe0FJCOZ6NPhPaq62yG74JONgjp0Dbmt
X-Received: by 2002:a05:651c:50e:b0:3c6:d75d:e4b6 with SMTP id 38308e7fff4ca-3c6d75de693mr22826211fa.15.1798509922261;
        Mon, 28 Dec 2026 18:05:22 -0800 (PST)
Received: from localhost.localdomain ([144.31.74.242])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm71375811fa.16.2026.12.28.18.05.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:05:22 -0800 (PST)
From: Ichimoku Kagenou <elmokinghamae259@gmail.com>
To: Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	dwarves@vger.kernel.org,
	Alan Maguire <almagui@kernel.org>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	rust-for-linux@vger.kernel.org
Subject: [PATCH bpf-next 0/2] libbpf: eliminate O(N^2) btf_hash_struct() collisions on Rust BTF
Date: Mon, 28 Dec 2026 21:05:15 -0500
Message-ID: <20261229020518.52512-1-elmokinghamae259@gmail.com>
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

btf_hash_struct() currently hashes only struct/union name, size, vlen,
and member name_off/offset, ignoring member types. On Rust binaries and
CONFIG_RUST=y kernels, monomorphized enum variants (such as Option<T>::Some)
and bindgen Option<extern "C" fn(...)> vtable fields collapse into a single
hash bucket (K=1,171 / 687,386 pairs on vmlinux; K=292 / 79,648 on ripgrep),
causing btf_dedup_struct_type() to degrade toward O(N^2).

This series adds a bounded, FWD- and ENUM-equivalence-safe 1-hop member
type signature (with FUNC_PROTO support and fuzzer-safe bounds checking)
to btf_hash_struct() and a split-BTF selftest covering the equivalence
invariants.

Patch 1/2: libbpf: include FWD-safe 1-hop member signature in btf_hash_struct()
Patch 2/2: selftests/bpf: test 1-hop struct hash FWD/ENUM64/FUNC_PROTO invariants

Verification summary:
- Byte-for-byte identical BTF (sha256sum match) across all 12 tested
  targets (vmlinux C-only, vmlinux C+Rust, 4 Rust .ko standalone & split,
  ripgrep, and synthetic huge_merged.o).
- vmlinux (CONFIG_RUST=y): -5.0% wall time, -4.5% cycles (-565M),
  btf_dedup_is_equiv() -30.4% cycles; C-only vmlinux -3.0% (no regression).
- Rust .ko standalone: 19.2% to 30.2% faster.
- Synthetic Rust enum stress (huge_merged.o): 5.28s -> 0.63s (8.38x faster).

Ichimoku Kagenou (2):
  libbpf: include FWD-safe 1-hop member signature in btf_hash_struct()
  selftests/bpf: test 1-hop struct hash FWD/ENUM64/FUNC_PROTO invariants

 tools/lib/bpf/btf.c                           | 132 ++++++++++++++++--
 .../bpf/prog_tests/btf_dedup_split.c          |  97 +++++++++++++
 2 files changed, 214 insertions(+), 15 deletions(-)

-- 
2.47.3

