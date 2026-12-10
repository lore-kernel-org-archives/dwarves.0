Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905153;
	b=Ko8Ac+L+1s+kak9FO4eKrQnLYyy/BWaG+XgL/R5EROvl1Zg8MZ5AeDwwsTWzt9M7mevM
	 vFTCZSGUP/DIgVQJyr9vWC+6r+FN7JyAeqvqHRy55ahax+Kn14zKUef6Ei2qmIpyIHhFQ
	 H4fNOfMKJq5X4AkVEWmvqqdLHsF6oZPDlI9SgHPaXkEZGPZY6eIfQZADKt07+wrfho8HW
	 KZlreZ13j8V49/CmGisN5qxcstr18wy7S0SnTZkHlkTfDPxjjQW4HXqu7BNrw9FMG+Vs7
	 ZDf0KeCAe8eTg1p6jOUDlstiBnM2Skl9l/LzjmbCdb2w6QKjUnWGkjIEH1w2tneOFIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905153;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pzEEyD2jH2nc81rXUElQOfTXfvRGK+FWitqMtnzp6rc=;
	b=jhf2BqXaBsH+49ZDZiLlq7HJuml6lstcVLM064r278VR6ujMFnolQoF7cGiBgIhLSLcm
	 o/1ivBfYfpqGvYwntDvUv469lIVlcqCWriWlQ5w7lOlxhwEiHdNg6ib5Huye1DjFU0Wek
	 ylBITiQaBDLgD0FswXFXN2vZNIRsQljPBXpMkldsaqv7obUDRZfaI03YwJRuepTfJVATm
	 LKxyRlZiMXcT1dHkMtYThX+LWoMITYRm9IuJevE3+30jV0wF/NtQu5NyN5YSKHKZ/gA3j
	 zYh5HxzaxdzV52gySNHFdJQ33QQuYSl5Ywb78WAJz1tp2FRZwyWDyv93hKdc70VDkPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3tkAl0S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C603606A31D;
	Thu, 10 Dec 2026 12:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3tkAl0S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08AFF1F00936;
	Thu, 10 Dec 2026 12:19:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905152;
	bh=pzEEyD2jH2nc81rXUElQOfTXfvRGK+FWitqMtnzp6rc=;
	h=From:To:Cc:Subject:Date;
	b=I3tkAl0SMo5YwKMi5mn6E0tuh/EV4UcAIzr8YsW8B68YP0dJAUXuoScHjbWOSdjQV
	 TJ9+dCONRaCgy90gQn3TiD7Vl5YqUmAuv298zcfh2TV3Pibfdf6GSnVzbAPgQOvY1L
	 NrW6/Xtnc+Chcl5AFwRdYEFe5/3NiFWdMp3//MQfKPeHd746a5xR7PG0o2d89Ud+EF
	 2fjjk7QvsEEcT6pnBAmGiJTnTiynbU2NXBAsqYZ+qOyrNz5cQciUvqP0aX3XR9aRWv
	 Ra1SF9b4fWhrQ/TqJUcyMT5KD6xvSAe88WIi6P3SIXWQGNeNdBlGkU/+CUSvyWioW7
	 GyY+HC6LohblA==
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
Subject: [PATCH dwarves 0/9] pahole: Improve BTF inline encoding accuracy/usability
Date: Thu, 10 Dec 2026 12:18:58 +0000
Message-ID: <20261210121908.2046792-1-almagui@kernel.org>
X-Mailer: git-send-email 2.56.0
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

Inline site BTF describes where each parameter of an inlined function
can be found when a probe fires at the site, so that a tracer can read
the inline's arguments from pt_regs.  That only works if the site is
encoded at the right address, and a location holds the argument there
and can be evaluated from registers and memory.  On a current vmlinux
many did not: arm64 sites were encoded 0x10000 short of the inline, and
locations were read at an address before the arguments are set up,
taken from location list entries that do not cover the site, expressed
relative to a frame base no register holds (BTF_LOC_PARAM_FBREG), or
encoded from DWARF expressions that compute a value, hold only part of
it, or give the address of the global holding it.

This series makes every encoded site the address of its inline, and
every encoded location one that holds at the site and can be evaluated
from pt_regs.  Where that is not possible the parameter is reported as
unavailable rather than wrong.  Function BTF is unchanged; only inline
site addresses and parameter locations differ.

vmlinux before and after the series:

                              x86_64, GCC 16          arm64, clang
                            before      after      before      after
  inline sites             565,313    565,313     772,083    772,083
  parameters               936,767    936,767   1,190,975  1,190,975
  locations encoded        797,640    749,942     955,656    758,968
    of which fbreg          37,355          0       3,510          0
  sites fully located      446,918    412,656     577,296    488,169
    of which need fbreg     27,356          0       2,591          0

The "before" columns overstate what was usable.  No consumer can
evaluate an fbreg location from pt_regs, so 27,356 x86_64 and 2,591
arm64 sites counted as fully located were not.  Many of the other
locations were wrong at the site.  And on arm64 only 1,978 of the
772,083 sites were at the address the DWARF gives them; the rest were
encoded 0x10000 short, in whatever code lies there, so almost none of
the arm64 locations could be used.

On x86_64, the entry values were almost all in argument registers
after a call that clobbers them, and the resolved fbreg locations are
all rbp-relative; the two unresolvable ones are in a function that
realigns its stack, whose CFA BTF cannot describe.  1,393 locations
were the address of a global rather than the value it holds, e.g.
find_next_bit()'s addr was encoded as &uv_nmi_cpu_mask, not the
cpumask pointer stored there.  On arm64, patch 7 also turns 8,056 loads
from the register holding a value into that register.

Clang emits no DW_AT_entry_pc, so arm64 sites stay at the inline's
lowest address, often before its arguments are in place.  That is why
patch 3 drops so many locations there; e.g. at elevator_change_done+0x18
generic_test_bit()'s addr was encoded as x19+32, but x19 is only set
from x0 two instructions later.  Choosing a later site address for
clang, where its arguments are live, could recover many of them.

Before this series, the new accuracy test finds 142 of the 324
locations GCC gives wrong or unusable.  With it applied, every location
the test checks is accurate with gcc and clang, on x86_64 and aarch64,
both locally and in CI.  Encoding time and memory are unchanged: for an
x86_64 GCC 12 vmlinux, encoding takes 13.7-14.0s on average before and
after, within run-to-run noise, and peak RSS grows by 0.4%.

Patch 1 adds the module's bias to inline site addresses before looking
up their section, so that sites in an ET_DYN file such as an arm64
vmlinux are encoded at the inline rather than 0x10000 short of it.
Patch 2 uses DW_AT_entry_pc (where execution enters the inline) as the
site address instead of its lowest address, which scheduling often
moves ahead of the argument setup.
Patch 3 uses the location list entry live at the site address, rather
than always the first one.
Patch 4 stops treating DW_OP_entry_value(reg) as reg: that is the value
the register had on entry to the enclosing function, which an inline
site later in it usually no longer has.
Patch 5 resolves DW_OP_fbreg locations at the site into register +
offset, using the enclosing function's frame base and, for GCC's
DW_OP_call_frame_cfa, the CFI; BTF_LOC_PARAM_FBREG is no longer
emitted.
Patch 6 tests the frame base resolution.
Patch 7 only locates inline site parameters by expressions that hold
their value: not computed values, values of which a register holds
only part, values two loads away, or the address of a global holding
the value.  Where a site is only the inline's lowest address, it also
does not read a parameter from memory by a location claimed for the
whole inline, as its slot may not be written yet.
Patch 8 adds a test that builds 144 inline sites with known argument
values with gcc and clang, with and without frame pointers and as a
PIE, stops at each site under gdb and checks every location BTF gives
against the known value.
Patch 9 installs gdb in CI so that test runs there.

Alan Maguire (9):
  btf_encoder: Apply the module bias to inline site addresses
  dwarf_loader: Use DW_AT_entry_pc as the inline site address
  dwarf_loader: Use the location live at the inline site for its
    parameters
  dwarf_loader: Don't use entry values for inline site parameters
  dwarf_loader: Resolve DW_OP_fbreg locations at inline sites
  tests: Validate resolution of frame base inline locations
  dwarf_loader: Only locate inline site parameters by values they hold
  tests: Check the accuracy of inline site parameter locations
  CI: Install gdb for the inline site location accuracy test

 .github/workflows/vmtest.yml |   8 +
 btf_encoder.c                |  31 +-
 dwarf_loader.c               | 344 ++++++++++++++++++--
 dwarves.h                    |   2 +
 tests/btf_inline_accuracy.sh | 598 +++++++++++++++++++++++++++++++++++
 tests/btf_inline_fbreg.sh    | 204 ++++++++++++
 6 files changed, 1149 insertions(+), 38 deletions(-)
 create mode 100755 tests/btf_inline_accuracy.sh
 create mode 100755 tests/btf_inline_fbreg.sh

-- 
2.56.0

