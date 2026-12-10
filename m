Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905166;
	b=rHh0qsx/OJPPqZP2o4SP2WMCoudyImUfhc2NZnUJ44JwDBZ0VYHZ9eOQwNUub/5kFfMa
	 L9hfPuJR51XNAxuwODE4yZT9XvttBjZ3mH1TkT+WDUSdWZZbUDuer4hR7Rs0y22wpinsd
	 CnAIP5LokSM5tow40lXLDVQZG1mJFgjzEDQzgGgK2T3O/8GsrmAj07RId/1bKpxadkZbV
	 51vWbsmmHusj7Ms1VptvX1fSWCoZIhTpQA7EtVMQRPhop0MVmUiUxLB0+hxUj2PlZS7pI
	 8iZrQ1Be5gvVFD1EegAew1p1G8tV9l7/z4EnqmL69bUKtp4dCMnWXBQiD/81xp7pL6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905166;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5PVLPAKcOqmx5KlAzeCBDGeyPVdv4hl/FV3wgG8m/7k=;
	b=hc+Uow7FJhn47F5Ahxb961wsZ/D/quj6Yq8m0qf3KoEkiZEVay0ImVVXz4JMaj/BrLU1
	 0Kz5jWkjB8TUr5nxJsGGjbapQoVkd39HkRLYYeyYuQ0bfzZjybIqDOyCQB/m4KQZsjBbJ
	 AYLXt3N52951/From6fMYyQItae5krtBJ7X5qtnhlpQXDC0RyLN/PMdCIkAK7L69XuhEV
	 jt62vFDVYqVI4ZD8hFpPiD/30TA5ptPL1mGJSzd9WCkga3LiBaXNsvF1Y3/bSITDbr6aR
	 dRgcz9w3wlTMtJVpDRmmzJGSP+vAt2Clp3tc1DLYFV3JeVjeltpldIYf60DYny/rFAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5395OvD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98049606A325;
	Thu, 10 Dec 2026 12:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5395OvD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 865CD1F00936;
	Thu, 10 Dec 2026 12:19:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905166;
	bh=5PVLPAKcOqmx5KlAzeCBDGeyPVdv4hl/FV3wgG8m/7k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R5395OvD+Ow9Yy0jilGmHZjg1o4BsFzTYIIQZOtNcWpB/R3HJLOBnic1SiO/y+21C
	 7fJX5eMpLA588MucuoUl+ohS9zpUFWJxAjff1aJnV7VYKVqS6JbBf+FPsHSZLwAw6l
	 LQZpg2KoHRzu8OC+XS+reffLTCG0MbpgHeaMVVVmDZbrhr/ZfTN82YSX8SaCMpMWEs
	 LJMe/3wi9nMi+lZrLH4Wtxlz2DOz8V+osnWsHxARnMUf4J/5zi0KagXWAricyOlWnv
	 QeiePJpdFkf5nWAZLRGkKrGsFGKeoGm3sMrND3x1TrDZ24vJIYjXFahfwDtW5CKq9E
	 uvdah90OF1dYA==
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
Subject: [PATCH dwarves 4/9] dwarf_loader: Don't use entry values for inline site parameters
Date: Thu, 10 Dec 2026 12:19:02 +0000
Message-ID: <20261210121908.2046792-5-almagui@kernel.org>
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

A location of DW_OP_entry_value(DW_OP_regN) is decoded as register N.
That is the value the register had on entry to the enclosing function,
so it is only right for an inline site at that entry; anywhere else the
register need not hold it any more.  E.g. tsc_cs_mark_unstable.cold is
reached both directly and after a call to clear_sched_clock_stable(),
so at its start %rdi does not reliably hold the inline's parameter.

Report no location for such parameters at inline sites.  At the entry
of the enclosing function, where the register still holds the value,
compilers describe it by the register itself: neither an x86_64 GCC nor
an arm64 clang vmlinux has an entry value for an inline site there.
Function parameters are unaffected.

For an x86_64 GCC vmlinux this drops 2230 parameter locations, all in
argument registers (%rdi 1025, %rsi 699, %rdx 251, %rcx 166, %r8 73,
%r9 16).  For 2111 of them a call, which clobbers these registers,
precedes the site in the function, and for 41 the register is written
before it; 24 are at the start of a .cold part, reached by jumps.  For
the remaining 54 the register may still hold the value at the site:
e.g. set_next_task_rt() keeps %rsi intact on every path to an inlined
dequeue_pushable_task().  The location information cannot tell these
apart, so none of them is reliable.

Assisted-by: LLM
Signed-off-by: Alan Maguire <almagui@kernel.org>
---
 dwarf_loader.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/dwarf_loader.c b/dwarf_loader.c
index 63f98a8..d8cabd3 100644
--- a/dwarf_loader.c
+++ b/dwarf_loader.c
@@ -2144,6 +2144,13 @@ static void parameter__decode_location(Dwarf_Attribute *attr, struct conf_load *
 			break;
 		case DW_OP_entry_value:
 		case DW_OP_GNU_entry_value:
+			/*
+			 * This is the value the register had on entry to the
+			 * enclosing function; at an inline site the register
+			 * need not hold it any more.
+			 */
+			if (site_addr)
+				break;
 			if (dwarf_getlocation_attr(attr, expr, &entry_attr) == 0 &&
 			    dwarf_getlocation(&entry_attr, &entry_ops, &entry_len) == 0 &&
 			    entry_len == 1 && dwarf_op__is_reg(entry_ops->atom))
-- 
2.56.0

