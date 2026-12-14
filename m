Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246277;
	b=khCQZPkt0UgVHO4JnBRVoN2hxWXUFLIzZHzXdivwi2F4y88Q1SkkuKfs3LDkZayHZ5T0
	 MxCEXzPmya4PjRcbc3ydih68OTfYe+yPGyKhCj8ufnDaRuSgXyyk4q48uXyShKN3tQAvY
	 VBpdf8RmdyCGKlcbZvvSXEraBXvHvjJIWwkVPykZrPgqLjiArd1y8r/ydvSlPn/Y4GMEd
	 lDQqTrRlhm3qO7JB3AQoGr5xCNfDP1uYX+tYmjMbBJp62KtJMNxHUBTUYMhT8DPVrRWe/
	 qE8IZpBGz0Q6fty3SS5y8yEnri+ZLRP1jtBaGSaovtC7WFIw3ERgHAS6H8C9tRJJh0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246277;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xbBI/oNgICTtmYFaOYpXsuWzASNWDZ8igFeavkvQpN8=;
	b=QNRQXsOcOCyAo+LOIMWgS/3KG/BGSPCg+8DVbY05rPuFltEJJWnTn1Gtx8dTQUP45BgA
	 EFPmiHRzY32VYkOa4fewhZ6SYQefa7f0mm1khXUH9ddsJRZVg7BJ5PUH7YOHNWdAHO70c
	 bttKt/jVlrm2a9gp1CCX8OjeLQHU2IfdKbpt9BDwHSJnYgKMZ9lelmGszuyNovqsudrox
	 Bnh4iNd2rOIkfgSEVPFUqvRQjqEonz6+ePLuRGG/qaZW4+DJpLzncZ1zGPUSdEqKZR+hy
	 RNljwKUW9mEoNg2yDoExOxAUx8Op3sopqvmwJhf+BHn/5ys6bMHwBfH7OzbxuZQPm6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=C0IO+Oy5;
	dkim=temperror header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zVDBOXSt;
	arc=none smtp.remote-ip=103.168.172.140
Received: from flow-a5-smtp.messagingengine.com (flow-a5-smtp.messagingengine.com [103.168.172.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBBE4606A329
	for <dwarves@vger.kernel.org>; Mon, 14 Dec 2026 11:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBBE4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=C0IO+Oy5;
	dkim=temperror header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zVDBOXSt
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 184EF13801E1
	for <dwarves@vger.kernel.org>; Mon, 14 Dec 2026 06:04:35 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 06:04:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797246275; x=1797253475; bh=xbBI/oNgIC
	TtmYFaOYpXsuWzASNWDZ8igFeavkvQpN8=; b=C0IO+Oy5oMCDHH8PIYppe2mL8L
	bAlisnqboZZscVKJukC6WHYc08PjXdVePSNvV4hhdqLyaJYzmcNezMfuqWXencOP
	dVlNoPeP0kFLSKnAtk7ZcAQaovzlgjqIbkdp5pIFPVjKfdww8QxCjTB2YB1miUsH
	ZEBGF88AuppXuaaIr54oTo7dkSBstWwslqzRjf2oEygwvVZPy1R+d6yDfjtncugv
	aEVdBGd0xV25GRS1tTVrrk6svOLwI2eVUCIR08Wt3t5hq7w7bprZARda4HM/KK5O
	/d9rnKHYjs8D/YO7/PpfCT252IULsQ9QyMDiKVXTnL4GP4vLxObBP2dL/8FA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797246275; x=1797253475; bh=xbBI/oNgICTtmYFaOYpXsuWzASNWDZ8igFe
	avkvQpN8=; b=zVDBOXStnQbH10uKLhcUFa0/yUdpyqNbgWxAVwWft9JuBk4jiVX
	8nEGkVxeIb4CLnFz2Bz5o51xY1Icb5tHmfYjW3wpZLF9Of68FBuXGfGU1+L/rRoT
	BnQOoVmo5XwDUMDaWZDQdhZq1EtLnIz2qCHKLC75n8xypVB4D83r4JCqkoOsEqeq
	C7XTkewJ7pXvVWB9V48/ZWmbwJSEcBUdZz6dEkSFnw9H/3KRuJ770UITpNR/owTw
	pwE5e6nCyUEAmT8ls7ePUg1NiMkifwhZt6LrPPht8nGmUaEV6hN1aqQH/+eKIr3+
	Q/6NzJCIHm5WlNJD+ilNbK8FRgzUTCGKDYw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797246275; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGR3YXJ2ZXNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:nqOGVPMutCvoMmj+E8oNIdaWk/Wvj24c0wcewRqr110QJ39
	kygsoPUmEraq3Mdvw93fIk852QBw8NkoLfGqsBmw/oyCEsAO7g9qLfIdZeOiccNC
	14UCdkHe30p6V8oaKH3t2KY0wPMW/p2co54p+0Lv6YRWouslw5+Tqd5eoPhj8R/J
	N7XlLQRBlx9NIo3YhhRFV17lWRfwYukKOmkCtjzbfTM0h6HDfgYZbKw8eE8+JG+V
	ipkB+bsxtPPh9nmR2DBphsFlAQD7rJICsKrVnfIVizzuoAS8e5LqQjdAoms4+0RH
	oyvvFIC3307jv9eol6tNlMD1TkJiY2mOT0jMNUA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:1Ffl0L8Z9qkSsu6MWCP34oPiqyOP70eIUw5FKSQccCg=:7U7kV4UNw4d7M3r4zsMP6wzqxpClyomjIOb4wh8vLBM=;
X-ME-Sender: <xms:Qs0fa9IUuh5G5LH9KugJdmJaZ4QIwfHI53cV6i6togxPlcGXjVx4ww>
    <xme:Qs0fa1TUZZznJVxKyhaIoijWppoXopqMNKzo7V8AeEuO1FZXFyoVDncyWLw6V43HD
    1AUcVcwOKCDwhapbRVOBWTiahVLKjyVSokuFnFqlV2Ifp-dWpi1>
X-ME-Received: <xmr:Qs0fa-_742YSC6l15sG30ZFs9hWfnrg9NaKsw_-3KWrLydxK6tIW3qbjstxH7V7Zxv3OHcI8pCacC_PwUE4wCBIU>
X-ME-Proxy-Cause: dmFkZTEF3WIgqxyGkiZwvi+Kml4bTT2fT3SYAVvDgGeA6MzSZU9Qs7mb388gX5Fh72zfVv
    X+rfCEJi5GdcvlTQ4PSieBwuE93SXYuBwxtLqww0jNKbf+RcmqgyfXSSDoMtHEJnzO6lYk
    yfsc8gVBDh7quJaR+tKg0X0pUAYL3klblxCoRcR4cddk1fSYzRVzGeDc6Ae8M37BBAoV4T
    0ZPpvNbD/jE/xGVG5nmAeqaVqbEJYcuhbqDAiKLyoV3hsw0npVuXYp6MO3Z1QSKr+mHBbC
    atfiJeFnzLEJj4TNJxqX+yHBrjBff4TlCioZ3efCsesAgFZLFlTe0rW0VzcpcZsD0JyYn9
    u+IRGIIt7ZkyG8sm6TBDf6JaShkmdHRDJDUk6peDeuECI5mtFX5OGTw9QoVRvJW3irO128
    Q7yvxXe4+pGHWzysD8H8A9qrEq44OuMfzvKjZsVrhw6f+TYur/lG7UXn9a1AFQgUx0rkEg
    DWyJWMNrgowp9WOVRNqUpJw6s9/y4zTlcwuTVc/6U4nPilhcHKLMmOKbTappdAS2dXSJxz
    aGwVYZ/XAYWOKjzgqrgXSeRJHxK9BldKBS9Nwaq4Uw1hi3jADswP0k5hMYwk9+kMlHNSYG
    qk6/bF3Tgtcex2N8phf3zQVF2prW7vb+fgrmT8MKvgU8ojE2h8gtZHj4fbEQ
X-ME-Proxy: <xmx:Qs0fa9djonnEH6iwhlWx6Oml-O58tJngx_u_D02nhcNdSLXE1A1_lQ>
    <xmx:Qs0fa4mji4LirE2dqHouwRXHrlgsusEYsSMANG9a2f0ZV5-WbbdbAg>
    <xmx:Qs0fayisj2_1LshYedJy5MqFIbG1oySAXS_1Pk_5kvPFl6K6QUZmpw>
    <xmx:Qs0fa6q_gpv7mN9IBZyry4blfHu0PMesdFy0B_zIhzdXTvuPSbBGRQ>
    <xmx:Q80fa6sucWkDgel1IYorC7rZPKjWopJUu29XPsVaTkiM59igtYU9E96y>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 06:04:34 -0500 (EST)
Date: Mon, 14 Dec 2026 11:59:02 +0100
From: Greg KH <greg@kroah.com>
To: Dominique Martinet <asmadeus@codewreck.org>
Cc: stable@vger.kernel.org, Alan Maguire <alan.maguire@oracle.com>,
	andrii@kernel.org, eddyz87@gmail.com, ast@kernel.org,
	ihor.solodrai@linux.dev, daniel@iogearbox.net, memxor@gmail.com,
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
	jolsa@kernel.org, emil@etsalapatis.com, dwarves@vger.kernel.org,
	bpf@vger.kernel.org, Alan Maguire <almagui@kernel.org>
Subject: Re: [PATCH 5.10-6.18 v2] libbpf: fix cross-endian build with newer
 libbpf
Message-ID: <2026121411-implicit-elephant-f3d4@gregkh>
References: <20261116233301.1531563-1-asmadeus@codewreck.org>
 <2026112357-corncob-exclude-7266@gregkh>
 <awQElOwB_C7UzMXF@codewreck.org>
X-Mailing-List: dwarves@vger.kernel.org
List-Id: <dwarves.vger.kernel.org>
List-Post: <mailto:dwarves@vger.kernel.org>
List-Help: <mailto:dwarves+help@vger.kernel.org>
List-Subscribe: <mailto:dwarves+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dwarves+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dwarves+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awQElOwB_C7UzMXF@codewreck.org>

On Mon, Nov 23, 2026 at 06:17:08PM +0900, Dominique Martinet wrote:
> Greg KH wrote on Mon, Nov 23, 2026 at 08:01:33AM +0100:
> > On Tue, Nov 17, 2026 at 08:33:01AM +0900, Dominique Martinet wrote:
> > > commit 087f3964f4b3 ("libbpf: Support layout section handling in BTF")
> > > added extra data to the BTF header.
> > > 
> > > This extra data is ignored in the native case, but when building with
> > > different endianness the bswap code in old libbpf would check for strict
> > > size equality, leading to build failures such as this when BTF data is
> > > generated with a newer version of libbpf (through pahole)
> > >     BTFIDS  vmlinux.unstripped
> > >   libbpf: Can't load BTF with non-native endianness due to unsupported header length 32
> > >   FAILED: load BTF from vmlinux.unstripped: Operation not supported
> > >   make[2]: *** [../scripts/Makefile.vmlinux:72: vmlinux.unstripped] Error 255
> > > 
> > > Newer libbpf versions also properly ignore trailing data in the bswap
> > > case, but the patch is too intrusive to backport, so take the header 
> > > length comparison fix from it instead.
> > 
> > Why not always just use the libbpf version from newer kernels?
> 
> I'm a simple user as far as this part of the tree goes, but the build
> system uses two libbpf versions:
> - indirectly, whatever was used to build pahole to generate BTF
> debuginfos
> - directly, what is in the build tree to generate BTFIDs from the above
> BTF debuginfos (tools/bpf/resolve_btfids)
> 
> This build failure happens if pahole uses a newer libbpf version, that
> the libbpf version in the kernel isn't able to parse because of a too
> strict check in the cross-endian case.
> 
> Technically resolve_btfids could probably be built with the system
> libbpf instead of the one in the kernel tree but then we'd need to
> backport potential build failures instead if the libbpf API changes, I'm
> not sure it'd be less work in the long run.
> 
> 
> > And why not backport the full series, one-off are almost always more
> > work over time.
> 
> Happy to send a revert of the above patch + full series backport if
> that's what you/libbpf maintainers prefer...
> In this case the current code already supports newer libbpf versions and
> the bug was only in a corner case with cross-endian handling (e.g. I'm
> not expecting further fixes to be needed in that area), so it seemed
> simpler to just backport that part of the patch instead of backporting a
> "feature patch", but I'm not fussy.
> 
> I'd argue that the cross-endian fix should have been a separate commit
> instead of being part of a new feature commit in the first place, but
> hindsight 20/20 and it probably wasn't obvious that it'd cause build
> failures at the time...
> 
> Anyway, I stand by my opinion that minimal patch sounds better to me,
> but just say the word and I can look at backporting the full layout
> section handling code instead. Not sure I'd be able to get prereqs right
> for very old kernels but 5.10/5.15 are gone next month anyway...

Just use a newer version of libbpf :)

Or if you really want to do this, yes, backport the original commits
to the older kernels please, but really, using the latest libbpf,
especially for systems that are mixed endian, is the best solution as
they are quite rare.

thanks,

greg k-h
