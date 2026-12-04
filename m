Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409139;
	b=nXN6c1tzujAYE6htjkzz+nYkhgR/llpyy+8mC5mvY5Kdtmi4xoA3dHhMMJ3IHDQkhoa3
	 m76BjJVTULkarART8Ni1QjBuF+I7x/Se+3e7QfDfLRbCsCVZhIuq10GEgmbZKCdPZR806
	 4JfAvgGx4kn2dhbmAJPZBZlZFOHi2ujiSCZCR88vkzn7yva4MgWCH8XN8CQRFPdfdAHi6
	 NVLAE086JwsYtdIUNcz77h1fBlHYCt4xPC9+9N7tauRPY+oQRieJMOuAyDxdfLDvZnCKA
	 rYkiH7LhNDFmhdjzKGNuS8Hc4bZBvgOAdSw6OpSQvvPtxSezsf3QnCABHTrt/1fEt2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409139;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=sP7G0qTi/xI1dhnBNLYglLMvCvTgtIimWASonV1rCvA=;
	b=KDFR46/X7+U5ursVzfZeLxG783w8JGZAmZojG1jjOZH+WYBosTDDT4pbpfCk5ygL2tH5
	 oljOqyzgnkC+5tk7loDqkYqyzanIkwg8dYShj1pB1r0nbCzNhv51pGV0JDGyH+J3Nfard
	 gbrsESKYsqKa1HkskJKttVSa1TkoFs3CBLt6knszfXW43+ZgmFNaVEwiQVPCxb+4ODsYi
	 pa/3/j2Q9UJmxLDrlpu237Ta1sRiqRzTNYhmCn2GJzW36j9noCwn6wsj29OMC4pjdvgXn
	 6Uaycwv2UebIAbebEhwYCKTnNJxKSDHnpUXkXUGrMlBPL6wcqm8hEgIa2yWj4SMKnvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obJiHv9R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB9C7606A32C;
	Fri,  4 Dec 2026 18:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obJiHv9R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A88CB1F00936;
	Fri,  4 Dec 2026 18:32:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796409138;
	bh=sP7G0qTi/xI1dhnBNLYglLMvCvTgtIimWASonV1rCvA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=obJiHv9RsPCYRSRIzfw2Hr0QOUylghV54EgA2Holl8f2VCe19rj1c9UT2VpLeXo4s
	 4aPD4f4m44VHjEkRImSb2Ez92h86qFbnLqRuK2293AccOkxEhgfkCi605F8j2wrXze
	 rhKJLvHCDop0DeIExZimTNwrwBfnNM8C41pVVaGSUA8rfgTPY51adh8jBeF0BJLLII
	 /0D7G+2cvGrDBmPMdIkrtYmn7DPDH/EvdN791nr/qepFJDLTpPd9UJ9ZYaNXWTDVol
	 NpXhX+l24iIH81OWp5zlujMEp6wHEDHXvczyd+gz8bGRHFZ3j9/QkPzBAK6P2qto2S
	 uJNfFtP0VmQNQ==
Message-ID: <6308c238-7b03-46ad-bf8a-71b32f28eb61@kernel.org>
Date: Fri, 4 Dec 2026 18:32:15 +0000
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
Subject: Re: [PATCH v1 1/1] btf_encoder: Print the u32 overflow check offset
 as a u64
To: Stephen Brennan <stephen.s.brennan@oracle.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Alan Maguire <alan.maguire@oracle.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Clark Williams <williams@redhat.com>,
 dwarves@vger.kernel.org, bpf@vger.kernel.org,
 Arnaldo Carvalho de Melo <acme@redhat.com>
References: <20261201183006.401544-1-acme@kernel.org>
 <f821edba-a2fa-426d-8b5f-8cda288bf4ec@oracle.com>
Content-Language: en-GB
From: Alan Maguire <almagui@kernel.org>
In-Reply-To: <f821edba-a2fa-426d-8b5f-8cda288bf4ec@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/1/26 7:08 PM, Stephen Brennan wrote:
> On 12/1/26 10:30 AM, Arnaldo Carvalho de Melo wrote:
>> From: Arnaldo Carvalho de Melo <acme@redhat.com>
>>
>> The offset ignored in btf_encoder__encode_cu_variables() is a uint64_t,
>> printed with %zu.  That matches on 64-bit, where size_t is also 64-bit,
>> but on 32-bit x86 uint64_t is unsigned long long and gcc rejects it:
>>
>>   btf_encoder.c:2893:88: error: format '%zu' expects argument of type
>>   'size_t', but argument 4 has type 'uint64_t' [-Werror=format=]
>>
>> which breaks a Debug (-Werror) build on i386 since that check was added.
>> Use PRIu64, inttypes.h is already included.
>>
>> Fixes: 5b5238c0aaff1dfd ("btf_encoder: Explicitly check addr/size for u32 overflow")
>> Cc: Alan Maguire <alan.maguire@oracle.com>
>> Cc: Stephen Brennan <stephen.s.brennan@oracle.com>
>> Cc: Jiri Olsa <jolsa@kernel.org>
>> Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
> 
> There's some irony that this print happens in the 32-bit overflow case,
> so I should have thought about what happens when size_t is 32-bit.
> Thanks for fixing this.
> 
> Reviewed-by: Stephen Brennan <stephen.s.brennan@oracle.com>
> 

applied, thanks!
