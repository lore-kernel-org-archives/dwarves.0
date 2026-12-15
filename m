Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347370;
	b=onFTxKQLH8ud3ouWomf+l6FykitfhPlR1OBSgjkAEPn8mCdNwmcjESvGBmbSUoxa/GYG
	 3O7klOT7ZEaiVPNp3N0NhpVzibeDdOrwTICa0l5e7LPxd7yQi1qd7LxwyAaVHEG3v9I9y
	 0ipoi06iiOERcb1aF6OqwHmJLRcR6n8BQaGCBf0gIKSTjsEX5CRoQ18fhRaQrJyqP8ZgV
	 s8nj/hLB4Xsv/oROSn54zhEF1hRaNyi2DLeqADCGKoHNPN7nDUJWIBkiCCOC/kVLENn1t
	 ZBKJAGtKCx1SCMucGCHIFFW08HMMlPuLWmz1bcRdjFvdMpanuvCrCW7Z6ZA7GLlUFiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347370;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IkVxWUpAtgD0BPgTgb3ob0cdIyspy3YBvH0KqbL6/uA=;
	b=G9SHlfx/DxULiUWDFKfO0oVs27qMMgYSi7MaDsHd4vyQaKyWL+rF9iNZzg0KsipnSV38
	 Me3sV/j/fsw+NlE11fAt3F1TVqRWXsV/JIcdFVVgl6ucxzf5oz0xzO5fpSgg58M6hDk4v
	 odk6aAZPREHAWu999fWrolE90B33VTJSjlksW6sUGSo9hxJAQO5YM1bNgbje9GGNkjdFa
	 RKkuqFQ4sfQ5TRZrZmQ5LEEiEechJmOQXV0g94ejpo0skwsXVMAUhtVx+oiIWmq3gEL2H
	 WU1Y/+pfgtFhc9tj2Xy2mRl6ZH96zwdDs/LgASEQinBiH25Jwxq3AzKET5lc4JxqqPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fDGloyNg;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C6F1606A31F;
	Tue, 15 Dec 2026 15:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C6F1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fDGloyNg
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0T4b607632;
	Tue, 15 Dec 2026 15:09:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=IkVxWU
	pAtgD0BPgTgb3ob0cdIyspy3YBvH0KqbL6/uA=; b=fDGloyNgX3C9xcVgLELyOe
	oOwviAWknC12P0mjqXAwUeO2zpR5MxsIiTFF2XUkg0V/oHkuhz4JhGZDdvGxxLfI
	vRhV85aVLLGUMbUcosiimiiJOdl7BrR2fyBR6cIE+fUOHZBLO/mvTMzZ4O1HnWeO
	tKv6pIqPqvthgGHHgX4Jgp5r4Y7s0NR7sO1fJJ2GhzTSNEjDf65fMwp7eFJbV5IM
	wvgo2/5tTNDDmA0hXwoWoO2uru+qliWU36+BFBQ/j5icmXxyHOxLMbO29CJbahaZ
	4km5iJBjlihgCdYtIIQ0pd6yDSBP7MiWOzW6SPd0k7uUvL+NRIUC5KqxwdD6mVew
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbfeun-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:09:26 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFE8Zri2581861;
	Tue, 15 Dec 2026 15:09:25 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk725r7gp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:09:25 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFF8Vfo47710546
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 15:08:31 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A3D0658059;
	Tue, 15 Dec 2026 15:09:24 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5053158057;
	Tue, 15 Dec 2026 15:09:23 +0000 (GMT)
Received: from [9.111.79.130] (unknown [9.111.79.130])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 15:09:23 +0000 (GMT)
Message-ID: <14d379d7-7e76-4039-aaed-c208f90556f6@linux.ibm.com>
Date: Tue, 15 Dec 2026 16:09:22 +0100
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
To: Alan Maguire <almagui@kernel.org>
Cc: acme@kernel.org, alan.maguire@oracle.com, dwarves@vger.kernel.org,
        iii@linux.ibm.com, linux-debuggers@vger.kernel.org
References: <20261122210636.2896891-5-max@linux.ibm.com>
 <82856b19-e0b4-4f96-aea1-118172d36528@kernel.org>
Content-Language: en-US
From: Maxim Khmelevskii <max@linux.ibm.com>
In-Reply-To: <82856b19-e0b4-4f96-aea1-118172d36528@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: CHPEcGcbghOPxpNDovhnlySo4vRkPiTP
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b215826 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=cmRhQhH6il59xdpxb9IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX/OeOp5ncjJ0E
 lYXIypi33vi9WQiJP1/h7xBk8vxtf8JqJnS2cPtd4iveFwAkRc3ZGJULoZcx2qIQm1qBcOURy0j
 dgfxbEo4NpzNdz3/xUmu1bjTIeWgMhhWT24Fsim8Q19tCG/J8Z4v/CyWubPknXQokmerIU1nzVo
 ewtEZFfgX0BseXHJ7pQo9RVjvie9PWOwdG/+z4tJcyrmx9/IvB0/kas4pH4JSwa4VMHlJDSdLRV
 jAHXrWzdR6wzANRDcN/CeUxWE6uz+Tcjj42Jz11w5nXcR/+Eoqnm60nVd8Nx4aabL3nYZv1jos9
 bqjhK7ikcRFRHuKy52QVzp1YWSTW4e7dSGNaBMqOT3thdcq4JSAhsYMu5eEMDJJKePbX4DLxowU
 oz0hy9Wj1CMnUkP49eMeF22sxVLuF4iVg3s+d1oKwIyhbyHqd8iY/Wsalu/8Q8hv9T3ReBJ8iMS
 ByWBp2JUsvLlEWScJhw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX+7qmF4Y2NBYE
 r+nDgOij1ZQERhxebvsAvNjoemtQKYM9m7Fg7LiZZwqVRkgl7xhCq2UbzNJoir/AobOZfGfb4gA
 flW7TJyLlGY3z6U/Nxv4hWF469ecsX0=
X-Proofpoint-GUID: CHPEcGcbghOPxpNDovhnlySo4vRkPiTP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150059

On 05/12/2026 16:50, Alan Maguire wrote:
>> The s390 ABI returns any aggregate and scalars larger than 8 bytes, such
>> as __int128, in a return value buffer allocated by the caller.
>> This buffer's address is treated like a "hidden argument" and passed
>> by the caller in %r2. The function's first parameter is passed in %r3.
>>
>> Without this change pahole skips such functions and with "--verbose"
>> prints a message like this:
>>
>> <function> : skipping BTF encoding of function due to unexpected register usage for parameter
>>
>> Set the first parameter register index (reg_idx) to the proper value.
>> Move function's return type resolution before parameters
>> are analyzed, because the analysis depends on the return type.
>>
>> Although param_loc_supported is not set for s390, calculate
>> the reg_idx in function__match_clang_parameter_locations in case
>> the flag is enabled in the future.
>>
>> The change affects only s390.
>>
>> Signed-off-by: Maxim Khmelevskii <max@linux.ibm.com>
>> Reviewed-by: Ilya Leoshkevich <iii@linux.ibm.com>
> Thanks for these changes! AI review flagged an issue that
> vector and complex types weren't handled and suggested this
> as a fix:
>
>
> --- a/dwarf_loader.c
> +++ b/dwarf_loader.c
> @@ -4131,9 +4131,18 @@ static bool tag__is_aggregate(const struct tag *type)
>
>   static bool s390x__ret_in_memory(const struct tag *type, const struct cu *cu)
>   {
> +       /* Vector ABI: vectors of up to 16 bytes are returned in %v24. */
> +       if (tag__is_vector(type))
> +               return tag__size(type, cu) > 16;
> +
>          if (tag__is_aggregate(type))
>                  return true;
>
> +       /* Complex types are always returned in memory. */
> +       if (tag__is_base_type(type, cu) &&
> +           tag__base_type(type)->float_type == BT_FP_CMPLX)
> +               return true;
> +
>          return tag__size(type, cu) > 8;
>   }
>
> Given that the changes you have fix all other cases, I'd be happy
> to deal with that as a followup (if it's even needed, these aren't
> types we're going to run into in the kernel much), but just wanted to
> check in case you did want to roll it in for completeness.

Thanks for the positive reply! I think vectors and complex types should 
not be included in this patch and here is why:

  - Current patch does not define code paths for a case without any usage.

  - Current patch does not change the logic from what it was before for 
vectors and complex types. The same error appears as before.

