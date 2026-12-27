Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402140;
	b=pAcCrgJ8JR6dAVc5Oi132InJ3TZp4Fylg2gxP1PdPo+mtJ/OjR8sGkJ7LO87nNe9wcKs
	 BORfnvNWhQsPSC0ckmjsWRqZHTjs5Xaqmfyzv8HJlYYk90Ez33CtaKUniFTJgiw0je8+Z
	 sscxRAzspdx03e9FPNawHgDM/Th7J0i/sv+US8y8Z7I+bIZNIN7tg4+SQ6+eOrgLW/R7X
	 h6sgP8peOjnl0XNslLA8Zocqe5Ug8epdY5vCNwemWZrampdzl15QzaUEt23JAP2Nw0BgF
	 gw+EURJqMm5QeA9J6suT9XaMvMc/s6NGoNYgR3w0gWDtTXgSgWwrRhWLDfQ/4UNpeBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rJASz35I+vnrgyr5XgOmPFIngwPm9R5vqp0Fok4dLbI=;
	b=aX9K8OQrbc6nX7RJQchIlxsFApHphvJ3yg+tiMDKhyktda3pxTa6ADf+9I0FjfAwF06X
	 X84BWmY0en3Ov2qBSVReAFJxLgfeIhyjPiF1Fe0m2vJqFhwt/aCZHwCZ3e2sfsanFZXoG
	 j1nWosJ1spXD7vXH2oU5CTWiG/PexDCqsVwg9MN2y/XBVjX32j8nGHZZgOugPk7O67O7q
	 Lr0V2ED7fNJevq0lx3+GvPhINh4ex835WI55QuRYQ3+cgplBiNYhIBV/85qGu22+g85oD
	 +rUZlS9cAImZI2vDIH5l7En85ynWIlUbEzLyeXuKdOWdiQSgxl5XQV/P5YvFIXf2RGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="euyhJ/NG";
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A06606A31A
	for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 20:08:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A06606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=euyhJ/NG
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c5a63083acso3328640e87.1
        for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 12:08:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798402138; x=1799006938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJASz35I+vnrgyr5XgOmPFIngwPm9R5vqp0Fok4dLbI=;
        b=euyhJ/NGijFJishAR5d5W01dA/OWvXuyxvCmT1+Mv6IvJA8jNe4prx1WpBsAm2xDZ6
         GuIzDWklSjxBPBOsgevi37vYR0EPtLPtnNuUaAZEIurparECtsJUA1GW0TNXvQb54TGw
         Q8alJ45zZGxTdo6yyAc2MGkflnb/IEi3yIk8R7llSlor1Jxs/UPMUz7WSs0EEdz8AUL8
         iRNvGFVNfqI7tKrrvkw4TWLIkCT2Tx0VS7O/Q507AAG+yD+CwQLlZNRTIfKY5/zNJ7Co
         qPgBgaBAGBF2YAKQ09yrQPQGIJy9e41rk/WZgGvHMMtoHvOjl9vxqqOxLAVvhbpU9OAG
         o40g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402138; x=1799006938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJASz35I+vnrgyr5XgOmPFIngwPm9R5vqp0Fok4dLbI=;
        b=172KnUgnlYFDPRquI7LaI1HsIaOziJv02fRa2LRvQqhztggE6ed16/0PgG39AtZxzD
         cc68VcrRHWi3VXMpyG/wPXVjKQOZUmUS3RkiuaNbKEIgpmSBxhlZJMTQ8HyXcbAn3FLt
         FSx3M2QykNIVdXucomRWEuHXZ3g+EF/s88hQ7qk/6A8jc0ZiYZW/Nkm8HjqXMXPxo391
         S3n9oUvnuCt7C3bNLVozUEMvJqDTkYV5Vl7lMhmTSYrm4skJD5F974q2e41YgjtPsJ92
         YufRF3AoD6+aUxe0+56+815B88MSqcvYnzGyxg8iNApyEU9MiuZ9jZiPSXhNWAvn36fw
         ZyqQ==
X-Gm-Message-State: AB4q+uE7+ZJrhW1M/QbNzRbUzvjHXda6Z7cDfGCa8puiDJ4ECEh+j1yj
	z8uXw8WT/+M14xijChai8hmp9jFYZBX2Vw224WcZRsYNbjWDR4PMUnwMIT+VyZIa6Os=
X-Gm-Gg: AZFdTZf1wqTZRzTAuMykwt06SaC3f9iNDeWn/EbDohwcd5JMcr6DgDfX0Kfep8i9WBy
	hy7OseDNKR3dEzEB6BkfVrzf+eJAAnmmuzA3vbDTrZy6rNIXxWzmYu08tz+FdGJfcEMOeqbHvb6
	PTTXkZCfhGHqJASmRAQRpDBm/jhLAQfeUC6Ml3GwUdEQ5SmHjlhE5UaxWOEQSZAr3H+HsMJ8XdJ
	ss9UfXeZ2zb0JJTMhfB5DDEIcBFncAi3lRtNBycrCVin4+QcfU6KtG3txfvdsiYyYN28ql6DNKI
	B/Oi7OQgq8SZ8kaPayWBT+3aA22LUkaqcbMK5ruikyzRU1E4nccTfrthd/trjFax7WjbYddE1s4
	2IbNvGRwAkNsp1gfnG7CkhnAds35WUoaZoiCJmmRNwziZnkZfVTBfUQp7GJfjYFu0cICYpd1h3k
	KBOdtu4wsbaV9lURLw7Zw7DdqrvKZilF0A1pTK59i5ljAPDgE4QnPcIKS6zvFsGtQmItPmyKF6p
	YrHkf4RIDMMWz18t4txB7UFfcCCFYV5m4wpWFBtu5YGk6HBbJXqNTfuoyyVRbVLKH35Qcirnofe
	nIOnab4MLEkdy973yGwPlLvrGBVPRheX+iRjqnbiw2tcAfZJAxQdld9oRlua2Dtt1+A+j492tHi
	iHAdFR40Y3K6G+hv3zR+6DkuAco5HOKpnK6q6QWT9+Ta6oCkIVG6k
X-Received: by 2002:a05:6512:130f:b0:5c5:e000:25d with SMTP id 2adb3069b0e04-5c5e000037fmr1553873e87.27.1798402137985;
        Sun, 27 Dec 2026 12:08:57 -0800 (PST)
Received: from localhost.localdomain ([80.247.205.32])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5dd1325e0sm1603440e87.53.2026.12.27.12.08.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:08:57 -0800 (PST)
From: Ichimoku Kagenou <elmokinghamae259@gmail.com>
To: dwarves@vger.kernel.org
Cc: acme@kernel.org,
	almagui@kernel.org,
	linux@alanderk.com,
	Ichimoku Kagenou <elmokinghamae259@gmail.com>
Subject: [PATCH 4/6] dwarves: Skip empty base optimization for types with variant_parts
Date: Sun, 27 Dec 2026 15:08:32 -0500
Message-ID: <20261227200834.94025-5-elmokinghamae259@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261227200834.94025-1-elmokinghamae259@gmail.com>
References: <20261227200834.94025-1-elmokinghamae259@gmail.com>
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

In tag__size(), the C++ empty base optimization heuristic rewrites
type->size from 1 to 0 whenever nr_members == 0.  Rust enums carry
their variants inside DW_TAG_variant_part rather than direct
DW_TAG_member entries, so a 1-byte enum like TinyOpt has nr_members == 0
and pdwtags reports /* size: 0 */ after the closing brace even though
its DW_AT_byte_size is 1.

Guard the heuristic with list_empty(&type->variant_parts) so empty C++
classes keep their existing behavior while enums with variant parts
retain their real size.

Fixes: 33ba7232804a ("dwarves: handle the empty base optimization trick")
Signed-off-by: Ichimoku Kagenou <elmokinghamae259@gmail.com>
---
 dwarves.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/dwarves.c b/dwarves.c
index b8d7d2e..2e84333 100644
--- a/dwarves.c
+++ b/dwarves.c
@@ -1177,7 +1177,8 @@ size_t tag__size(const struct tag *tag, const struct cu *cu)
 		struct type *type = tag__type(tag);
 
 		/* empty base optimization trick */
-		if (type->size == 1 && type->nr_members == 0)
+		if (type->size == 1 && type->nr_members == 0 &&
+		    list_empty(&type->variant_parts))
 			size = 0;
 		else
 			size = tag__type(tag)->size;
-- 
2.47.3

