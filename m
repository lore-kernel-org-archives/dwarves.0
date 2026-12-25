Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222074;
	b=FkQ+iLA2WIxuWZpNjXBkJJdLP9F84gP1Yde6bUzAaIItZFuNZtXfSFgqQm3MPB98P1TJ
	 0yDQTs6LJvsgcc1U71o7fTXRPzBn2Q8yshRmyHFcHsxBi0TfpjIvgv+IubtajI52V2lla
	 wFBAyK8EoDL08fJQS9ud92bSsJMG3TgvHw3Rj4dmOJSnIL1lbW1ISg3KUZJfrKGyc5CZb
	 NvZkqsTe0vMUSrYslGA5UE2FG5Zz0QzXFOrkaWVusx52QjOhuRn3KNEskkfirRx1hbpmD
	 SY11Z+W2VtqrNCkjgVvMKruECPjHAeNb12lQd7HZCQpTU5E8WRo9oB6HKDagrajDk7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yfCMKULgzAz1X6u5uVt0e9h2xQHlGbELkGGnh5P7+o0=;
	b=V3RoU64DUKwCAu8tdENu5kquG/m43rlWDOYBcFv79Kux6iVXGOVTR+dg5a3EOKTi/wEv
	 zmUuEnV6EfMipUHx1Td4FBFWeiLvYM2T/sZp5OITpNMRelGmy01uVj4mJtwdE0ShJK4EU
	 agE9TyHsRPtMQOCMM3g9PU0a8YpEd1UXS/ybGD1u2JWluuoMNjECa3Gc/QQEjzrDRFf/w
	 uw8dkI7ZdMpeQGa+WlY6gPYSjr4OnYtCdRlfxCGbtC5kHV/C84LgPSg2kHAOKV8IisKi0
	 VLNr3gHM93/kiCjNAKminUise5jKYj98P5p+9tENVz77n405elit5RxANX+KFrtcJuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzqmxssb;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67527606A31A
	for <dwarves@vger.kernel.org>; Fri, 25 Dec 2026 18:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67527606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzqmxssb
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c5c43be287so1815064e87.2
        for <dwarves@vger.kernel.org>; Fri, 25 Dec 2026 10:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798222072; x=1798826872; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yfCMKULgzAz1X6u5uVt0e9h2xQHlGbELkGGnh5P7+o0=;
        b=mzqmxssbF25PAdWfW7/YrD0c0pgcn9pfY8oPep6mbQmlbj5yoz5e4/g+/ZJJdPK7N+
         61XVlSkp1KLNf6eTb+RLKdLaCLQP47blxULZtGwNmRZFPAp5y2+IDo6KZDjFPu1ki1aS
         pCRo34RKgTs+Ogeeq9Clws565uzK6nxT8HC/qZ81/9OLy66HPQK9wsibdd1nVUTGdT/W
         yhH74Si3ECpkE6OOSENka7pE2Az5KGVxwnZ1BBloHPak748ob5NfH1QiS75ABwikdcaj
         xXyasV8cJXgWemzkmwkx2rjDnWI6wEHD/EYHisrLtAxNHM4kf+TIHlahTMKqZi8LtB0E
         pa+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798222072; x=1798826872;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yfCMKULgzAz1X6u5uVt0e9h2xQHlGbELkGGnh5P7+o0=;
        b=L7HhvZNLR/r0Gic1TUmaYmpxvDyPqYmfeWg4RI3lMygm6V50bsdLYAyo/aY2bXl/r6
         bHaxdoWFwo8JXhmnoYq3YBwwWOJpvFchGi9zLweZTBpn3bxnTJP2hQ02X/o3wKPT2VWS
         VVx9CImioWYr17TP0Xr5KbTdQeluWri9qFJaDNTNMMwD11iGqgpjZvR4+Te27zmtxOyx
         QMCHJI12IQCsIs/1Pa2PHNAUVA9N8K1AGAUpJgRLQacu/9Fde3noduJoSOyki2ZZhLaO
         K9g8Em3nnuskOku5LFDfYHCzukjasRGmmeLDWEiseWkUISPbv0eWk+2r0tBQhHetO18T
         1/SQ==
X-Gm-Message-State: AB4q+uE1+69a15x+n7ovf43joPBNrhYSfJYuQ4NdzkQ0UO0U5s0mF5xO
	TDVV1yq8xL3WS+OBxW7QNEZzALs8uL5ZKVs6f5kRWPD/N2oXzUD8wBNGmAUSlZgKBWN2Ng==
X-Gm-Gg: AZFdTZdQ5FcPQ+DdZkp1sFB28Ft6cNVXn0JfbWm6rKEZ28H84pWhMuOlpkFjdIFy1nv
	uxZ4coWqxmvVnMZy4mCim+ZDJ6zSUBfBUqLQsgkZ178jgyZNFhWnCz4bccFAC1hOeb3ioL0xS8T
	T0Hrq2rBfrGhe+1u7Ur4JCM476lE27DoT/RT4UWzi0Eqz3aD9K06++F9KRqKS0gWRcT4CBvGTQf
	0WyyINmy8I9lTMwUw0cs/wSgDh/s3vuvWzksDM28DfE8g3PhN1PmnrodfWbU6nbeVx3JrsJNu5G
	wMxWByu7UqIiT9efkoGGLTjSKRq3zpGB/SX2eks3d1IySt9nB7Qh34pTxGvztIqkDSxNmalJJVA
	TC5kAaukW5o5CtRdAVjTPPjoMC5dunEtKatLK7Qy1v6yfpPIG5DjPM81UN4KnQjD+x6O5Li+XhE
	92RQfglQG4b8PqsY+Bae8uvLURaU0mqI6FcRYQe/mdANq3miTZXfEp/aDm/R0db9fAK6EyRzKMS
	vjY5/lNB3HyjyES4/vdTtHuybXIEf1kJ324kJImtmKYVL5uArJdcX5l5walukpJ1yORhcxjWYoU
	kfBeDBQUFbJxdkxQrXAFUeBzUlmYHVPSbCeVYQytTN2MmGeJ6Ou2tn510MWh3c7jwD40M4hQbP3
	BvAfq+WTRDVG0Biq6otfCr68UdHMrjnLnFoD39c2L9VHbEULB2GJK
X-Received: by 2002:a05:6512:350a:b0:5c1:5975:a6d0 with SMTP id 2adb3069b0e04-5c5a3d30d4dmr2849904e87.49.1798222072431;
        Fri, 25 Dec 2026 10:07:52 -0800 (PST)
Received: from localhost.localdomain ([144.31.74.242])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3e2csm5600331fa.29.2026.12.25.10.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:07:52 -0800 (PST)
From: Ichimoku Kageno <elmokinghamae259@gmail.com>
To: dwarves@vger.kernel.org
Cc: acme@kernel.org,
	almagui@kernel.org,
	Ichimoku Kageno <elmokinghamae259@gmail.com>
Subject: [PATCH 3/4] prefcnt: Resolve BTF function prototypes
Date: Fri, 25 Dec 2026 13:07:39 -0500
Message-ID: <20261225180740.20426-4-elmokinghamae259@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225180740.20426-1-elmokinghamae259@gmail.com>
References: <20261225180740.20426-1-elmokinghamae259@gmail.com>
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

For BTF functions (function->btf == 1), function->proto.tag.type points to
the BTF_KIND_FUNC_PROTO ftype holding the return type and parameter list,
while function->proto.parms itself is empty.

Resolve the underlying ftype when function->btf is set so prefcnt visits
both the return type and parameters of BTF functions, and iterate via
ftype__for_each_parameter().

Assisted-by: LLM
Signed-off-by: Ichimoku Kageno <elmokinghamae259@gmail.com>
---
 prefcnt.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/prefcnt.c b/prefcnt.c
index 37ca18f..4e33a0e 100644
--- a/prefcnt.c
+++ b/prefcnt.c
@@ -96,17 +96,27 @@ static void refcnt_lexblock(const struct lexblock *lexblock, const struct cu *cu
 
 static void refcnt_function(struct function *function, const struct cu *cu)
 {
+	struct ftype *proto = &function->proto;
 	struct parameter *parameter;
 
 	function->proto.tag.visited = 1;
 
 	if (function->proto.tag.type != 0) /* if not void */ {
 		struct tag *type = cu__type(cu, function->proto.tag.type);
-		if (type != NULL)
+		if (type != NULL) {
 			refcnt_tag(type, cu);
+			if (function->btf) {
+				proto = tag__ftype(type);
+				if (proto->tag.type != 0) {
+					struct tag *ret_type = cu__type(cu, proto->tag.type);
+					if (ret_type != NULL)
+						refcnt_tag(ret_type, cu);
+				}
+			}
+		}
 	}
 
-	list_for_each_entry(parameter, &function->proto.parms, tag.node)
+	ftype__for_each_parameter(proto, parameter)
 		refcnt_parameter(parameter, cu);
 
 	refcnt_lexblock(&function->lexblock, cu);
-- 
2.47.3

