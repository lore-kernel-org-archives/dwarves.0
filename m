Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830353;
	b=utK6h44l+ZdnX/OnO5hhgiWxg062ZZlU6HNlpOa62rs/sYbbbebeKPwGz6qX3+J77dlf
	 TE32AokyCAY3JU97dnH+3gBJARJ5nXIsHCDliWaB4TD3QvceeLpIh66AEZEly2ND+nipv
	 yz4jiVup3P6Yd2m67+UP5iU0lJnUVAiA1uylONozQfWnQ63D9yZ3Dn30yg586FIT9xzcF
	 cRRt81p4NCV4bAc4Uc3YMQ3SdGV+e8f8t1m3RvhuK35b/0LUmyiPN1HxXnxzuRhMRpD6f
	 y71UAYajKSvCll0ZQtZM582zb58/ap5gelNisTzRGDCauLnsCu8oOpzaSqGpqFZL7iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830353;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=GnC5DSrM/XuJJvh4XVNvV0uBjk1GfDzDpytzpHOtp3g=;
	b=hKrv2B5LbVoZksiSGckw7AgSAcNq0S1SGO8vIqbXrk9lNZAy/oQljS6I/I0zkNvApjht
	 IA60+23nV6h6IoeTrsIews0aCpR5jCan16n/vXzpJ/5PShHZLRexhmCeCSLS85V6zsy3n
	 MobrGswp2I9oO+KmRSNkiizw8+c9IGQEYo+TU994PjGUglC46m0wDZFyqyxx+RBdzYVdw
	 tAH7qdA0W0hS+yGf/lf4ST6/awDMZxEXjiTI6YK+Fbyslpb6IAScU+dCxp/llBTz+U6LP
	 OfUikfX+zgHpOiFecEww0jfQ5rTCM+Sbp/NrJQYR4SgB4a54YJYkz+D/ytWSWpsRK8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XfxI6L+7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9DFD606A32D;
	Wed,  9 Dec 2026 15:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XfxI6L+7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ECE21F0092B;
	Wed,  9 Dec 2026 15:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830352;
	bh=GnC5DSrM/XuJJvh4XVNvV0uBjk1GfDzDpytzpHOtp3g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=XfxI6L+7jDptraWWXw581RSdRsWONs58lMa5oQQaz1d0+Hk2tjYfRx5ICKk95hGg5
	 EFSLEoNytOesCojvzT4zp6jGv3ASLX1EU75fMFWGOxnHwbCRSCqTCAUPbyb4A8e2eb
	 +Bj1cSkaTn8byoDpRcMLXrbrdLN/UzgHH5cdrI/tE8+aOZBZI6qp8r0RIyY/imtywj
	 zdxdLHXUHQIXAToOZik/95xwg+skAFaZh5zLCNLcRD6BRiyhbk2JO08ReaDmsQhO5u
	 fhbtWgxb2XsRWkI8i6umKF9SEIkqxSloAYLKAUeq0yZgHGpxhDTap3xLj52v3k5ADY
	 NgNkvYV8vi1ww==
Message-ID: <e26fabe1-256f-4cda-8823-b607d5615801@kernel.org>
Date: Wed, 9 Dec 2026 15:32:29 +0000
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
Subject: Re: [PATCH dwarves] btf_encoder: skip variables with composite DWARF
 locations
To: Stephen Brennan <stephen.s.brennan@oracle.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: dwarves@vger.kernel.org, linux-debuggers@vger.kernel.org,
 Alan Maguire <alan.maguire@oracle.com>
References: <20261207234944.2423696-1-stephen.s.brennan@oracle.com>
Content-Language: en-GB
From: Alan Maguire <almagui@kernel.org>
In-Reply-To: <20261207234944.2423696-1-stephen.s.brennan@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 11:49 PM, Stephen Brennan wrote:
> Clang can optimize a static global variable to eliminate unused fields
> within the structure. For example, a global variable which has unused
> fields could be split:
> 
>     struct my_global {
>         int foo;
>         int unused;
>         int bar;
>     } my_global;
> 
> If "unused" is indeed unused, clang may eliminate its storage, and
> simply allocate two integers "foo" and "bar". The DWARF debuginfo will
> represent the variable using a "compound location description" (see
> DWARF5 spec, Section 2.6.1.2). Each part of the variable resident in
> memory will have a DW_OP_piece describing it.
> 
> BTF cannot represent anything more complex than a variable resident in a
> single contiguous memory region. Use of a composite location description
> implies a more complex storage strategy. Since we cannot represent them,
> skip over these variables. If we do not, we may end up with a situation
> where a BTF VAR has an unexpected size, or the subsequent variable in
> the DATASEC is wrongly seen by the verifier as "overlapping" it.
> 
> In addition, add a small regression test to the existing test suite. It
> uses a crafted C source file to generate a composite location, verifies
> that the composite location was generated, and ensures that pahole
> doesn't emit that variable. The test fails prior to the patch, and
> passes with it.
> 
> Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>

Applied, thanks!
