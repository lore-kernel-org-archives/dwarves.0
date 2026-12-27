Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798388809;
	b=mOTbL18Xwr4kq5Bx9BsReJQShuRCoDq4tscbPy7WLX+HZ0AxFTtLVchXeU3m3OJkJb1U
	 iGbPf4Rzx/RtVMIdvdPPykirSPGsyxiqiWPN67HknCmDrogSOs/0Drtp37kTc7poKEqJ1
	 hfqmyZMURRaN9xy7CR1kTqZZXhFYASzYqP3YtHutbo8zvsTlQrRFFk2rfBfih+36HN033
	 AWAMv0L7G1uW+EpmSnsjgB0XJ8J9ryXXLXK06prEg4aWQopwmcKPoS0Xig9bFV+3SDMmA
	 yup1c89b2h57JCNfLlm2IcKbgsL4X8VqyDD5bBOoGpQqnBalGZ0JWfWtCPu4eCyUfiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798388809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aPEZ6EdM1SiVmgYLYWXAiiZaFE2C/HupNSD167Q5THY=;
	b=yAprWf4R9HJdo0WrDQsuk1JMqpUI99IekXlHA8gsdMVldpdK4/uuxWvsm2FFocYnTXR0
	 arDtQx3ggeqoKpL0TSv2G2DJS/rK4qdu0qjARnzPf4xJsoEIlg/S3Q2WvXet6GR/Hzt4x
	 qaCy2BDzy46X7PTjY3jIbELcENcBodFkE5CqBj2sAqMmyLFld1EgSrk+cnucHZojLFdgB
	 JRq6kj/4FKtin0CuLta2G7W1KrEl4J7e62gcMbBOhlpBDtSpUCPXqoDnYJ28OW54OpCNr
	 mrl0eLDoGcJTCYckPiLUbRXI+QvueJRlNxJm2XJW7XqmFVKkvf0Ox9O2Jllhaa2V1MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OZyo4M6o;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73830606A31A
	for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 16:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73830606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OZyo4M6o
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c5ffa29ca0so134421e87.0
        for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 08:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798388808; x=1798993608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aPEZ6EdM1SiVmgYLYWXAiiZaFE2C/HupNSD167Q5THY=;
        b=OZyo4M6o0oqv5rXRQ9BLp5ALKWpl17dQxbs6j6klOmvfxVJ51mxL2bTKc+kMY+NQZW
         pe1Db1mX0BL/gGfuPtwqQanHCtO0vgVkyCMk5peYXkCYE4bMcVe+/3QbAaAvKkJfTih3
         a9WTsVpTzEZg/GvJ6E269Gvo4+BJ1p1KG2Siodx90zRDBmYL9PLCM06Nwvn9i+d8ZNcp
         jwdW1Da/p6wVnUaSNiiDUAFMBGaKO4cVVqsg3MJhMtV1BWjAcb44UfzwidqhlwLGENxk
         OycTUJqGZedxwTzs8VRctMBoYjBPLp9+Xra4DbsLbsO55DwX6eXCgK2hCXPHU/hs1T3f
         ovag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798388808; x=1798993608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aPEZ6EdM1SiVmgYLYWXAiiZaFE2C/HupNSD167Q5THY=;
        b=wvdMKOWLH6i+lbJKkDnDhpoOBLhbCtLcWdYzL6b5QCKOSXRfpdLJgLGRK5yKvkZCrt
         JP3dcqhZmuf545wGVJTQ1PUyurFjYhs2QxAWVgku+wnAIjwXzReLoF/QF+BnGEQGyTXh
         vT4+12IsiuyFn4nANu+pTOkYnCZsCT080+gU0WPN2uyTxJrXXqfT/fiRmsFtiBMMAEdI
         HNCXkdevVbb2vGiql+N3jo04ooJa3vCdjzOhfuaJYutRdxWSGjU/c5wxNP2/RHfnkAvi
         0YhO5CxKj/FxobKkmct3ozD7AlC8EHiFQ8civk7P5NbcWsuMGX7gy1i375PvkTpysBHp
         eYuA==
X-Gm-Message-State: AB4q+uFIqm+qarefhTLEyEsBMTgFM1h9ZZrfR91bR2ZDzlg5QpKKcQtX
	wGGXL4OvB1r0+4AMhWP64IRVeKqFKdFQpYg3ZFSbEzVcfOCTjb0BKMqcE2s/PckTgKo=
X-Gm-Gg: AZFdTZdTpKql20jXlteM3mWY633oWhM+YAcfsTk1mzQFV+AeJhBdFu8MB3SbxgihN/d
	MVzDStjRE5dlfQpGzDRSLPXiulUXlNXXTmqtHFL08i6ua01f1qxxJaVzjbfGknrf2Qeg6+e2RJ0
	J2XzbsnU5mu/EodSfXgFvq1BHYLvRKp678vEi7PYNAOr4mnesDzt1MT7Dr65xqejZonYKJPb2yf
	y85JdMaMB5DO3nRwupM5gyvhJu7DQHRegVAtV/ONy3pe4W4tp+Kn8MWh0Sl0mmOV2fUfSq2q88M
	QgqSMkKXct3UPZJTdKzjoFtjAvNhaaMG1JM2Ce2DmRDQbe0mWC/Pj8BZW3hmZLPBfQKPL+fTCHt
	8AC61BIi0h0Iylp1JOGAuMfg6R6IG/9aMEebfVFKj8Si2sK2SeFkIIRg637cyvI85YI5u0LNXK8
	ohWIBfUKJaj2ZAY5KaoMyiiYHl4t4DABZwFefWqqLLALzCvvZoguND5LIkfhb0tyZuIzCgrAkmd
	OCrb0EMeRGG9XASyEy0sZ8YCBC/IoW3H6Ws/130D1FeOaSX8vajIAcTUgexbCAs1La39x9XF395
	sChCfEEEo50EgU+5XF65ID9SswrLRL5Evm1ZpVwVirrSg/sF38VKHX15yHrD66NohqZnEtZz6xL
	NNNxiJsXgbReJ4TMr6iHGH3amRhlvZHsw7H2rNBY71lA5TnuwlNtwy9A=
X-Received: by 2002:a05:6512:1583:b0:5c5:53ff:d809 with SMTP id 2adb3069b0e04-5c59ec3830amr3240735e87.28.1798388807441;
        Sun, 27 Dec 2026 08:26:47 -0800 (PST)
Received: from localhost.localdomain ([80.247.205.32])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bf722cbe44sm58848101fa.1.2026.12.27.08.26.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:26:47 -0800 (PST)
From: Ichimoku Kagenou <elmokinghamae259@gmail.com>
To: dwarves@vger.kernel.org
Cc: acme@kernel.org,
	almagui@kernel.org,
	Ichimoku Kagenou <elmokinghamae259@gmail.com>
Subject: [PATCH 3/4] btf_encoder: NUL-terminate tmp_value in btf_encoder__add_func()
Date: Sun, 27 Dec 2026 11:25:50 -0500
Message-ID: <20261227162552.35944-4-elmokinghamae259@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261227162552.35944-1-elmokinghamae259@gmail.com>
References: <20261227162552.35944-1-elmokinghamae259@gmail.com>
X-Mailing-List: dwarves@vger.kernel.org
List-Id: <dwarves.vger.kernel.org>
List-Post: <mailto:dwarves@vger.kernel.org>
List-Help: <mailto:dwarves+help@vger.kernel.org>
List-Subscribe: <mailto:dwarves+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dwarves+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dwarves+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

In btf_encoder__add_func(), `tmp_value` is an uninitialized stack
buffer populated with `strncpy(tmp_value, value, sizeof(tmp_value) - 1)`
without setting the final byte to '\0'.  If a decl tag value is at
least sizeof(tmp_value) - 1 bytes long, btf_encoder__add_decl_tag()
reads uninitialized memory or past the buffer end.

This bug was introduced by commit 4bff1141bb48, which added
`strncpy(tmp_value, value, sizeof(tmp_value))` without guaranteeing
NUL-termination for values >= sizeof(tmp_value) bytes.  Commit
4d3e050c1871 later changed the bound to sizeof(tmp_value) - 1 without
writing the trailing '\0', leaving the last byte uninitialized even
for 127-byte values (unlike `tmp_name` earlier in the file, which
explicitly terminates its last byte).

Spotted by code inspection; not runtime-reproduced locally because
neither clang nor gcc >= 16 is available in this environment.

Fixes: 4bff1141bb48 ("btf_encoder: Record BTF-centric function state instead of DWARF-centric")
Signed-off-by: Ichimoku Kagenou <elmokinghamae259@gmail.com>
---
 btf_encoder.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/btf_encoder.c b/btf_encoder.c
index 8537628..abff63f 100644
--- a/btf_encoder.c
+++ b/btf_encoder.c
@@ -1573,6 +1573,7 @@ static int32_t btf_encoder__add_func(struct btf_encoder *encoder,
 		 * value string memory, so make a temporary copy.
 		 */
 		strncpy(tmp_value, value, sizeof(tmp_value) - 1);
+		tmp_value[sizeof(tmp_value) - 1] = '\0';
 		component_idx = a->component_idx;
 
 		tag_type_id = btf_encoder__add_decl_tag(encoder, tmp_value,
-- 
2.47.3

