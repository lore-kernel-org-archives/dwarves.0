Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798388808;
	b=P2ASEYft1a8Hp71DiZ6dbfCm+GiWMsBQj2X7Jks7rAiQd02npOI6fXApKg6gbsjoXGr2
	 Z08ljrFXI2zeQkGWkn0fQJi0WF+5xEspxYQGJoblyFY+7spvsFlxTw+95WqDGTlDoS7Fb
	 8hUPWtY43QtzNdGRbqfbnluZEzUUsAibFTsPxWFtku2vdTpy4b5BVvkgUVdCN2Mak9a0Q
	 0okAZiolj1UGPz1ugA+P+MznQWiNs4DnxEVkWN79VmyFq0zzx1zrbzLgLF4bY6S9hf2vL
	 WGEzOyQcMIW40sMFXYa/PxmSkzpt3kYbk1gKpybaqgotx7tRc91HRPIcKPefljkGJQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798388808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nEGfqDzMjdvsWzfycKPfAbtJqlGIvP7v4jGIVgHLBSo=;
	b=zWzZ3D39rGB2KOGtrFaGZCDNQzn+KjQJu40PO1+D69dzcStmGyvRIPscRSP2yjKRtFVO
	 1geN5TpR4zPPkAxj3UWNKoOp9xiAy8vA+ijH04YLBD3XW76+M8nJarZY/66vpBqg22Xhu
	 ko7gjoh49Utx0IJxAcA3AvSCbppJVLDqN/L2MoowMkNB3uGCbCVlun45sA7hx5kKwJJ2V
	 pUKDDh7vAZ8IacqRkEA7W5EOGv+lLsWg2lmn4SVqPsFBFYWL+7ZdGpU1UAIcrK6m7FwFl
	 dLZl34jKjNAlFbVCrQZOfme5iW0Ra5SMmMvURRTnaSckEirVjjit7NgotZluJqANuEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvzruDj8;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12CA1606A31A
	for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 16:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12CA1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvzruDj8
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3c052d47e9aso40184191fa.0
        for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 08:26:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798388806; x=1798993606; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nEGfqDzMjdvsWzfycKPfAbtJqlGIvP7v4jGIVgHLBSo=;
        b=wvzruDj8wjtyJY9iRF+5rSkUJZiWxiaaZInyaxkwsVe+6RkF8wnqch+z+ioL+k4i75
         t8bSG45UA8VfxryXNigr1R2zx9FfIrzx0dgInDp/l8eY979MjylycZJpzj7MS++rTzSo
         iBT2IKG/5zMCXpXQ3TNXstaRaHpu3vE5+skGnQq98sM8N0Y0RDVsjFhvB3rFCuFalXrn
         BxWQFUPv5HMaclEYHdkYT/LF5rMd4ISCUwsbDnaz25Ee/wklQnk8jWGO4ZksKkflNnsv
         XgjTr3YM4obHyN1/sxMGqI1Pp47dSTItMXkQ6fGOsg/+Y5s8wjrmE+BcgW89vxSZNPSm
         ThQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798388806; x=1798993606;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nEGfqDzMjdvsWzfycKPfAbtJqlGIvP7v4jGIVgHLBSo=;
        b=boSHVhNKGRLvXSfCWdKANSJWx1SkXA6/O+/kbOh1zKAiY8lzX1fZM0oxsEoO9I6JAd
         /Piq8CcsCoEgD3ZjjzVNLf98ei7aOvV62MVQUlmd17yZw5efe+N8kJ7/CfE5hmtYwLbT
         ZBMd5qWx1iZ+/+MynhiyGkiJwigz9Wjo3POSw81wijFp3ryytpFPZJqea9LEax8APVwT
         4JUU4vuse4K5irwWtdLwx288X6UWQxeLzedeHIlTJWzVDdAyH8PYOJ5P74lougRLUvYc
         Qa2xJXW+41F4am1rOVgIfOs0+vqg6etSBytoKWmkt7wXDzIwwQ7GNZSc3ElhkzLyFIge
         fC6Q==
X-Gm-Message-State: AB4q+uEfh/KXZwMlkZuv2SAQAvPWiqH91XHKZ0h9sdPkbU2hfeeXqJnv
	CSNxnuGejoE1dp8BsOdI7Hc7xSH+UYTjs+bH/fwfgVDvAQSfXqbagVz7ZEE2Yd+FALQ=
X-Gm-Gg: AZFdTZf+U23PxNrA8js/pehTF/RoM9Df7ERVTXIg60yWQOmYGKNG3TMgNzGz1rnKOGQ
	wF5x4e/Q0oz5Df5D9iB+iig7CCJEcz/4ELMTEUdUnZsG9+0XVVFDehGkYecJWGmwKshrmlinlHH
	mAETnj9ghfJ+vliEUUtuy9akVpFhYdj488njw4klsxBf8nkOtQ5mTluWszjisY0fQIzT9gYkgu9
	vX3clmtnLopJWcBHgp4lAM/9a9Doz1Djljbwgjc3hRWkjDPuUyn7UcfGm3drusy0MDgtZ8BmgKA
	P9RZUvoucxfVR1VZbX0+npMJqz749ejCb6fXO7bwLHsEnzZl8uGnqTfxvs6d4u8fhGsJS9XFIBx
	QafkWcEz8wvdTAw895j5rzzrBDty2FoMExXW+BxUeFcJ5fe4BaPb5YS1RbtBNeK7LRVA3nv62qB
	nb4K7Uj1kJby8eq9c6EX7nY4bHgePeGnPcdOowjULD9wJ+pYYnfzCl8g3I7/PNM5HpVwfEO/Suw
	xEk7UYJdH8cz+l8jfNjUttFTcs+IDcHy2y/V2Q5PZ70ksqVS69MJF1DIyOOyIwwuGsfUqM2km90
	yS4UG/rzenxC4Ahx/ul7LBcLlt9qjjzfpuhczPYgvjqJzjs3DfLtE5SSlr1XKu+CIc997KIdGJo
	tAWwG9RbXZiqjeWAtgqZUB22w2x6CO6UzO24ojy4BwZ7Y7Zk3s4jr
X-Received: by 2002:a05:651c:1543:b0:3be:2cd8:1d45 with SMTP id 38308e7fff4ca-3c25367e77bmr38694811fa.9.1798388805972;
        Sun, 27 Dec 2026 08:26:45 -0800 (PST)
Received: from localhost.localdomain ([80.247.205.32])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bf722cbe44sm58848101fa.1.2026.12.27.08.26.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:26:45 -0800 (PST)
From: Ichimoku Kagenou <elmokinghamae259@gmail.com>
To: dwarves@vger.kernel.org
Cc: acme@kernel.org,
	almagui@kernel.org,
	Ichimoku Kagenou <elmokinghamae259@gmail.com>
Subject: [PATCH 2/4] btf_loader: Restore decl tag lookup for non-function types
Date: Sun, 27 Dec 2026 11:25:49 -0500
Message-ID: <20261227162552.35944-3-elmokinghamae259@gmail.com>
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

Commit 1e392004663d removed the `if (tag == NULL)` check before
`tag = cu__function(cu, tp->type)`, unconditionally overwriting the
result of cu__type(cu, tp->type).  Since cu__tag() searches only
tags_table and not types_table, BTF_KIND_DECL_TAG entries targeting
non-function types were dropped with "unknown BTF id" warnings.

Look up the function first.  When the target is not a function, fall
back to cu__type() and then cu__tag().  If a non-function decl tag has
component_idx >= 0, emit an explicit warning instead of attaching a
member-level tag to the enclosing type, since non-function member
decl tag attachment is not yet handled here.

This restores recording `component_idx < 0` decl tags on
tag->attributes for non-function types; pretty-printing attributes for
structs/unions/typedefs is left unchanged.

Fixes: 1e392004663d ("btf_loader: Handle decl tag component_idx for parameters")
Signed-off-by: Ichimoku Kagenou <elmokinghamae259@gmail.com>
---
 btf_loader.c | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/btf_loader.c b/btf_loader.c
index 821a6d8..837aa30 100644
--- a/btf_loader.c
+++ b/btf_loader.c
@@ -562,22 +562,29 @@ static struct tag *function__parameter(const struct function *func, struct cu *c
 static int process_decl_tag(struct cu *cu, const struct btf_type *tp)
 {
 	int component_idx = btf_decl_tag(tp)->component_idx;
-	struct tag *tag = cu__type(cu, tp->type);
+	struct tag *tag = cu__function(cu, tp->type);
 	struct attributes *tmp;
 
-	tag = cu__function(cu, tp->type);
-	if (component_idx >= 0 && tag != NULL) {
-		tag = function__parameter(tag__function(tag), cu, component_idx);
-		if (tag == NULL) {
-			fprintf(stderr, "WARNING: BTF_KIND_DECL_TAG for unknown parameter %d in BTF id %d\n",
+	if (tag != NULL) {
+		if (component_idx >= 0) {
+			tag = function__parameter(tag__function(tag), cu, component_idx);
+			if (tag == NULL) {
+				fprintf(stderr, "WARNING: BTF_KIND_DECL_TAG for unknown parameter %d in BTF id %d\n",
+					component_idx, tp->type);
+				return 0;
+			}
+		}
+	} else {
+		tag = cu__type(cu, tp->type);
+		if (tag == NULL)
+			tag = cu__tag(cu, tp->type);
+		if (tag != NULL && component_idx >= 0) {
+			fprintf(stderr, "WARNING: BTF_KIND_DECL_TAG with component_idx %d for non-function BTF id %d is unsupported\n",
 				component_idx, tp->type);
 			return 0;
 		}
 	}
 
-	if (tag == NULL)
-		tag = cu__tag(cu, tp->type);
-
 	if (tag == NULL) {
 		fprintf(stderr, "WARNING: BTF_KIND_DECL_TAG for unknown BTF id %d\n", tp->type);
 		return 0;
-- 
2.47.3

