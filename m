Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253635;
	b=3I8PEkBacFOcUROZZ57F2qTJDqb7p22N4EKqcLrPetxmn2FSPyDcIB91wMrhby7oZJmP
	 2FdNqvRy37utoiZASh52+Pe2yMFfyBwvYF5CfPBdu/pPhZyrf6CcvYMyWOx0mjbcWVGLw
	 WiXOabH467VmKVGIfWbXrlvtIj4siWWY9ajz8HEMc6oSGJfr4aStRyz2tFjg6NRCCh1jH
	 jpXmAFclUOpcEzNZdz+g3fAxVwSquA1th0Xm9gy5X/ptcT+a8gD/ZKmBjd0sgsi4tdLJI
	 rUgSMFZzSjXNxDlDzHJPNlEhk+wH1QI4H//QdHh1etdMAfXATawk/YhP7fhnC7A6ANg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253635;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dmThb2odO6AFC0nRDXOZ3teQ9R4x7P3h0ZTfpXuJPY0=;
	b=qCDrmkMpjm3V+iytsedGdcDB3HGcdWW05CyHKnxQr8ItN5D0ONfvbRXv9wzfqD5GF3xX
	 UaoOcGpPxUAPICiEJfz38d26jYP7Xob0gyM9mAIw5YROr7DuTYPKIL2OjwYnC08/wvtrz
	 JKpqM/Cd2l5sfNjs/x/CtPeelr2fR3muqW3Z518PfDOGjXyFYvIXaGeRGNIDYTWcAWAA2
	 VuhPuq0oVYtKw4g20JVasbqlGjo8IAWkJMZjWBHgSHEeivDyogiNhgZHp3l7eeAWmGAS3
	 NBMN0lKSGTfr+Ipo+NPk25QJ4TP6XbrjDGls9bbSMGBOhh7HfK9p8n/39rX4ITHEqjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=kwz8+zye;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=36FHMbAh;
	arc=none smtp.remote-ip=202.12.124.142
Received: from flow-b7-smtp.messagingengine.com (flow-b7-smtp.messagingengine.com [202.12.124.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98021606A330
	for <dwarves@vger.kernel.org>; Mon, 14 Dec 2026 13:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98021606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=kwz8+zye;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=36FHMbAh
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailflow.stl.internal (Postfix) with ESMTP id F2139130A690
	for <dwarves@vger.kernel.org>; Mon, 14 Dec 2026 08:07:13 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Mon, 14 Dec 2026 08:07:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797253631; x=1797260831; bh=dmThb2odO6
	AFC0nRDXOZ3teQ9R4x7P3h0ZTfpXuJPY0=; b=kwz8+zyeatwLJGsKrsh+W2O0Je
	ZEbk10tdkU+zVEOEXc77/ssxQgS7o76LQqPg4468T0D5GSNKIGkjYisCrqBhLMhn
	AFGlbLJFQWhj+r4J3FegIZk2ZWbXq43aaUa81alO3EVQfH8d7x/ZiGkmvoeQ0wh0
	KwOVpEjBK/Hbzcx+BC1MLnE6xO/qJy+M18hwSpjk/cQP3UAMADF5eXJnveqsv/K6
	E8vnyjBgpE+hdPkDGXjG4Y0wc2p4hZLCGbJJvbqkngWWRDpd3NCMfrKKYM/CJ6wp
	4jxRZAgrBPJvkm2B79Nvpo87C5T0QK1ofDervNCOxTvGDwLI7vE4yOM4MaoQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797253631; x=1797260831; bh=dmThb2odO6AFC0nRDXOZ3teQ9R4x7P3h0ZT
	fpXuJPY0=; b=36FHMbAhm/+Jx35S1kuV5mz/az1mCAikn2VOW7AJvy/jniNN3i4
	tVopRUFYZmIpd7MDvDsaaDujXAOmYtJtZ0j0/o9x13/QNsVLZMV17SOxp8zQR2Lx
	5oWrNvLVbKLP4Lv7IuuuZY++WklcuAZcBog8S8koJxpoSJAmwKiGR4dfemFg6XcY
	iqQddwBbDtwNivhJfw8qMJsp/gnQEdRBIkrqlGqfQFc84c3lK+LmgiGcrAQpW2Jl
	2oWYm7E7a4udV2Hr2Y6Qvj73VNcFxiBVRySTYr2fedkEjiYoy8dhIbVcKLB41SMx
	Nbo88bJbulPsSJ07UK0YO+ljlQV8FAJsBvA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797253631; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGR3YXJ2ZXNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:Mtl82xYT2zCnLW3BehrBir9cvD2Q3Rxic+5R7zgFfEHO2XO
	4Qe4J4VlUs3JE1HkAMQ6ZNOQomkrLSavxuUPiK54mhPf+cyFns+ZRUo1qJvl4ws+
	t3q93nscMHsJgv8Vf1St10GWfALV+hby4EhK2uzW2evl9mDEy8qRinfyEMCs8M5t
	s/InMJ6vZl8j81adOyq3NftC77kna3hVpGr7Kt7jWakagtQtbeA9fMeWl433xn88
	F0odCiqA0pfI84Bb2vi9rMMcbcKr9bG5t+MYaw2gLrC0jqyEqLX8fYkAGv1FwCuF
	aT9yyb5029hZqDS/enWLhX5K8foJ7flh7rWOQPg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:BVOWoURe8Vy/1tOo2JdTTpkxtq40lY8k8GjylWnx7eY=:isu6/DDJwG+3nW/rfhBt/ZkWkHOMDbtTAVCjDOJKHdY=;
X-ME-Sender: <xms:_ukfawR_bbcpKp1YabCbrvXGU9BmlN3DtgYZYAZlrLxG5tlDKqTzvw>
    <xme:_ukfa573ShSwm-JzOR_6BN2uSF9ZfqtWYUfd7RuTILmquH6JbuMc1P9f62F8FuivE
    ImPWI-x-ufkACHCD9R_4xWFDne7DL6EWZ7BTEBBhc9wy1q1bWs>
X-ME-Received: <xmr:_ukfa3F-YAUM7T9bqTYTDRGei9bBl6yRlLivku9Kkj316Ra0LKgR3UTsB1BBluGAOhX5Stv1AzZ9bVxYeIvn-_Ae>
X-ME-Proxy-Cause: dmFkZTEMKX3MHchivLKQTORxzyg/2RsZDomhFuJFIEmwq+1zv9bMYL2a1yUYN4COJ2iJGw
    kedue5eaP7XvGHUBDHYaLp27JnM+8+gOvmeIQgyJEE2c5g1foBqDrThLPaOQpYWTAQwfVF
    E+N0oLrpYUFQftl4NfV1Srku0gblTCZlCBMDU4/zqmUgz8VijKIEEfMAWw2+501H/881Bc
    /eEAuwC8rIWd4t7ROlm2CUUG4RQm4gnCUYTsz8+G4RS1o2lPEaFF6YxBPLSZ3RxQgZQU1/
    eU86vAKcWqXKD0eAdE1KuF5OWVIA03eUDNra0ZTra8rlGX8SmFWsqbGBN9ouYAuAjmHwKu
    l2D6wTKafbpnACGlTQ++vJJJM6ezc8mK7Yv4U0q+qfxoKnfeJZZ6rLF1Ggkql66REkVw+h
    2dB+czGRgrCPit1EmcSZ00+rHFPAASl5mbHKqjnUqU3DCMlEVtUEz970geDO4T7jaX+o4a
    aFsiWDQqWIJSwQxZ1d9ctn0YE9cGHW0/ELMUTCphsabo0RNNJSiavvf/dVxH2H4dAdfSNm
    tWDVKJwZmQTM8HHO5F3AFvxShH6q5x+FeMkAlgcw59h/t7hGqShSEbfvKiOahrbja3xqDU
    YGKAnZ7ThveC4f7g2oDdmOHy5QQPdRp8RHMdjyw3A6YKOQuXu51Pxbd7PYMA
X-ME-Proxy: <xmx:_-kfazHBvt2mYmIctN7sOgjWfubmrRQ8mnWsKZN8Mi_TSwBvNb-Zyg>
    <xmx:_-kfa9s-drns0pWC_fSWP2ZYfPLtxzrhPDIpYWposprvJyTIDjbRug>
    <xmx:_-kfaxJ6l-R_0ZniIcTpQr5HtKG1F1WjhM529-5zzkdgB2SSIguaIg>
    <xmx:_-kfa0yojTL4VDlOoy6CFHOo1vMKqXjodLuDcod9EtUYuJ0AjGPzJQ>
    <xmx:_-kfa3VGe3sNSUP1A0hk6PYGkLDdxHUwXl2jmiMvRC5mZMPOwIpGp97l>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 08:07:10 -0500 (EST)
Date: Mon, 14 Dec 2026 14:03:51 +0100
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
Message-ID: <2026121443-amuser-dust-c5d5@gregkh>
References: <20261116233301.1531563-1-asmadeus@codewreck.org>
 <2026112357-corncob-exclude-7266@gregkh>
 <awQElOwB_C7UzMXF@codewreck.org>
 <2026121411-implicit-elephant-f3d4@gregkh>
 <ax_l7KvOdB8nlhda@codewreck.org>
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
In-Reply-To: <ax_l7KvOdB8nlhda@codewreck.org>

On Mon, Dec 14, 2026 at 09:49:48PM +0900, Dominique Martinet wrote:
> Greg KH wrote on Mon, Dec 14, 2026 at 11:59:02AM +0100:
> > > I'm a simple user as far as this part of the tree goes, but the build
> > > system uses two libbpf versions:
> > > - indirectly, whatever was used to build pahole to generate BTF
> > > debuginfos
> > > - directly, what is in the build tree to generate BTFIDs from the above
> > > BTF debuginfos (tools/bpf/resolve_btfids)
> > > 
> > > This build failure happens if pahole uses a newer libbpf version, that
> > > the libbpf version in the kernel isn't able to parse because of a too
> > > strict check in the cross-endian case.
> > > 
> > > Technically resolve_btfids could probably be built with the system
> > > libbpf instead of the one in the kernel tree but then we'd need to
> > > backport potential build failures instead if the libbpf API changes, I'm
> > > not sure it'd be less work in the long run.
> >
> > Just use a newer version of libbpf :)
> 
> As said above, that's missing the point: the problem comes from using a
> newer libbpf in pahole while the kernel has (and uses) an old version
> for resolve_btfids.
> It's fine if both are old (or new)
> (And there's no way to build resolve_btfids with the system libbpf as
> far as I can see)
> 
> > Or if you really want to do this, yes, backport the original commits
> > to the older kernels please, but really, using the latest libbpf,
> > especially for systems that are mixed endian, is the best solution as
> > they are quite rare.
> 
> Sasha already picked up that patch and it's already merged so I'll ask
> again just to make sure: do you want me to send a revert for that patch
> with the upstream *feature* patches that just so happen to also fix the
> cross-endian support for 6.1-6.18, or can I just leave it as it is until
> someone else needs to modify that part of the code?

Let's just leave this as-is.

thanks,

greg k-h
