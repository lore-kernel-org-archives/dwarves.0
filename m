Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222073;
	b=3zbxxyG9A9Mr+S63/aMmI5CSdOc8dH6vHz8/EW9PFnpML6akvahCg9/U9RqoZtQQ+aV1
	 eBRDbBzfV7SXWIldPYJRJfMRU/qtNkmQ9GC8thwfipLcTFPShXTdx5Ojn6sconiA/MzrU
	 QKjQhzoc9t5X9yRL+hoeXYYaI8FChELUboXndFCVW8mF2nbz+0Hj/Fil6FqDC1b5Z5UW9
	 kjokr1Oo1Zv+u2rm9uNWY4807RtP1RHYUSQr0AMHlpkQfZFMB6Khx1k516tQTbAChoh+1
	 /e3rlDs5tTKWdvyt3E9xOdlTljUcezYbuIXSw2BbasksaUcfQA/nISpf+ROPgQbg/YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0/Fv3nrjTq+tJkCDiyknNmRGp2yqTB2uhXMQXM45TxI=;
	b=sgKD0FAmacOrN8ka9IyToY4bgx7Q8XMDpgPSrX0dRkOoK0dl+AtJc3nqA3Dl3hw/5dG5
	 DgKomIlNu/5uAYcuyt7ySGn13qZOPQKYH4Km/9YdgXz3hG5hwE9l6upxQz8MEPc/nApTu
	 J7EQYIqx83qRrUeDVPAKe9on7o2IAQtXG+XMSTcxkfZxO3DO6C4rdZ/Tl2Z/ZR5m+o49B
	 wp8Mj6vGczsFQuyUBo754XqUZr5KrRT8kpnsOJVPbI4+NJ4Wi0LkhSe7ybX7F6CbLl392
	 doFTu7QAjXWmxif/V3yo3B3j/T67MXQ26j2PxeWqCQA3RmXybrq2NaPUVceqO+/TNmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h9+k2okR;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265EF606A31A
	for <dwarves@vger.kernel.org>; Fri, 25 Dec 2026 18:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 265EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h9+k2okR
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3bec8902627so35160901fa.1
        for <dwarves@vger.kernel.org>; Fri, 25 Dec 2026 10:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798222071; x=1798826871; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0/Fv3nrjTq+tJkCDiyknNmRGp2yqTB2uhXMQXM45TxI=;
        b=h9+k2okRfP5gpIG8DSvUkE4ZCqLAToZYJ6e1Lyf0CY0Q3DFxNBdwBpENO1QKM0DWOA
         5Ika+yz+UcMrHIWdZ7pukkpmLSuyQjSsa9vQpSvXIHUYpm9YjY7Hu7n4m5E+ZVlSELLY
         5WCFulWeKTsTSYUkbHRUcgguQwIY9HQbm0usTX9Y4DTSEoayyoNlq25Ntas745wJYsHj
         k3WqwGkQ2Oacr8eEzZizzI2O9p9+LpZC1LRehwixI+avCY5fZgDl5B0Q6RHHwBpWME5B
         SHJvo9FDE03FuPypEgw3Tnj6gPmWu74UG5PAo6u30FPJ20QltP+Qu2AY05I6aSccr1bd
         73/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798222071; x=1798826871;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0/Fv3nrjTq+tJkCDiyknNmRGp2yqTB2uhXMQXM45TxI=;
        b=iSTQAqWIgcBrSY4L0FO/1AmR/ImJys2uZAQAmccb3XBLgbKIioV89AMg2X8OEu9NFF
         TpOY3bzTQUYKuFUyRwuPEgdz3ddhW+I0anIAqUDM4FC0hc+9dypMerAnd7MAcfv26s1Q
         LhlFslC5m66wy+vG6AjcO42+EpQum2VylERvy6+SqEWfApEcc7OYeBO9wdFsoUbL5fuG
         AviO3PzIPcaeJbSn262XwALEG5DZWYEcU3eMVmAFoTJHG4bNBnQsN8+qIxFnxManuWUD
         2bnCNh3ypuf0dge0xup13UF+cAogjTzC9n4nhIe9Z+T4WOXheu1tkqEkGpJ8k1Y9cauw
         PPOw==
X-Gm-Message-State: AB4q+uG1ThwYH1A3+c2uopTNGQg9Hw07E1obhIlQeAS1W0uDHBmgJ/kf
	5qReX9VUlv7qPi8Xinvo/4DKNGxJNuI+7Ye6Rx4In+ArYQk/qTOpTAmI9Da6jTncdRImug==
X-Gm-Gg: AZFdTZfeB+CGoCqsjmmDGIZVgAyao9RBQy0fuZa4D1NjdEoct7IQKlnP2dS5ceIoTvr
	c0M/4TzhFP5ar8b+h9oPIftNX/c/+o8mJZTGFDySzTdz6UR0Pmxfl9xerJAnbUwHX5KlpWQLXtA
	df9ttOYwMmDXDnObYvdgxh0b1RJT/VR3vgrdL1lFn+33DF9tC5kJhfeewhTX2nnEkh76oMuKLML
	0GV0dFKP9n9jFLrPWIZx5MFaktxUdzFWQa87sz7lhTYbuuNeIy+W7e74Yrs650GdSSKlqXIXUZE
	kftvr0X9cG8TuuXBxLnIddfjocW6Mjfhb04LX017ySKZ8ISRj5+F9dTi2skLXbNMYDlxsID2Qzw
	3mW2e96ESWuvQZRNV0S9Laczu5ocUzdd81NKFpQ1IW7t1WChA8IT9wv41w4VrRKjVy+mgisaPbT
	zdHhA7Dd4Cj7Kpswrt50lpBL0gLjWHFFSDTEKVyNEQPf9ViVakifqizo52FaM/FRQcRs7qwZheV
	Yy2obuoy1cMO+ldmpdXEp+CUf/zSpUFrC2TxxYiNPR525pCuGtEVdHW+UlfMJknVdpgk0cOP1Ag
	1lc3MHLo0iV9SNXbmzXhqQQ6QKeh6x2zIrPmQC5hAG45ZpTzkNDC8Z/e05ECYAKovDBLGcunWJd
	XzAjlIVWFlvhoxIIJtRjgQecJvrl5ZZ23lMI4zgKAXd9W3C6rIvbO
X-Received: by 2002:a05:6512:158b:b0:5c1:57c4:a756 with SMTP id 2adb3069b0e04-5c5a3ae5954mr2562505e87.9.1798222071113;
        Fri, 25 Dec 2026 10:07:51 -0800 (PST)
Received: from localhost.localdomain ([144.31.74.242])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3e2csm5600331fa.29.2026.12.25.10.07.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:07:50 -0800 (PST)
From: Ichimoku Kageno <elmokinghamae259@gmail.com>
To: dwarves@vger.kernel.org
Cc: acme@kernel.org,
	almagui@kernel.org,
	Ichimoku Kageno <elmokinghamae259@gmail.com>
Subject: [PATCH 2/4] btf_loader: Avoid unsigned underflow in class__infer_alignment()
Date: Fri, 25 Dec 2026 13:07:38 -0500
Message-ID: <20261225180740.20426-3-elmokinghamae259@gmail.com>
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

class__fixup_btf_bitfields() calls class__infer_alignment() for unions and
consecutive bitfields sharing the same storage unit, where byte_offset can
be smaller than smallest_offset.

In that case uint32_t offset_delta = byte_offset - smallest_offset wraps
around to a value with the MSB set, causing __builtin_clz(offset_delta) to
return 0 and shifting signed 1 left by 32 bits (undefined behavior caught
by UBSan on /sys/kernel/btf/vmlinux).

Only compute offset_delta when byte_offset is strictly greater than
smallest_offset, use an unsigned 1U shift, and guard the shift count.

Assisted-by: LLM
Signed-off-by: Ichimoku Kageno <elmokinghamae259@gmail.com>
---
 btf_loader.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/btf_loader.c b/btf_loader.c
index 50cc56d..a383014 100644
--- a/btf_loader.c
+++ b/btf_loader.c
@@ -768,18 +768,17 @@ static uint32_t class__infer_alignment(const struct conf_load *conf,
 {
 	uint16_t cacheline_size = conf->conf_fprintf->cacheline_size;
 	uint32_t alignment = 0;
-	uint32_t offset_delta = byte_offset - smallest_offset;
 
-	if (offset_delta) {
-		if (byte_offset % 2 == 0) {
-			/* Find the power of 2 immediately higher than
-			 * offset_delta
-			 */
-			alignment = 1 << (8 * sizeof(offset_delta) -
-					      __builtin_clz(offset_delta));
-		} else {
-			alignment = 0;
-		}
+	if (byte_offset > smallest_offset && byte_offset % 2 == 0) {
+		uint32_t offset_delta = byte_offset - smallest_offset;
+		unsigned int shift = 8 * sizeof(offset_delta) -
+				     __builtin_clz(offset_delta);
+
+		/* Find the power of 2 immediately higher than
+		 * offset_delta
+		 */
+		if (shift < 8 * sizeof(alignment))
+			alignment = 1U << shift;
 	}
 
 	/* Natural alignment, nothing to do */
-- 
2.47.3

