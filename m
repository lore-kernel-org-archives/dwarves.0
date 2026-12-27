Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798388806;
	b=zb6kD9MqLwPt0W+8DG25aIjTR85GVLXMRThK4dL9JLZpY8rq/6x+wlmN0b9M3Qb2t1MY
	 dzwp9M7vtcrX1Ad75a33tbclpSu8un2qfBzhsZ0NmxCe1nfwWQK2Uv2p6x+bUlinycpwt
	 ii/YZucDsvpuHMos/9Dxl7R75koWYduB8vxrwBshFpSHBH0UuCm9EK3GjYcPIVI234+W6
	 piPIuHVNmP/tbJrHZvYVBaNducsnqM3nPPYoU42YCM7PgKNLw58xLmShR14lPls932nPU
	 Xo69IlCeeR5BzAaQx3v7mOqYLl/uepdDWvgzJ251qrIP9I+jB9BLe4QjXy45VZwFoMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798388806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=amITGe6DaBrdFiNVzrfG4KZ9WyCj6f6qozUGXqSpiHI=;
	b=zS8P/CH+Uk+5xL7sxelZXDzWT/KlSvbKeSBHNWt+GOvsRl6Kz8dI2CovXnQd+FxVTB+e
	 4r68rRCs5AP/rMy4bGKdMrRJpv699WnjsNpjPT5C1UIGcGARTmXMIEVEwZwwQqBLemogA
	 yuH0Q1Q5/pLk+c2ac3efq79u9Kml4IiTcPkEI8QecNFC8AEvuzCgJLhX/Jj2g+dyiErFN
	 oAaKlT4lmRpQTIeTzaS8gvbO70GQkqnC1tx889/vC70zCUV9AKjq4QF+zxfX4wCGfSEmM
	 wdCTBM0UFOBqchGBJun3cGKNOkdt4XC5Eq6Zz7BuPgu3hnlywr+CE+gPIgShzsDWVpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSx+RQyA;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0C2606A31A
	for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 16:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F0C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSx+RQyA
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3c3c5694da5so31324121fa.1
        for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 08:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798388805; x=1798993605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=amITGe6DaBrdFiNVzrfG4KZ9WyCj6f6qozUGXqSpiHI=;
        b=KSx+RQyAU3PvfQIX8CBuC0O80kCH5eKYBtYOi2mKV0RdcIgkuo8TfnojwEbsVXaxPC
         QUE1dQA8IO9tNjA6WIRRZnPQFQR/Xz3IFJAnUlj4UguCr557mmnOIBL9s6n7ugwNtA8G
         ACLb5rSotPyPacu3jlHjTXznpk5N0fsgF/EivTYah8j6Uh31gj6pYQWoSSh8x2hAX26j
         yHTmLahUABgWkHd7pD1m9YC+ajSebL+/qS8b+0ledL5St9uUSZRRO1zjtNXcCfDpPwAd
         tszFImJ52yubmJp0N+aNVlV+nHF8Mi2nvQFL/w65ldPDF8Y2uC0ddX+gFRhEwq16ZAcx
         JZng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798388805; x=1798993605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=amITGe6DaBrdFiNVzrfG4KZ9WyCj6f6qozUGXqSpiHI=;
        b=T30n307aiC8gvMJiEhZ4brttQIEAN3/LQFoKIxCcZTO+zCJQEgqIoOSqVv/OCc1y8v
         aQSGc7LVbFaWaEqkW/6R/AN0O/AIqS3zauckR48O6HTCsr83JH6xLZbh7qzC8YBSoEsn
         Fqk2bbHHhTUBWPzN3nBVfNI2ABONdKrzDrfvJ/43qf2RxfCCrMl0nImqDNo7LEetevfX
         /a3JsW2yhIrAO0PPGqdI/majfj1MEnB/1RMfoFCf4CN5jTA575mNNHzvys8UQ5ZUInLF
         5ZZQBzCpU2ArEAtDXDES0INBGtUUOX/3yQu1FMDphrqil3yXqxaUZMl5Ysg1EiNWaZrd
         C+HQ==
X-Gm-Message-State: AB4q+uG/Z4Q1BcrfH75Eth3/NA3yPKgr5EYELuYDs1gnYopzQjMCr7hB
	0GW58qLnFJo7EYh0B7PtSuCVY2QhwaM2UTjTNyFnW9jYMMV5gtMvnw4KtrwCe2vmuPA=
X-Gm-Gg: AZFdTZcEL7u0k+Qt7M48/AlANWYHwUZZ2Gfy7Ku/jH/DUyWC8oDiG4hgiUWIhfKazlm
	/ck67jLwbLXHjQYSe9ibLHBrW0rJs3ouEpF9xQE2J0rjt7NtQA9iZ3rk1UP7MPW/n5zf2uKrqLT
	s7xqGjG8252o4uNv6wy6kynxTdbplGHfQoJNAJwwl4cE73bG3m/5HC7Rzm2+5mPO+eIfZTcRKZO
	26oKzyaZY4EhequgXxmE7JOmYBamf20pZPTXqrxMKf8jRlM9/knqt0WxMkNxoLplCnJccsPxBVh
	YI+AJUxxgXvIgvXlr22wn6yqIVjZ5/DpR+f9Dm7N/bd20nfoZVZ7uxrXEjlD1L8w5SRBDO4P3hs
	x0XgeTeJEVofAlVM5gT82+lCCXZiHbmzolqT66DNDd6rAaq2DoH7is/N9N8KO1wQA36hvamwach
	OYw6SXP1+eF2ryJ7rEiJWTbC1HpahKkFIeRmTZE1xqdEUFbnWGrqJ9GH7shTNYarozrLT4Iln+k
	QrRV0ZSHPDRXgp4/QBt2b+3txUGbnKmp5MWkiweHdT5vHHrJncwJyU9y0OgqL07YlTaUnqrs60o
	JQbnTs7G7TotI3G2VaXjthl6/XP7xUW3iq+U9B9iZKpAuhwXU3PTasRf08EsXwYSU9jZfjLpsGt
	Trd5zcPDTlsokiKy41h5bpGc+DW5DarIEug34IHVWj/7cm9A5jrza
X-Received: by 2002:a2e:a812:0:b0:3b0:4272:9201 with SMTP id 38308e7fff4ca-3c25367f538mr46585591fa.7.1798388804315;
        Sun, 27 Dec 2026 08:26:44 -0800 (PST)
Received: from localhost.localdomain ([80.247.205.32])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bf722cbe44sm58848101fa.1.2026.12.27.08.26.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:26:44 -0800 (PST)
From: Ichimoku Kagenou <elmokinghamae259@gmail.com>
To: dwarves@vger.kernel.org
Cc: acme@kernel.org,
	almagui@kernel.org,
	Ichimoku Kagenou <elmokinghamae259@gmail.com>
Subject: [PATCH 1/4] dwarves: Guard tag__size() against non-type tags with type 0
Date: Sun, 27 Dec 2026 11:25:48 -0500
Message-ID: <20261227162552.35944-2-elmokinghamae259@gmail.com>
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

In tag__size(), falling through to the `tag->type == 0` branch casts
`tag` unconditionally via tag__type() and reads `type->size`.  When a
modifier tag such as DW_TAG_const_type/volatile/restrict/LLVM_annotation
has `tag->type == 0` (e.g. `const void` loaded from BTF by
create_new_tag(), which allocates only sizeof(struct tag)), this reads
past the end of the allocation.

Running `pdwtags -F btf /sys/kernel/btf/vmlinux` under AddressSanitizer
triggers a 4-byte heap-buffer-overflow read in tag__size() at
dwarves.c:1179 on a 32-byte struct tag allocated in create_new_tag()
(btf_loader.c:492):

  ERROR: AddressSanitizer: heap-buffer-overflow
  READ of size 4
    #0 tag__size dwarves.c:1179
    #1 emit_tag pdwtags.c:39
    #2 cu__emit_tags pdwtags.c:49
    #3 pdwtags_stealer pdwtags.c:96
    #4 cus__load_btf btf_loader.c:938

Return 0 if `tag->type == 0` and !tag__is_type(tag).

Fixes: c83a88bd771e ("[CLASSES]: Use only a struct tag to represent DW_TAG_{pointer,const}_type tags")
Signed-off-by: Ichimoku Kagenou <elmokinghamae259@gmail.com>
---
 dwarves.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/dwarves.c b/dwarves.c
index fe4f5e4..c7e2425 100644
--- a/dwarves.c
+++ b/dwarves.c
@@ -1173,7 +1173,12 @@ size_t tag__size(const struct tag *tag, const struct cu *cu)
 	}
 
 	if (tag->type == 0) { /* struct class: unions, structs */
-		struct type *type = tag__type(tag);
+		struct type *type;
+
+		if (!tag__is_type(tag))
+			return 0;
+
+		type = tag__type(tag);
 
 		/* empty base optimization trick */
 		if (type->size == 1 && type->nr_members == 0)
-- 
2.47.3

