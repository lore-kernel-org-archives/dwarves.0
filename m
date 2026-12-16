Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435467;
	b=L2h0QMxERXMmPreXjvKhs6bU1P6O+pg7CivgNSn3YKKXrKX/Qgh/78TRj28SKYZJrbCJ
	 ZPF1/WMMPpkp7rk2VPFaQ5V4Qik9Eb4/ry3sIzogwKY3Fu8um4Gnh+oNUSrRaVMeY1SuQ
	 qnLhHHRxBKvehewuPO5/IcV4MOzu7JfZ2naex1eR3hqCkPiSWpygTiIANHKb62x9kOrB3
	 XnYHF9CcQwYy/dinWPsWJ6vTWADiNd4Emok4enXrEv7fjV4zOIfutK+uxnduRN+M2xu7t
	 jNAeeIELpeE72Ujr8rFKQO8gKuh8NvhybN72y6H+9gjCTal6Uln3byuTd3IsogbreNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435467;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=8Nadrgfx6hEQLUL8xjK436jW0Fd8936V1VUq6+J1hXs=;
	b=HvjymoIa3gnTjTLGULXcZQ655aU5YOmtokJ6hXXzA7WN+KZgibP0drbx/j+KoSNvSr2D
	 2AWPx+ShdDTxqZHLWMU1eLLsvl6FBxOhHh77NNVdr/3x7AM72mC3aEBPp+itXf70ZPEQT
	 PUtT0puRe2JKPyog1jSx6TokMCPjBnwRkH14EinE+8RldJygGEle7tRtbQMHNQCXF15Df
	 6OBA3z27cb6h6y1EStPi3Sgl/3kks1QEvctsBwYBsACMLdWrj+97n+9ZFgO1k33jRRK2O
	 QzlUBolKsG+dEkJrzhM8TR7SkEVnFBdlKi+iwTb6kW4VsNnXZsuQKWqCMolOh4mFlHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hguHW3hj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EAEF606A31D;
	Wed, 16 Dec 2026 15:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hguHW3hj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 571C81F01562;
	Wed, 16 Dec 2026 15:37:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435466;
	bh=8Nadrgfx6hEQLUL8xjK436jW0Fd8936V1VUq6+J1hXs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=hguHW3hj1l3UimvWv0naPVJEay/gu9bZdkCJo2SMtlcRl5fp4AW3d/OSRL/0yQgFz
	 7DOSmC7Anx93tC0ZU5ZrX3RbOo3xsKUGFMiREhtINsdvvGckO9nTEm9b6DdlL+rdyU
	 TuIXgMBHct6rKut8+O7VjVI6rvWswg2G9XV3kRkWd1Y2NP90AcIXEiWYEQ2HGOrfxE
	 5g301kTpoOQncyrybCUxDH9M+ztnjeuKkPyCP+XMJqneiWoswVlxHbe6Z1wqdi98km
	 e2NqAhf3omwljvphjXr1TH2IpkPtOmkFS+ainPr70JozJ1baGSlpllWIGjfJ4dnc9C
	 je3sBwQ980Fdw==
Message-ID: <f41e29bd-205d-4fa0-bf95-c99e0d152e84@kernel.org>
Date: Wed, 16 Dec 2026 15:37:43 +0000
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
Subject: Re: [PATCH dwarves v1 1/2] dwarf_loader: Support in-memory return
 values for s390
To: Maxim Khmelevskii <max@linux.ibm.com>
Cc: acme@kernel.org, alan.maguire@oracle.com, dwarves@vger.kernel.org,
 iii@linux.ibm.com, linux-debuggers@vger.kernel.org
References: <20261122210636.2896891-5-max@linux.ibm.com>
 <82856b19-e0b4-4f96-aea1-118172d36528@kernel.org>
 <14d379d7-7e76-4039-aaed-c208f90556f6@linux.ibm.com>
Content-Language: en-GB
From: Alan Maguire <almagui@kernel.org>
In-Reply-To: <14d379d7-7e76-4039-aaed-c208f90556f6@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/15/26 3:09 PM, Maxim Khmelevskii wrote:
> On 05/12/2026 16:50, Alan Maguire wrote:
>>> The s390 ABI returns any aggregate and scalars larger than 8 bytes, such
>>> as __int128, in a return value buffer allocated by the caller.
>>> This buffer's address is treated like a "hidden argument" and passed
>>> by the caller in %r2. The function's first parameter is passed in %r3.
>>>
>>> Without this change pahole skips such functions and with "--verbose"
>>> prints a message like this:
>>>
>>> <function> : skipping BTF encoding of function due to unexpected register usage for parameter
>>>
>>> Set the first parameter register index (reg_idx) to the proper value.
>>> Move function's return type resolution before parameters
>>> are analyzed, because the analysis depends on the return type.
>>>
>>> Although param_loc_supported is not set for s390, calculate
>>> the reg_idx in function__match_clang_parameter_locations in case
>>> the flag is enabled in the future.
>>>
>>> The change affects only s390.
>>>
>>> Signed-off-by: Maxim Khmelevskii <max@linux.ibm.com>
>>> Reviewed-by: Ilya Leoshkevich <iii@linux.ibm.com>
>> Thanks for these changes! AI review flagged an issue that
>> vector and complex types weren't handled and suggested this
>> as a fix:
>>
>>
>> --- a/dwarf_loader.c
>> +++ b/dwarf_loader.c
>> @@ -4131,9 +4131,18 @@ static bool tag__is_aggregate(const struct tag *type)
>>
>>   static bool s390x__ret_in_memory(const struct tag *type, const struct cu *cu)
>>   {
>> +       /* Vector ABI: vectors of up to 16 bytes are returned in %v24. */
>> +       if (tag__is_vector(type))
>> +               return tag__size(type, cu) > 16;
>> +
>>          if (tag__is_aggregate(type))
>>                  return true;
>>
>> +       /* Complex types are always returned in memory. */
>> +       if (tag__is_base_type(type, cu) &&
>> +           tag__base_type(type)->float_type == BT_FP_CMPLX)
>> +               return true;
>> +
>>          return tag__size(type, cu) > 8;
>>   }
>>
>> Given that the changes you have fix all other cases, I'd be happy
>> to deal with that as a followup (if it's even needed, these aren't
>> types we're going to run into in the kernel much), but just wanted to
>> check in case you did want to roll it in for completeness.
> 
> Thanks for the positive reply! I think vectors and complex types should not be included in this patch and here is why:
> 
>  - Current patch does not define code paths for a case without any usage.
> 
>  - Current patch does not change the logic from what it was before for vectors and complex types. The same error appears as before.

Yep, that's reasonable. Series applied, thanks!

Alan
