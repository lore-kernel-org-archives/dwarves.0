Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403774;
	b=FlKbq1xvB0oCXNGEdGeLWg+vF6g6OXbbBJvk84wusne+OlrRoeBzk7o7cZx/9ro5byKo
	 pRHQ0aechOtdkZcFFSKAjjRkUoOJecjrp7v16vEAo+3ojoXVYULUoxU4SDIdYsegVFqC3
	 6dMfjMJMfZ+d9PRvyKkATkyQS1W9I5lGIQEU05syGzXsdD/sz4ve2TKTgxj4hvbOmuD3/
	 RLQM0/fSG8z2mpqVzbFDfxXMyPjPinsmTa9EoMGIA4N8lKXIxKEfLWI/nFRzjQDINubng
	 JZIpnCaHu4YVFyl7LHfVQk/UsrW8r46ZrsXtIncbDvl7P+RGFi5ubcH9tpdJO9xUqMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403774;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=gV4efsKzO7BgG0stcLUb6nfPdrWKbSPQ3MYQHpN7IGs=;
	b=MITuMT+3axQGTqVcUGaNGH0yq9DreW5DUPsX0pXG8og9Z8ve0yFuNnnubBCdjb/3jXrp
	 eijy/fQJOH6k6o+Q9Sp4qBFe1XqW1qD22D+760Xd9YiHoh3mkfUG8EhL9kh74jQ6AddW1
	 IgsI49GoqzMcAyv0n7HQQVQ42fbEataqMr0RDxmBzb72YbqHy7Mim1pzcO+47nC+dqihg
	 K+7/RxcoGvOWLytcYVJPdS3nTUDYYskCsFltUWaKojR/poaMUX2afGa07JZH1VvICimnG
	 1ALk4VZCGEJtsFU0iKaV8y46nUXoxP8XnDAa4/sf5sPSU3MCgpeaTHlEd/5lY5gCDlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhWUK9m7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBCC2606A322;
	Fri,  4 Dec 2026 17:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhWUK9m7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD5AC1F00A27;
	Fri,  4 Dec 2026 17:02:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796403773;
	bh=gV4efsKzO7BgG0stcLUb6nfPdrWKbSPQ3MYQHpN7IGs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=KhWUK9m7LC0txasc599uHdqrrKBbrpmjQ24prThHHx0iUAaCkMB+AEPOUXPmd8ZbY
	 1Fj2ZF6SLIa3/NlUOmKPF0tNFS+BVe8LuWT+MoxtrAT+UeH8Yq5xlA9j3aDhQTbONQ
	 UjL7/F6hDsc6c8Qspg8OK3XN0nPSkhdMpSODWOGn4evL5wHoNaLXUWS45z8Dxsjffi
	 pF76imBeVmQi0lf7ML2QfUB9cSUnlY9teO4mJM5udYC9NZHwQuwy3R37+PjwC3D+cf
	 6uLssSidkZvokhpVj+P+viCbTBecNu/s8QM8/J/MW9Qf+hg41xB69jEVKJkXt3QCuO
	 U+lLa3C3MzoOw==
Message-ID: <c89df734-5951-4210-9b64-0e602db75a14@kernel.org>
Date: Fri, 4 Dec 2026 17:02:49 +0000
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
Subject: Re: [PATCH dwarves v2 0/2] Fix DATASEC assignment for global_var VARs
To: Stephen Brennan <stephen.s.brennan@oracle.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: dwarves@vger.kernel.org, linux-debuggers@vger.kernel.org,
 Alan Maguire <alan.maguire@oracle.com>
References: <20261130184641.84850-1-stephen.s.brennan@oracle.com>
Content-Language: en-GB
From: Alan Maguire <almagui@kernel.org>
In-Reply-To: <20261130184641.84850-1-stephen.s.brennan@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 6:46 PM, Stephen Brennan wrote:
> Hello Arnaldo & Alan,
> 
> This respins my earlier set of quick fixes onto the correct upstream branch.
> Due to Alan's changes in btf_encoder.c, it was best to switch my approach on
> patch 2 to use the new cached sh_flags. The regresison test is unchanged and
> still passes. The full test suite passes on my machine.
> 
> v1: https://lore.kernel.org/dwarves/20261119185236.4113166-1-stephen.s.brennan@oracle.com/
>

series applied; thanks! 
> Stephen Brennan (2):
>   tests: prep_release: use $VISUAL, not $EDITOR
>   btf_encoder: fix DATASEC assignment for ET_REL files
> 
>  btf_encoder.c         |  3 +++
>  tests/btf_datasec.sh  | 56 ++++++++++++++++++++++++++++++++++++++++++-
>  tests/prep_release.sh |  2 +-
>  3 files changed, 59 insertions(+), 2 deletions(-)
> 

