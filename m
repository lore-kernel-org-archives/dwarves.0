Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796454919;
	b=SFMu3QO/RllyLYXwBMN1udaBGW9+6bjlcXTTZWN2TRCPHAjw63TOSNfK6SfH97H16Jr7
	 9v1AWkaDk3YBezgku4e+EKZPuZwWd9pH61xRwPTxLkLu0QYp8ffdJfwogy04UPN9G45mA
	 nAsvxSGADNyNzAT6Q51b0PqSNoOQuP2SA0Or3g0MTVVoCwu83ytFe1KtmARz5QBU4zX6N
	 vaX1+KPe+O2blLy9fQj4TWGnxhYI4qSUNtm7jckTcO97qv3bta5wOtVZWUyaH14eYlgYy
	 bVtizuFTpFB97oPtNCF+ZZFWo+lOmqBcs/ZgqNO+ft7t9drC5Ksce3v9VyMc7DluNYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796454919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=WMwCDMMenoVLB/mQMv6ECW6AKfcxKP/myn34t8YvfQE=;
	b=tT636Rb61mWW9MmnqkAZLcl9p+Olpnb6LzugxwaXsSQPkx9Lque/c5yCbSBxdo5pskxF
	 NM0JbvgDnr9PYWh+K9vyRXdQvcDhgeFk1eBfUaLAlv/QFm9ecRrC4FEoG+lu+J62cXHkN
	 nut4qTJgt5hsNmpJnhKbDfnGySYzXAYd71btuR/RJyaIPJwFo9jHNUFTyqNwJuAW7iVe9
	 aCnIDe9gabu4hsbt7iD6yogmBgIvq7QyY2EESVRw3k1yUowc6FmkOPwlZm6w8oJdVeem6
	 52IhZIytMO8SEFF8l5DWLlzPvVEmrYJyCOdqWN6NobtTvnfGe83o23OYMs+A3VFLtvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aascWQUP;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07940606A333
	for <dwarves@vger.kernel.org>; Sat,  5 Dec 2026 07:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07940606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aascWQUP
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cded3aee68bso957119a12.0
        for <dwarves@vger.kernel.org>; Fri, 04 Dec 2026 23:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796454918; x=1797059718; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WMwCDMMenoVLB/mQMv6ECW6AKfcxKP/myn34t8YvfQE=;
        b=aascWQUPdfzoue//DKwrI3qBVXh6CUBWzSHaF1VrwpAmwc4f99cSPCqa0yj52H0jhO
         rhBn1GVsBEdDaVH/oRvFTwI+i2lqHwBBYqJk8yWDZSbEFzt2AmQpHAALLjgq/8b5/rbQ
         NUcIPmjBwUzaZYGEpzbYNDBq1cbDZ4wEO9fWNEKA7fOsMzHk3xpEGi6T9QecIC/dk2/p
         Aju/BuIk23j8lF/6RTebN6BfvvCIcRcbgFUFjhfXSDpSR6gzjlJ/qIUEBqZvjVw+eBmU
         s+4AvxRh61spGdusD09EIIz6nffN8UDiyqea/KEabXNQdmI2ovLCFndOZ0aJ72DeumNv
         RvMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796454918; x=1797059718;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMwCDMMenoVLB/mQMv6ECW6AKfcxKP/myn34t8YvfQE=;
        b=LuJHLlGQRvEf72I74OtVM3KgIm7zIq2bBV0yezK623eEle8goDdS1CCyqwtvZVrl+N
         dHsgMY+/dPBJZ6l25gSYE0l8DIwybpvW/Xj+Gd0nvhJGY1osrLu51WE7eHJASLr/APU5
         6m74HJlB3Mj7xsfmy4SXoODP54CGecvuI8j9z6vPP2RR3Jo4u3pixwEOheP/tQK1sYQK
         4k9PbQjMLrXLxlSRdBlLLhWS51WayY2mjLS7DV2aXRS5oZa7cdCJNTyu0DibdmHSKwMo
         AAU4f9cr7fvix9/xixBR08hhP7UvUeW5wEt3UiGJxVFBv2ZK7mWjafrzQsENwTJwbUp3
         SJkA==
X-Forwarded-Encrypted: i=1; AL+hErEYNVIC83Rd2aRp0LJkaJwRxKkssbvy4m9z1ZPo8KHeKBkMCRAsFosxFmBvm/CAumJNIN24qIye@vger.kernel.org
X-Gm-Message-State: AB4q+uG1IoUSNZ5OxIyssP8mCc60DK4s7OYrjtegIcXfgbESwIm4p7q4
	iKaOc8Jk6/JQ2LY1rORK7C3FfA0GWDXp0BNPZxV8kWa3xzNgOz4Wg5eC
X-Gm-Gg: AZFdTZfxqu4AFtxjzNwsiEdFlKpJ/dBifcUGRnrTC3LvxKp6+vBHm1NGyI8ORFcLRGv
	GQhSyyIWe66kAbKKZyFNcRBGReAkjMW8uAp1kW5UKIcC1AW6SDVwLzHI0VJCPQ5LuIuZaqZSOc6
	3Gl61fbShtCKW23WHcsQz5ux9w1Dy0ORbHD5MrsSGtIMFJ/Yu4ITqiA4mcYuOg0DJ2Bdx2EMh8/
	WC4lXsD2Xsynyb9+Sm25hieFa6OuzHScLHAd6+0qZD0IAu/KGTfjODOcTcamntshJDMIp78fxJR
	RpyHYJ+sjuIEQQeyBOxxeRFkwlJVt9glS9ceznNANw69qexD3CsCuaKuUb3wmFGlg5nxKfWdRj4
	4zGtid4NX/4u9hccqJbXsGT56TFE9ss0dFIIiN/NLHcj88S8sBK0BD/Mm+YxPe5Xv7JP3ovM0yw
	7UI7qW76zMm9+tCNeTvUjMqBJeMID5h50TC56BKGv6vbuEwZubujT6par2NF8fsjjXMwQQivllH
	xjEA2iyJQH2Qy0NnvIS9ZZayAvA4P1WxVDRq8z68MHr/Bx0nyspFkGhaCeREa0n/hcun8lZqSvR
	kNfSx33LiLHnVZpU2Kx4xosAtrJNZlB3wZytArIYDNDxf8PdP7tlNRgoaxxwb5d1gxcF88e+EBZ
	XmhU1cWjaoC+m+bYa3hzkZ1mOM+1xz6Isag==
X-Received: by 2002:a17:90a:e707:b0:3b4:f983:e52b with SMTP id 98e67ed59e1d1-3b5e05490e2mr2441580a91.5.1796454918224;
        Fri, 04 Dec 2026 23:15:18 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881bfsm7548114a91.1.2026.12.04.23.15.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 23:15:17 -0800 (PST)
X-Mailing-List: dwarves@vger.kernel.org
List-Id: <dwarves.vger.kernel.org>
List-Post: <mailto:dwarves@vger.kernel.org>
List-Help: <mailto:dwarves+help@vger.kernel.org>
List-Subscribe: <mailto:dwarves+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dwarves+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dwarves+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 07:15:17 +0000
Message-Id: <DNCM4BUCOCJH.31LQ4X8EYDTH9@gmail.com>
Cc: "ast@kernel.org" <ast@kernel.org>, "daniel@iogearbox.net"
 <daniel@iogearbox.net>, "andrii@kernel.org" <andrii@kernel.org>,
 "eddyz87@gmail.com" <eddyz87@gmail.com>, "memxor@gmail.com"
 <memxor@gmail.com>, "martin.lau@linux.dev" <martin.lau@linux.dev>,
 "song@kernel.org" <song@kernel.org>, "yonghong.song@linux.dev"
 <yonghong.song@linux.dev>, "jolsa@kernel.org" <jolsa@kernel.org>,
 "emil@etsalapatis.com" <emil@etsalapatis.com>, "ihor.solodrai@linux.dev"
 <ihor.solodrai@linux.dev>, "alan.maguire@oracle.com"
 <alan.maguire@oracle.com>, "acme@kernel.org" <acme@kernel.org>,
 "jose.marchesi@oracle.com" <jose.marchesi@oracle.com>,
 "david.faust@oracle.com" <david.faust@oracle.com>, "nick.alcock@oracle.com"
 <nick.alcock@oracle.com>, "bruce.mcculloch@oracle.com"
 <bruce.mcculloch@oracle.com>, "nathan@kernel.org" <nathan@kernel.org>,
 "nsc@kernel.org" <nsc@kernel.org>, "linux-kbuild@vger.kernel.org"
 <linux-kbuild@vger.kernel.org>, "dwarves@vger.kernel.org"
 <dwarves@vger.kernel.org>, "llvm@lists.linux.dev" <llvm@lists.linux.dev>
Subject: Re: RFC: vmlinux BTF from clang -gbtf, stock lld and a libbpf tool
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Can H. Tartanoglu" <canhtart@protonmail.com>, "bpf@vger.kernel.org"
 <bpf@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <5_2j2Qu0yqAfDduigqWyA3PiXe1QR1QYpa84SI9cQ8KqCRbVCTtNHJT6FodDVEvSDlwDhZM8Uy0FqqYwI6TXV4ZQ9-L54QgJD0sRG3KaZWY=@protonmail.com>
In-Reply-To: <5_2j2Qu0yqAfDduigqWyA3PiXe1QR1QYpa84SI9cQ8KqCRbVCTtNHJT6FodDVEvSDlwDhZM8Uy0FqqYwI6TXV4ZQ9-L54QgJD0sRG3KaZWY=@protonmail.com>

On Thu Dec 3, 2026 at 6:16 PM UTC, Can H. Tartanoglu wrote:
> Hi,
>
> Alexei asked in llvm/llvm-project#183915 [1][2] for native-vs-pahole

you got feedback before. ignored it and just resent the same wall of text..=
.
what do you expect?
