Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064356;
	b=MoVQa5ovS1fEQlgTL+vU2kLbc+8DAV5Zb+Xtvmv+XlPql1T4D91KxTysTaXNRO9vFYCN
	 e0LsAKM9mO7u3MNioWXJNbLc6uSPu4oZYpj63jy26rzuE2uYR2ocDscPjzkhr3EJ48IqA
	 T7eI9hno1b17xNJRBkpYuokGDpR/b7iQShFaiqoo5iuHF0GYzONBB8cseuwPFADfvrbN5
	 8uztYAM61WZ3cWr2PiMP1pHxyJ/oLEPF+gxRjrUiKfPWl0A1inUUSVFtCTZW8EsLML0wI
	 VOTF9digBRvBA6xMrwlxMR+LDOjp/dIzH9d7vTBCZKVcpL0XP8rKAf31tWd6OOcdrBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064356;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=7tyrlG1bnnxi7eZrflAEYBH/1W6B46M1cYhwhSRRVQI=;
	b=BQrid60IODXOwi8pLHRWrGWvvMBoqZh4oaBWYbrgkoFVdAG/MV0Y45cuROQErpKHsgMf
	 J7vtN/GxYK5eXdCdbBZ9WnrK0eM4UXOG3gbPDfGb2nVmDaBbJgClM3ZlmXMjxf4Dez/w1
	 z5mgNPWNXcXcplthCdgnTkTf5r6ZiUzQ9J/xi3u5tlTDXUrZkCJjHvxxGxRIEmQZsTHxa
	 XGP7d185AnP9th71UjkDZCYczxRYjnlTZGyt2VapzJ/1+IBqKB3FD8/WQPHqUsFMISvDq
	 XXtq7IjA2eSrmTPxJFFN2RNz/Ocjh05TXsgk/Jlh/dpR7tT0169EW3VoaX5fRTOxXAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eB3/ZP8B";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB4B606A31C
	for <dwarves@vger.kernel.org>; Mon, 30 Nov 2026 18:45:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eB3/ZP8B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E2DF1F00896;
	Mon, 30 Nov 2026 18:45:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796064356;
	bh=7tyrlG1bnnxi7eZrflAEYBH/1W6B46M1cYhwhSRRVQI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=eB3/ZP8B4Jtn5pVDvUjWB7TLGIti1SLKjauoaEBB8015er2jpSyX+1cRq9fFoYGbk
	 BEgMf5Y7OFmHmN0v+g35DGxDGkk+1AvuxtP4HTxBv7/JAHpN+mbHedXNae0j1Ifxrl
	 KdjLyq2hENxBHZx0gYIrsZWcswazxbmPJHfmyqo6PK7VMW5B8NC5N6CFyNHbNdeaFy
	 WV7/YMNGI+njt5XsVtiA5a3XAlayytt9LMgthTMd4p5/KrIIhPq2f/+u0Qtd1e4Ncj
	 L3zY4FfBdlbyB1/MrRyDlaP5UfdfNg2mbcaFjevAnU7HbKnZJmPx+C1IZH1SdoUVNj
	 54Fm3wdHyUG7g==
Message-ID: <8c9e03fd-5dfa-4318-ae1a-c3bac7c0488c@kernel.org>
Date: Mon, 30 Nov 2026 18:45:52 +0000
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
Subject: Re: [PATCH v1 1/1] tests: Skip bpftool checks when it cannot parse
 the BTF
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
 Alan Maguire <alan.maguire@oracle.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Clark Williams <williams@redhat.com>,
 dwarves@vger.kernel.org, Arnaldo Carvalho de Melo <acme@redhat.com>
References: <20261129021128.6449-1-acme@kernel.org>
Content-Language: en-GB
From: Alan Maguire <almagui@kernel.org>
In-Reply-To: <20261129021128.6449-1-acme@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 2:11 AM, Arnaldo Carvalho de Melo wrote:
> From: Arnaldo Carvalho de Melo <acme@redhat.com>
> 
> bpftool older than 7.8 cannot load BTF carrying inline locations or the
> kinds enabled by --btf_gen_all: it fails with "Invalid argument" and
> dumps nothing, so btf_inline.sh reports missing LOCSEC call sites and
> btf_vmlinux.sh reports btf_gen_all producing zero types, even though
> pahole encoded the BTF.
> 
> Skip the check when the dump fails or is empty, as the basic vmlinux
> dump already does.  When bpftool parses the BTF, a missing LOCSEC or a
> lower btf_gen_all count still fails the test.
> 
> Verified in the fedora:45 image (bpftool 7.7.0): both tests skip.  In
> the fedora:46 image (bpftool 7.8.1): both pass, with 1529341
> btf_gen_all lines against 388493 basic.
> 
> Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>

applied, thanks!
