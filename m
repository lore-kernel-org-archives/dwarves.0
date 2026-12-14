Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.210.214.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252625;
	b=P0cJ0bPHyT0cjIkHENxvLXjUG5i+l/vxw6qG4+erQQxOprKcYEGFbHW3d/CoJWnsVIUH
	 OAP9gJmhNa83ma6IJa7PnE9PStmDxiRhR6HZrxp6eHWDy59Vzg7NGKedzx0kvnfng5Gr9
	 dOPL9YrHWodMu4oWomoxm4TnGy8jVJW2fZrg8L17dq6XCWoubxeSKOh6DTmC9ht4B92tM
	 S4Xaka3HF5OreuP9i8BEFNFPN40fWcWBICZdiCPtS+sBB+k94Hpv4D13bKu3nXhV3XWcR
	 Y0GUVdP5NAJlwWni1WWpYJPXf5BH5IcrRYrItwt6uez8rjT2gsT2zCzqwQ+lz9h702A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252625;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Zovq4aK1SEPBql5yjXhHeaXEch9omH6+uFpiEHJ1/kY=;
	b=K8sGTEWQ+Or35j7dTyYTGXcfic7sLeht+4F2lOM7iKfBGggGZmf+gYPsCU3I2fU3Sjpn
	 a1JZc+4CFsOCwdaJJ32+9UMc1yXS511nzMY6ej+H+hsM7S/VIDEFDz7FTyTydFGBn/RQv
	 Rskar2/95X5IR2hz4fnFAtnLVzHzoL7kXzTi7BfPyDO4t8qNDQulF/9JpMCeZEkusY+0p
	 ZMP/Nc0QsUkCeNMOzqRxkk81NZXSeo/LJlv9MvG5eqdK5KUYUzT05Hchbf87COyC1dNQh
	 3u6e1HkScXYRqxiyKxr0zPwne0xc5gSodgvkqcVRhirZ02t7Uxo22Ho6ZYYV1JmOr4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codewreck.org;
	spf=pass smtp.mailfrom=codewreck.org;
	dkim=pass header.d=codewreck.org header.i=@codewreck.org header.a=rsa-sha256 header.s=2 header.b=jGv0ef5b;
	arc=none smtp.remote-ip=62.210.214.84
Received: from submarine.notk.org (submarine.notk.org [62.210.214.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34CF9606A31D;
	Mon, 14 Dec 2026 12:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34CF9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codewreck.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codewreck.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codewreck.org header.i=@codewreck.org header.a=rsa-sha256 header.s=2 header.b=jGv0ef5b
Received: from gaia.codewreck.org (localhost [127.0.0.1])
	by submarine.notk.org (Postfix) with ESMTPS id C253A14C2D6;
	Mon, 14 Dec 2026 13:50:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=codewreck.org;
	s=2; t=1797252609;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Zovq4aK1SEPBql5yjXhHeaXEch9omH6+uFpiEHJ1/kY=;
	b=jGv0ef5bh3Ddv05mykQTkJjKHJ8wKAKHTMsooMn9ZvTVtO8vyrC1FUnYYEekkKDzBUvhSm
	Con2TAit0a6WbigFwLmcdnKs/MpuNY5f4SnBfJ9n3SljFI7Uuig5X10USSer1X11aWTkCL
	yA41OU+lEkHeKdPLtgYkupOQFVXR9Pef9iBQxSDuTo3GxE/9mhD6xLI3XVo8uomvMa0N2D
	bJWwfhEDr0lqJ0EvZVhsdtfWlHHHfDCLBPvdgN6uo1T/dJ1RAP5Px93h7Y4jjZpJFz7NM6
	H25ZQcPe0+/hVy3wTDShlUh0cVuCVywU5Qb+4wYLBHVuU/UVO4a3RUuiZ3ysHA==
Received: from localhost (gaia.codewreck.org [local])
	by gaia.codewreck.org (OpenSMTPD) with ESMTPA id c0717913;
	Mon, 14 Dec 2026 12:50:03 +0000 (UTC)
Date: Mon, 14 Dec 2026 21:49:48 +0900
From: Dominique Martinet <asmadeus@codewreck.org>
To: Greg KH <greg@kroah.com>
Cc: stable@vger.kernel.org, Alan Maguire <alan.maguire@oracle.com>,
	andrii@kernel.org, eddyz87@gmail.com, ast@kernel.org,
	ihor.solodrai@linux.dev, daniel@iogearbox.net, memxor@gmail.com,
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
	jolsa@kernel.org, emil@etsalapatis.com, dwarves@vger.kernel.org,
	bpf@vger.kernel.org, Alan Maguire <almagui@kernel.org>
Subject: Re: [PATCH 5.10-6.18 v2] libbpf: fix cross-endian build with newer
 libbpf
Message-ID: <ax_l7KvOdB8nlhda@codewreck.org>
References: <20261116233301.1531563-1-asmadeus@codewreck.org>
 <2026112357-corncob-exclude-7266@gregkh>
 <awQElOwB_C7UzMXF@codewreck.org>
 <2026121411-implicit-elephant-f3d4@gregkh>
X-Mailing-List: dwarves@vger.kernel.org
List-Id: <dwarves.vger.kernel.org>
List-Post: <mailto:dwarves@vger.kernel.org>
List-Help: <mailto:dwarves+help@vger.kernel.org>
List-Subscribe: <mailto:dwarves+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dwarves+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dwarves+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <2026121411-implicit-elephant-f3d4@gregkh>

Greg KH wrote on Mon, Dec 14, 2026 at 11:59:02AM +0100:
> > I'm a simple user as far as this part of the tree goes, but the build
> > system uses two libbpf versions:
> > - indirectly, whatever was used to build pahole to generate BTF
> > debuginfos
> > - directly, what is in the build tree to generate BTFIDs from the above
> > BTF debuginfos (tools/bpf/resolve_btfids)
> > 
> > This build failure happens if pahole uses a newer libbpf version, that
> > the libbpf version in the kernel isn't able to parse because of a too
> > strict check in the cross-endian case.
> > 
> > Technically resolve_btfids could probably be built with the system
> > libbpf instead of the one in the kernel tree but then we'd need to
> > backport potential build failures instead if the libbpf API changes, I'm
> > not sure it'd be less work in the long run.
>
> Just use a newer version of libbpf :)

As said above, that's missing the point: the problem comes from using a
newer libbpf in pahole while the kernel has (and uses) an old version
for resolve_btfids.
It's fine if both are old (or new)
(And there's no way to build resolve_btfids with the system libbpf as
far as I can see)

> Or if you really want to do this, yes, backport the original commits
> to the older kernels please, but really, using the latest libbpf,
> especially for systems that are mixed endian, is the best solution as
> they are quite rare.

Sasha already picked up that patch and it's already merged so I'll ask
again just to make sure: do you want me to send a revert for that patch
with the upstream *feature* patches that just so happen to also fix the
cross-endian support for 6.1-6.18, or can I just leave it as it is until
someone else needs to modify that part of the code?

Thanks,
-- 
Dominique Martinet | Asmadeus
