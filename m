Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250778;
	b=DEIudj0kbHkQLdGpwfN1dzznb+B8J/3JYuKuC/yj01hkq3W/gZ9e6nVi1jmnTAMrZcu+
	 UazGL0C+ql0n4Uozr6SiVutcvKDpDHhqig4dS22kZxDolXVEKfQnGmlzR4i51zXTzmtxt
	 9cQ6kQfcculfoeaHc7XXZ8lXBQoQnbUE+IKnsOlbrULBWODge4QFitPKs8Jpe/N/25kva
	 f3uNhs+5bX1rtRAwcH2y1aTFUGRvZsg050gmBLBZurPxItnFa6uAVkbPsH1XYdhLkndzH
	 J26dmUBGYewhjNSfFZpoofebak5CKM6xu+KxuOk94b6aCxBFrG0gN8vy9VnpXnS5JkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SOdNPGqJAlRGCglOw+E38xGuCc3e0AuXkIp/+U6Fy0Q=;
	b=G0qjhCTqyD5taASzmDvkAGR2Hl4+ZPbmbTZcWtJEgH4vw5n+sFPK8OV04+8jaVLIP29k
	 /l5lSQpYg6KPH2XC92iPf/wZ8krf7Nk0tIQo9IcJNfD4M7P+tW79lUZ/ivViDDvRSmIp2
	 RujJ7btt/2gY0MG9Cy1L7U20qi7YBqHIcCoYc/lYp5PBYWcpwLZVUGz6aNwxkjSp/Jct/
	 jsdv3wIwe53upCF27ZxyTatZmd/LCv/1R46CtKWEOYJoclsuih+UuPKZmfJpM7i80pKlS
	 HXVajRfB8Dap51RTeCbBVg0oI2vzbD1AA8rHOMq7kwuare/FW6BPdo6M8wJpr3meOuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7efC5DI;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68257606A31D
	for <dwarves@vger.kernel.org>; Mon, 14 Dec 2026 12:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68257606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7efC5DI
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so11978755e9.3
        for <dwarves@vger.kernel.org>; Mon, 14 Dec 2026 04:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797250777; x=1797855577; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SOdNPGqJAlRGCglOw+E38xGuCc3e0AuXkIp/+U6Fy0Q=;
        b=B7efC5DIoME80NlgMriPPLv2Ie4XpWc55hqwSkNbXV5jV7bmaU5COhPPcqJykXSeK6
         zj8jGi4FJ8bk7bBlwEty8XL+GXiaU5VXgK2MKz+qnYI4OCDXxmRY6TmmvSBo8r/DaUJa
         HgjRIvkw72G/wErD101hALyax5ZyPcPmtVr3v15NfUYApKAeVj467RAfuFC0id58hSMu
         h2ssaCM43hIcnw+7rrUPFmLB02OjUXtBMWZuLJv4B3o70oO52qYb+zw53bYlflvslglO
         L78o0kF0EhqYEpSzfcFtQZpqoDVmktd+JGkgpzHR4NgdyJvIzjLrBCoAf7w0soWDJe2w
         KQgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797250777; x=1797855577;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SOdNPGqJAlRGCglOw+E38xGuCc3e0AuXkIp/+U6Fy0Q=;
        b=ainmFSlVKKYfXN1XAKr4LFLac92H1h9sliwdAHUJ96ycgocwaA/UNK5EaeirbJ8qlj
         XY1N7bSAI5mPGStpe0RIoqL4rVHGnpQBB7ah4GZTRd1/BhRzTr06SQigutPDul3WRmFw
         1EYeewrS8SFzdh39lXXlS1qfu4QmltU1CfFv1u6Uu1O/a+G5hnB9re2ZqbW0Vat1rpRH
         z7x+K+okvHtnaqQJha7W4VHytCiYR7hPuK5GF7Tq1B2ksTjIIKTb2bBOPOsbgS6ai2Cj
         s8XaSsxkN/PG3euR9G5Nxjb4U1dLqvEW0KzahzwHIA7LXLman7Bpz0uSjj0EwUWwuiFC
         7pXQ==
X-Forwarded-Encrypted: i=1; AL+hErHxSF7qWbwRNNblwuKf+Jp50npaCSNeFiRezoeAL5WHXsri2P6WxWM6KEiikWTE22vAo/mIA6Q6@vger.kernel.org
X-Gm-Message-State: APuU4Z/R4md35BLauZ2y14/M/ocZDvgNonuF6LGFfxm3aUv5gJbr4e1A
	eioD7FWaf1bmWn/Wfu26lzzdd9Mx3ROeet8fIgRMjAgSBt06PgrBkdP7
X-Gm-Gg: AZFdTZdUt0Jbqba+9TJ7BSMip8LdN2m8JFzqrt7+rhVxFW0M4ZAlOtxCm/8q4RORWOM
	i8ak9UPCiGPgRL1gOFMoY3N+fVNFBgU1fhCfgFFC0dNHUdG/m3Y2I4txQUVB03g5j33DcpnXyd1
	fyU4Tk1Dtnf2oaWMrWLXiYxPfJ5h8MxCU6tYf/DFnaj0SP0Py+Wyn8kG6iDJaRrGwKTTlxOzrS7
	UPBcYtpPtQC+4+wF1HHFToSUVqsMViSZGD1qoLkigTLj6Md+4vdSzBrQObNnYloJBuxN8ylJ9hE
	v8cGYOwjSia11bMiEw5TocGeTDUBInrvSsxuIejknU2lUErJqBBrS/O94kFEScqid0lsZVT+yel
	ZzWASElWdIcLUKR6r/qpCrpvOW251RS6L8zU16h9Gt8xOwv0PHMroJqwkRzOPHt9Q2eD0p8zOV6
	Uj4KBSATU8/sTcG1ga3hNNDfBxpUUjSzwYRxAEdufTtGpPM5CoVYdkbKC8U5AYNRe0XahPSNc71
	kABUXzvKSlGYJp9dsjLCkHe1AJIdpm+mP347wlMDxCmPctrcTWMcD7fe9nF89Bz0jWYBVnjZWO+
	4fPAqyYBYxvpmlhlruTpXm8=
X-Received: by 2002:a05:600c:5397:b0:4bd:87f3:b2c0 with SMTP id 5b1f17b1804b1-4bd87f3b4efmr18790355e9.2.1797250776509;
        Mon, 14 Dec 2026 04:19:36 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm253919315e9.5.2026.12.14.04.19.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:19:36 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Mon, 14 Dec 2026 13:19:34 +0100
To: Alan Maguire <almagui@kernel.org>
Cc: acme@kernel.org, ast@kernel.org, andrii@kernel.org, eddyz87@gmail.com,
	qmo@kernel.org, dwarves@vger.kernel.org, daniel@iogearbox.net,
	ihor.solodrai@linux.dev, yonghong.song@linux.dev, song@kernel.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH dwarves 0/9] pahole: Improve BTF inline encoding
 accuracy/usability
Message-ID: <ax_e1hd0aDN7VbL4@krava>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210121908.2046792-1-almagui@kernel.org>

On Thu, Dec 10, 2026 at 12:18:58PM +0000, Alan Maguire wrote:
> Inline site BTF describes where each parameter of an inlined function
> can be found when a probe fires at the site, so that a tracer can read
> the inline's arguments from pt_regs.  That only works if the site is
> encoded at the right address, and a location holds the argument there
> and can be evaluated from registers and memory.  On a current vmlinux
> many did not: arm64 sites were encoded 0x10000 short of the inline, and
> locations were read at an address before the arguments are set up,
> taken from location list entries that do not cover the site, expressed
> relative to a frame base no register holds (BTF_LOC_PARAM_FBREG), or
> encoded from DWARF expressions that compute a value, hold only part of
> it, or give the address of the global holding it.
> 
> This series makes every encoded site the address of its inline, and
> every encoded location one that holds at the site and can be evaluated
> from pt_regs.  Where that is not possible the parameter is reported as
> unavailable rather than wrong.  Function BTF is unchanged; only inline
> site addresses and parameter locations differ.
> 
> vmlinux before and after the series:
> 
>                               x86_64, GCC 16          arm64, clang
>                             before      after      before      after
>   inline sites             565,313    565,313     772,083    772,083
>   parameters               936,767    936,767   1,190,975  1,190,975
>   locations encoded        797,640    749,942     955,656    758,968
>     of which fbreg          37,355          0       3,510          0
>   sites fully located      446,918    412,656     577,296    488,169
>     of which need fbreg     27,356          0       2,591          0

hi,
I haven't tested the parameter values, so not sure how useful that is,
but I ran the attach benchmark from the original inlined tracing kernel
support patchset, with and without this change, and got the following
numbers:

                                     base     with change
    inlined instances attached      19947           19953
    skipped                           748             772
      in notrace functions            563             574
      refused by kprobes              185             198

so there are 30 more unique inline sites, 6 of them attached, and 24
skipped (11 in notrace functions, 13 refused by kprobes)

so no big difference for the attach

jirka
