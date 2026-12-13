Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193580;
	b=wHt4KxvtnWxwQ61dWhq/X15CE30nFwmMYOzrqwRQkWLg3tVpjMw4xL6o/kpwSN1fcGcB
	 i5fLcybJgWzmJP9VH72PhpgUMWZiUJZYMuXpkgcS07Xut7F3pvoGpb3g+ozgvQt9AymWw
	 /6rxxd29Ulawr+mGEh1HITCxQiyXGT6O87UzBkIwxoeuW8u7oLChVvDaAU7rKO+O6ZW0G
	 WBVqN/5ZAHIGXUXVvW0tfqYPvqcG5Ebtb0hGFfNTeWRpc/syMhph4ZOOhX4RgINKCpLBx
	 XOqNRi3UMHnZRL/a7Yy+sXz1jcUJrMkZEIpDcUZLJZBbu5mrYt7EMv7cb2OewhCld0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193580;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kYY84MpwbG+kVC8fGlD3OdjQfupSQ5s5esE6/mLUzA0=;
	b=EF3ArTC9bC1SqEli53GGEA8dqJcp1z/sxVTb0dtclEG0rba1mjImP8Koe90MO9hcWZ1A
	 yuq1mOZKeINFAXEEK0opxNdJV2bXX0o/fVJOfrZYKA08ABjXzZpnORCgjJITOWfoFq0MZ
	 acZrHHhIgqYZ3rBV8InFTTKVY4fpW/RmO54U7Tm7jSDlb+hSSbFWdjx8kBS92ngfUBhQA
	 /lCL+fYdk3nCF58CUrwTF2hvhIayX5ABNpO9xijGPICbcNGmL7gOIIOcEZwM98gF5pq97
	 rtR0b3DCs9ZHs32ysnRV5vnQHZD7HTm7Y1x6uCPlKavNMDPgfbvrKqpSio3Hxdw/IoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FLZto2ft;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E015606A31D
	for <dwarves@vger.kernel.org>; Sun, 13 Dec 2026 20:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FLZto2ft
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA3BA1F00936;
	Sun, 13 Dec 2026 20:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193580;
	bh=kYY84MpwbG+kVC8fGlD3OdjQfupSQ5s5esE6/mLUzA0=;
	h=From:To:Cc:Subject:Date;
	b=FLZto2ftykY9uJjEjnAnXBfCyyWm/4lpQbu0XIlPE5K2HfO1Irl90AJR31N/+jc6d
	 B5TUepEIPxbLwITNiKg5xHd29FLLwgLk6VXmTWrG0HeiNptd9G3LagBLAbM5h8neNw
	 8xWtdvX57m3ypeH0XRZeCDKSe3ve/jn5iU9B2reDliRcMYFTA19CAZp/ad9uHl0pHr
	 PN2Cz2Ha8G1rd/ZRB98tu0iKAAmchxFn8LRb6k/pXBTN/5oscuTO1I1yIehrivY84F
	 X6XdtdlMDfeGBxfx0gRXmNAjNnCWKNqps7Gb1aTMh2rhpMg577/GCN4os8JQYmwn30
	 3SQuxy42nJwMQ==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Alan Maguire <alan.maguire@oracle.com>,
	dwarves@vger.kernel.org
Cc: Jiri Olsa <jolsa@kernel.org>,
	Clark Williams <williams@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Alan Maguire <almagui@kernel.org>,
	Daniel Xu <dxu@dxuuu.xyz>,
	Stephen Brennan <stephen.s.brennan@oracle.com>
Subject: [PATCH v1 0/6] Six fixes from the non-amd64 fleet runs
Date: Sun, 13 Dec 2026 17:26:04 -0300
Message-ID: <20261213202610.15140-1-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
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

Hi,

One code fix and five test fixes from the toolsbuilder pahole fleet
runs on the i386, riscv64 and aarch64 runners, plus EL8/EL9 where the
old readelf cannot read DWARF5 indexed forms. Apart from the first,
they make the tests accept what those ABIs and toolchains emit, or
skip cleanly when the environment provides no DWARF vmlinux.

- btf_encoder: keep kfunc set addresses in 64 bits, so a 32-bit build
  tags kfuncs in a 64-bit vmlinux (0 tagged before, 308 after).

- tests: try DWARF5 first for the composite-location fixture and fall
  back to DWARF4 only when readelf exits 1 on it (EL8/EL9), warning
  under VERBOSE; skip only if readelf reads neither.

- tests: accept a stack parameter location in btf_inline.sh, which
  is what the i386 ABI emits (x86_64 uses a register).

- tests: accept unavailable inline parameter locations on riscv64,
  gated on uname -m, as gcc emits no location for scale() there.

- tests: only use a vmlinux that has DWARF (Alan Maguire's
  error-out tweak included), so DWARF-less images skip cleanly.

- tests: poll for the -jN encoding workers in reproducible_build.sh
  instead of sampling once after 1s (they appear at ~2s on rv).

Fleet-verified 2026-12-13: riscv64 Ok on rv and rv2, the i386 images
Ok, test 10 passes in almalinux:8/9 containers via the DWARF4
fallback, and tests 23/74 skip on alta, whose kernel has no DWARF
vmlinux. The full pahole suite passes on x86_64 as before.

Full disclosure: I worked these out with an LLM assistant, which ran
the i386, riscv64, aarch64 and EL reproductions, rebased the series
onto current master and drafted the messages; the diffs and numbers
were checked by hand.

Regards,

- Arnaldo

Arnaldo Carvalho de Melo (6):
  btf_encoder: Keep kfunc set addresses in 64 bits
  tests: Fall back to DWARF4 when readelf cannot read the DWARF5 fixture
  tests: Accept a stack parameter location
  tests: Accept unavailable inline parameter locations on riscv64
  tests: Only use a vmlinux that has DWARF
  tests: Wait for the encoding threads to start

 btf_encoder.c               | 20 +++++++++-----
 tests/btf_datasec.sh        | 13 +++++++--
 tests/btf_inline.sh         | 31 ++++++++++++++++-----
 tests/reproducible_build.sh | 47 +++++++++++++++++++++++---------
 tests/test_lib.sh           | 54 ++++++++++++++++++++++++++++++++++---
 5 files changed, 135 insertions(+), 30 deletions(-)

-- 
2.56.0

