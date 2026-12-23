Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063626;
	b=UTT2CWLglFkaMywXZHGJC3zaGi+TGdfmeWKHC2dnbvf3DpSESQKX2BlN1hXbD1dXhZGl
	 5JV6yMoOpAgxw4c6VfoNggCnOJufVpKD48gRY1Pm4JtMpe+TWiSEokzwCGZGbfrpaGOqs
	 bWcqZPoflf/W4qnPLX56d5UXmJq2PfqOKsPBbgezppuR3lewhgf9/z9pnvMF+5ShAd+Hk
	 +25X+6Sl/DGTdpGR5O2QxgRyefOmu8NZr7eoKcd4i8RcheSlihEvMuE5LSLiMX9zEgDHV
	 Sv6o6daPxlwJIEF2yu21MBT4SzuzmOh6JpfsbMrNioel61Y4e8PqLZUYWVUw/A2Gvtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iLl+TpKIDxyfhVf4pSXIHOheldaFcVhwkiHDeZaGG4M=;
	b=pzjF/LSm4RsO0R+GqjsKj06cPM4WT/PpliUArGQyPIPY/Rd+1yGMLcZO0F73iW2wWg5B
	 3cA2R5t+1xzQ+JbpNMFyJIoXkNTB5tAlzDwFRW7ylcXSro4JYqkxD91EZkrM6rTFQkYBM
	 6yO4HbQAEimQ27kBi62hp/EHvtcuOTUZ8DWPAM+6HUr4LjGVZP4zZ3fmUwwniXulqwivk
	 tfju55+qHSiMy3K8UUyCsNRYi4XoR+PJcvkECLz3p5tQTXS1OLGjy6mvjt1lcYsEibUFS
	 6huxqmKtz/zjs7mNpM77VjdyRql9Fd0K684YZeaPHXvcGJZlZzwxqoql5anyepPjnfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xi5oRXL6;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3536C606A31A
	for <dwarves@vger.kernel.org>; Wed, 23 Dec 2026 22:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3536C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xi5oRXL6
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso20436855e9.0
        for <dwarves@vger.kernel.org>; Wed, 23 Dec 2026 14:07:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063624; x=1798668424; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iLl+TpKIDxyfhVf4pSXIHOheldaFcVhwkiHDeZaGG4M=;
        b=xi5oRXL6b7B6dKylMEPI6KgVt0vBpq9iSHARnP6ysAxD7PI8pORLrAsLN6IB6O/9lP
         qrvs0XUVVmoA/t83iss8dRdZFFCSX3W/KpaN6BCGmSAszHXwKusvc6IvRIeUQOCKq6yW
         OqZTewDAxqivXO6zdeYDSERVtTgEEB8qT7aWwBQJQmXnjk9hjxTyInLoYAQG0tL1tQ1v
         KPjbvNzXNADHpSBIQrAAFV0qFUOruy5xMpwcLscj3OiQEj8/vFOh6LvK+TuXDeEGRN0l
         xPB3QkdyDyDgiRY2uW3PMxQ8gtVpUxIZyPHHSDoGuNAH0lyLLpQZVq/rMJ2ES3p/1oo1
         /3XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063624; x=1798668424;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iLl+TpKIDxyfhVf4pSXIHOheldaFcVhwkiHDeZaGG4M=;
        b=FPlYy27jq+dZ2pSTIqBKv4A3EDgHWZda96rS/etWfERGydGxge+hSDqm585hFvmolQ
         dgVc/6SWpk1D/0jNYWcjCKRtN60N24d3rlojBeX0dEGA00FPbYbsF+iViLEhM5jP1uLm
         3kHRaFooO5qOlnilrWe/5DiG14kVePh0gK2EHVPAInvvD9M0w21Bvi8r5L1unimc6jJv
         Y+kgd79DT8UReTYyPibJsNn7SGXGRUeVjHvxon7CQFUOJtfwHJr8xvs0luS1Ov6jiIrK
         QZlMRFWroP0Pg5WW5Q9cMENo+RuaoZ7VpPXCA3sExKNURS4rkWJ6lxceVsRJcnN6Bqvo
         EyuA==
X-Forwarded-Encrypted: i=1; AL+hErHrM8qbWNIVBQACtJet/54UzeaMyO6c7XUKEBQxZPLylbIoYGnVu7RF+RVObegMFn4nBLJMSbhk@vger.kernel.org
X-Gm-Message-State: AB4q+uGUsQASLvi+EppOHIBiPbqs0si7eQ0D2CHAYAJdxwGSPUGE4sbS
	Ep0mmvex2iQyqvEy8vOLBzzXRXYM5uDQpHb0s8LNY+vrA1dpsC8qEYRS5opv/iW0
X-Gm-Gg: AZFdTZf41YCErW2CmK3sGYwrMcSoumW0NpNx5qqBFhi/3K6HNDK3YQyq7kl0kVB7ZF8
	d5XbdUsFkITnpPAADHhED80nfGB/NDOSPSng4pY3Ww3h6BYcbF83OAIkYXdZnYruw3sAUd0D+mm
	atbIGWzRh4txH9XD1T85JN9dtb/RcaMObl610OaiTfStOk41XnpnOigSbcjA1Tzl/coNbYSTwBz
	8RxHxe3RY85zoMpCzc7Q6IN9fP2Ds2OePDwYeHH4u7BvCKQYtKychUnY0zn6iO9ueHgLHfkujpX
	5250Hvursugspu/n24s9DI4GpZfd30qnGrPfo44iaPT5daQVDZXFmSokMzOVy6A1MCXp3uMDCru
	NLoIZgX4AMfGAND6PeJyNZJMODYgkn59IF4tPmWCjr7v+Qg//cqzs6JyocUj7HejIwTvUAkQcs5
	Iqi6qQbOsbH9zJgVz9be3A4gUtqRHMUCHsFR2nb4Sz5xpuT3zkWB+OWl7yxx7Tu5VByjwo+fISV
	JnLavZCq8OKuXrlwaNBZARysbwBAkxpSfuYTanxmfSVaoSxYzBmsZgmX7v5OUwbdWqTKfiau8LV
	6FVhqaKe/hcZKFTE8/0kU0/0eb3xXIQxbReF9w==
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr120582075e9.0.1798063624305;
        Wed, 23 Dec 2026 14:07:04 -0800 (PST)
Received: from krava ([176.74.159.170])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm404241865e9.7.2026.12.23.14.07.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:07:03 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Wed, 23 Dec 2026 23:06:57 +0100
To: Alan Maguire <almagui@kernel.org>
Cc: acme@kernel.org, ast@kernel.org, andrii@kernel.org,
	dwarves@vger.kernel.org
Subject: Re: [PATCH dwarves] pahole: Sync with libbpf mainline
Message-ID: <ayxGAXDyvXrsDpZf@krava>
References: <20261223120516.1981306-1-almagui@kernel.org>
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
In-Reply-To: <20261223120516.1981306-1-almagui@kernel.org>

On Wed, Dec 23, 2026 at 12:05:16PM +0000, Alan Maguire wrote:
> Sync with libbpf commit 0a49968aa1bb ("Makefile: hide libbpf internals
> in the static library too") [1].
> 
> Among other changes since the last sync, this pulls in the
> btf__add_loc_param_opts() API, which allows a section name to be
> specified for BTF_KIND_LOC_PARAM addresses.
> 
> Note that btf__dedup() no longer merges FUNCs of split BTF into
> identical FUNCs in base BTF by default, so module BTF will keep its
> own FUNCs; see libbpf commit 3825a30088c9 ("libbpf: Do not merge FUNCs
> of split BTF into base BTF").
> 
> [1] https://github.com/libbpf/libbpf/commit/0a49968aa1bb092fce6cbe4c13e14ce7f4d01155
> 
> Signed-off-by: Alan Maguire <almagui@kernel.org>

hi,
tested with module inline address change [1] on top of this

Acked-by: Jiri Olsa <jolsa@kernel.org>

thanks,
jirka


[1] https://lore.kernel.org/bpf/20261218113305.37626-1-jolsa@kernel.org/

> ---
>  lib/bpf | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/lib/bpf b/lib/bpf
> index 6d0328e..0a49968 160000
> --- a/lib/bpf
> +++ b/lib/bpf
> @@ -1 +1 @@
> -Subproject commit 6d0328e76bddfbfeb67a1c7217fe9dfaec96fa10
> +Subproject commit 0a49968aa1bb092fce6cbe4c13e14ce7f4d01155
> -- 
> 2.56.0
> 
