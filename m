Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402134;
	b=kzdvtBIA2341InGot5tXJxbea43P0P+QRX9IZLjUOLknRObhyc1BNBJnMiHW/JsjrRuu
	 Y7Zduav2URTSPqEdDNy79bXPWq2TBwgSZOLHli6Qiw/7u8Bwiw9RlCQjztr1O2LyC2uTl
	 hSYebLt8tED7GsLd+3jxXIpL9Vzf3pUo/lKwdu4Wq1nxov+eU00dX07yJKIWl7jovTUry
	 mQiq7B6wn5BsnB30Ks7UsaL5dAyX0nxNuASoCcyoh7IErsBc05lQvteSzxZAfsRuryoZx
	 cnkm5R3F7Uhx+sKnJnALMZCws8fyXDhS92B51oAME1BD2WKdbnIi06Xa30CsQ7C9nCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=asyZlupKfr84+bYnlkG+WsJfimRyCTgciGkFJAWsQtM=;
	b=44dftSqJq7nPD4j09HT3ELX6WLNwe9i0eugMVV/aZbff96MsbN50lLlG4Bxo+iGMl30P
	 qw5ABVjh3OhEe8szsfRSEsqx+Ac8UbFNQLUsEY1CE1tvoYLY4T9suOh1atsQoRABp2xBF
	 PCRlagrNL6slADdbI570ekK13RuB6wqeo3eLZbNDzr7sPLGQEdqwUKimdUDo7qNez1q7r
	 gD5bDxP3lC8reMrrfS9UPfuudd2WVWiG8/fJHBtdGnwpaYxokViT3SwGQdN49a+/uASRh
	 Yp8cOqq7I5GBcJxJDD6bI47/4ecdSOhYJ0HHWsC2CFuWWv5UDT5DyoRwZD68YD1FA9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDrhA8dI;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81240606A31A
	for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 20:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81240606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDrhA8dI
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c5aefeaf05so3435969e87.3
        for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 12:08:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798402133; x=1799006933; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=asyZlupKfr84+bYnlkG+WsJfimRyCTgciGkFJAWsQtM=;
        b=ZDrhA8dIuPsWJNey2L+AAlFEMaUULQttXGJFN+082U69k+sVV96NrhQJCIpCZ+y5U3
         rzewNFH3O4atkQ/HlzfGZ6PMknb3HxAzDs1UhPU4Xk4JOfpo2cQmBG7fK2RJcB95LYWY
         mIvSZw++dzPz7o+6YKg7i35K4knUiRJxYXA+it+EYYa9F6jaWtP8/b4xclb5fECqVUhJ
         xY3q90nxWNcnLE9VITYzTEvRCeUVE3z7pXgucEFTBZI/uzGQ7cKPqFquZC9aggx+8IIX
         Wxc53kcY2hY5v58oCqDQtHDEo7CGL4PQm6xaY/dLU9kKBy7kUqeE2fWK4sOT/mUHs4jk
         oI2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402133; x=1799006933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=asyZlupKfr84+bYnlkG+WsJfimRyCTgciGkFJAWsQtM=;
        b=sFyLZ11zYh6KcJDkUc6QclLKmM4+mLSfunoPhzIrsjthyfkz700ntnvAtOKz8GVXcn
         daml6nX8TR7fpBEjiVMj4fEAA3POjBcaNGTNsYMe4Eomxj3DHYXqd4O/jlew7I+jtYwW
         sNYnmqHbYjCrYPJ9eXlOk4RjKUxO3soZzT4HI2mzUPy5NqTtJLITO3hmYAH+aaQWPzyW
         qTYJyoj28jtiISN7ATogCwKQpx/9UOSci1r8y8tLY6EsZmphyEU8WoFKrzKkFyRPE6IQ
         e61JiGE3/vUXVl7cavUHTptPm4jW5g4aiHl4YWI4ItPUW5TyGtNs7rq47oaMrgj8Kmme
         6PUg==
X-Gm-Message-State: AB4q+uGtEVroUvQBgM1WGTwFSY2kd/tlUV6KzebTGNuZo0lGLo+/NNtI
	fOY3hDFnMgv2OuJuQh45LkAjEMb+kOfQpJC7T2EU6h04XmrsUcJdODwfpltIWwyU2cE=
X-Gm-Gg: AZFdTZfJ02djxw2yNjp3h+HRUMYzP8en32kqFYe7GQcUtP033Pkigj2XfA/6ufwbuuT
	MEZI+mz4oRgoDTaq2G9c2MsYid9FoZ7iki288YDx59J3Nzmg39TmuTqqQy38hy6QMulKQadTKc1
	cweB51IJJ7QQtMDj1AztPoGUahpM1saEPmWtw+ETHS9sExPBeB5nh1LCo+i/8qiF4NMl+WnUf1x
	U/1Xkk1e1uobsWHWo4r3Ay0YLHCdGHrQHJmLynRHwavn1yM2u5tZ1z4v2QagydzBJQ/UJkr/ZHu
	u075gFF1y07a+TadJUqYOxmkk61bWFqoNkO5eIOfrZCXVp/6HqtarAVbYpzsfAQQCNLuW3k55mH
	Js2+JFQgOi6xEwVOBrFqRHTxjKGMIQbyBANemH1vLbU9GefxTGkRyRCf9abf1WpliOUtZHpXE9e
	XQdj8eod2aADMOX882KRAvVEP4Az4BO7OQM703Bl37p+IIXQVNpXoFRfJLw5SHkArVphXKCkcn/
	mMQ9/R7rkx1uGtfj1M237Tz9SEVXyk3R2Si5sNEgMzyFwfVV0aMH97xiYyvMHi6uA3xxV2MdcqQ
	DZze8/v6bj29gOc93tCn1bQzyH2nUbS9Ygvk5AuCUU+ZWmv5KQDd4LAQ9lHKTO6NOTSiHz6PL3w
	RTJw9QUroxU79VqJ7I0mg48iBX15STV6IV+VXOwiTV98aLlKTwDEb
X-Received: by 2002:a05:6512:3042:b0:5c5:57f7:ca75 with SMTP id 2adb3069b0e04-5c5a3d2ca3bmr3563288e87.65.1798402132421;
        Sun, 27 Dec 2026 12:08:52 -0800 (PST)
Received: from localhost.localdomain ([80.247.205.32])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5dd1325e0sm1603440e87.53.2026.12.27.12.08.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:08:52 -0800 (PST)
From: Ichimoku Kagenou <elmokinghamae259@gmail.com>
To: dwarves@vger.kernel.org
Cc: acme@kernel.org,
	almagui@kernel.org,
	linux@alanderk.com,
	Ichimoku Kagenou <elmokinghamae259@gmail.com>
Subject: [PATCH 1/6] dwarf_loader: Read standard DW_AT_linkage_name in function__new()
Date: Sun, 27 Dec 2026 15:08:29 -0500
Message-ID: <20261227200834.94025-2-elmokinghamae259@gmail.com>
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

function__new() currently reads only the legacy DW_AT_MIPS_linkage_name
(0x2007) attribute and ignores the standard DWARF 4/5 DW_AT_linkage_name
(0x6e) attribute.  As a result, func->linkage_name stays NULL for Rust
and modern DWARF 4/5 C++ functions emitted with DW_AT_linkage_name, so
pfunct omits /* linkage=... */ and callers cannot distinguish identically
named functions across modules.

Check DW_AT_linkage_name first and fall back to DW_AT_MIPS_linkage_name.
Define DW_AT_linkage_name to 0x6e when missing from older headers.

Signed-off-by: Ichimoku Kagenou <elmokinghamae259@gmail.com>
---
 dwarf_loader.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/dwarf_loader.c b/dwarf_loader.c
index 10ab37a..ed4ab98 100644
--- a/dwarf_loader.c
+++ b/dwarf_loader.c
@@ -18,6 +18,10 @@
 #include <search.h>
 #include <stdio.h>
 #include <stdlib.h>
+
+#ifndef DW_AT_linkage_name
+#define DW_AT_linkage_name 0x6e
+#endif
 #include <string.h>
 #include <unistd.h>
 
@@ -2415,7 +2419,8 @@ static struct function *function__new(Dwarf_Die *die, struct cu *cu, struct conf
 		ftype__init(&func->proto, die, cu);
 		lexblock__init(&func->lexblock, cu, die);
 		func->name	      = attr_string(die, DW_AT_name, conf);
-		func->linkage_name    = attr_string(die, DW_AT_MIPS_linkage_name, conf);
+		func->linkage_name    = attr_string(die, DW_AT_linkage_name, conf) ?:
+					attr_string(die, DW_AT_MIPS_linkage_name, conf);
 		func->inlined	      = attr_numeric(die, DW_AT_inline);
 		func->declaration     = dwarf_hasattr(die, DW_AT_declaration);
 		func->external	      = dwarf_hasattr(die, DW_AT_external);
-- 
2.47.3

