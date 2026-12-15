Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337270;
	b=F5MWXUPpXIzvPNzZ9ZgjFqQwPUSaQEbALaZbXnmsIiLdsCu3UlGWaBfgU6fSv1//xTLl
	 /SSKPYKXjzCOfwIjtVqlOhg4BVJ4/GQQI4qkI4TmYaZ0HcoTbiFeUjB7cwYIPJaThqRA7
	 XZZRK9RDFoPMraGS1UBu4wzUj9FdK17J/P8DC0s74WOIhg2F2indAemQYYsnFb2CE3L41
	 lb07i3MHT8000j+w0QhWgID/plL0p/iWiyf9wJAysalkehoO3a20Y07StTt+SNqk3Ebwu
	 48SpYoEPc4AuqTXDTYW34bQ+77Xw6GWzAWPNDcfKiZoYUEivdrwqeOAYkdZQXohLD/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337270;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=txRYRoT8KItnYhpTbGzJPJLc0wT09KD/+XNNvdODOFU=;
	b=rxeqjDM8ERbHfcAa7YFzVkh08Jm8n8KoshXAs8HrdlprEVBtJPSxhuzBdL+/1IMlqk/r
	 lPBZBmrTPYeH6TalgLuQTNVS9TMBjZJNEvSWm6jtl/4/MKZ0JosyVNxjux2VIYY5ABAIs
	 uGDNl41HUBBr57PNv0W/7Hp8HUznfhKp6Nu6CjqHo43KjzNT57K+FWjDW7wgZkgiOj6vu
	 ztdsfqZ+2rmureR96w1j2A5jcP0mkqrOYPwddGaFqPU7akbeDUMV3B2cF5m2VgBaUuwmi
	 UCE3treSBCDrWhJQZTuBVpHWaNKQ+P02zKeT+obx8I/fjIzF5tCeciBjcH3XWjRbYOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6QOsPYr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58840606A33F
	for <dwarves@vger.kernel.org>; Tue, 15 Dec 2026 12:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6QOsPYr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6970C1F01566;
	Tue, 15 Dec 2026 12:21:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337270;
	bh=txRYRoT8KItnYhpTbGzJPJLc0wT09KD/+XNNvdODOFU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=F6QOsPYr61ciImeCdrWu//obfxoxaaGsVZUZmhlj14n9MJubWbjxAQUhdaL/3j+v9
	 KUb3j1/QnlUrwg68DERvN0xxKdEf8qIeeuq9H9DbWjJQCCd9E8IgFRF12C+rzIjavi
	 jvdu5/wfXlC3kYzMFj+c6TPvymS9V0T40MEI4uvOWpoLdGvW0KYRGBrONsGv9tzNKX
	 43qc7HMgwu8kdb7yC+wV9Ll7nkDqpPyh+FoKHg/CgCpKfH6ieheq1Ar1zM1fW99tpr
	 98r3j53KbRP3rHEM356qC1hrTK6UFExwvnmsuHEKP7WzWLtVkqeM8gfQg/KYY24sIt
	 R2IODozpNYyRA==
Message-ID: <7e74007e-042f-4476-acbe-13f811b1d55f@kernel.org>
Date: Tue, 15 Dec 2026 12:21:06 +0000
X-Mailing-List: dwarves@vger.kernel.org
List-Id: <dwarves.vger.kernel.org>
List-Post: <mailto:dwarves@vger.kernel.org>
List-Help: <mailto:dwarves+help@vger.kernel.org>
List-Subscribe: <mailto:dwarves+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dwarves+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dwarves+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 0/6] Six fixes from the non-amd64 fleet runs
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
 Alan Maguire <alan.maguire@oracle.com>, dwarves@vger.kernel.org
Cc: Jiri Olsa <jolsa@kernel.org>, Clark Williams <williams@redhat.com>,
 Daniel Xu <dxu@dxuuu.xyz>, Stephen Brennan <stephen.s.brennan@oracle.com>
References: <20261213202610.15140-1-acme@kernel.org>
Content-Language: en-GB
From: Alan Maguire <almagui@kernel.org>
In-Reply-To: <20261213202610.15140-1-acme@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/13/26 8:26 PM, Arnaldo Carvalho de Melo wrote:
> Hi,
> 
> One code fix and five test fixes from the toolsbuilder pahole fleet
> runs on the i386, riscv64 and aarch64 runners, plus EL8/EL9 where the
> old readelf cannot read DWARF5 indexed forms. Apart from the first,
> they make the tests accept what those ABIs and toolchains emit, or
> skip cleanly when the environment provides no DWARF vmlinux.
> 
> - btf_encoder: keep kfunc set addresses in 64 bits, so a 32-bit build
>   tags kfuncs in a 64-bit vmlinux (0 tagged before, 308 after).
> 
> - tests: try DWARF5 first for the composite-location fixture and fall
>   back to DWARF4 only when readelf exits 1 on it (EL8/EL9), warning
>   under VERBOSE; skip only if readelf reads neither.
> 
> - tests: accept a stack parameter location in btf_inline.sh, which
>   is what the i386 ABI emits (x86_64 uses a register).
> 
> - tests: accept unavailable inline parameter locations on riscv64,
>   gated on uname -m, as gcc emits no location for scale() there.
> 
> - tests: only use a vmlinux that has DWARF (Alan Maguire's
>   error-out tweak included), so DWARF-less images skip cleanly.
> 
> - tests: poll for the -jN encoding workers in reproducible_build.sh
>   instead of sampling once after 1s (they appear at ~2s on rv).
> 
> Fleet-verified 2026-12-13: riscv64 Ok on rv and rv2, the i386 images
> Ok, test 10 passes in almalinux:8/9 containers via the DWARF4
> fallback, and tests 23/74 skip on alta, whose kernel has no DWARF
> vmlinux. The full pahole suite passes on x86_64 as before.
> 
> Full disclosure: I worked these out with an LLM assistant, which ran
> the i386, riscv64, aarch64 and EL reproductions, rebased the series
> onto current master and drafted the messages; the diffs and numbers
> were checked by hand.
> 
> Regards,
> 
> - Arnaldo
>

series applied, thanks!
