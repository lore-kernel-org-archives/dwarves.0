Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222072;
	b=Qk9xvueXoORzZYXTXXPXkAUTsw4edUgeUMpZpIPzaiC8XrBKkBTjMiPMWF1QBVpL/Jcv
	 mCZwXvN3d1Ot9R5AE06T/BY48nriCoGgHHGzIiqIDEMfM2HhuYb2bIt8Y288AooqwN+fc
	 t+qlhAlV99jKpOdt1r3U0v/cfrd14eHPs4R0Zbf9gddMW6B30GfDb+suDIlFKIORHbs8y
	 YrmqmZqCJlGRF8apOxxLukXVbl2fodkXdVih7Ue0mvZm9/8U0uDm0eZYYUL87Ck8ZhJQ/
	 qFe3LsRyKzogTzhs+WxGP1oTdfSFtozgn3lXhgI2XUS/By1P9Fx7QSVFjZP3rbXhnlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5ZrCfkZsTNjuYrw15OAXmxbj1B45UMuEw+sTBd5SfIQ=;
	b=HzwvW1ki2z2mj0QfXY4y5e+R6kau7mS4J+eRg5HqBJ+9IXPef4LLUWRolxuCFIsnryjw
	 XK3TINDACLzrIgZlHzuBrVDiQmuIqb0DYrpIt9deTyvF8pIEfiNrPBDf6sWO/TkiVnmgN
	 VgZ08muNg7qBWvvV1Fq98D8s7zo1chxWpUfKT7ajzlPi4QUkXuveeV/j4IT1FDDrTqq++
	 s77ldTsYfsPNxlZF4s2CuZLhBHj+wg0U8QhUeGFJZHZkwevuvcZZ0lOFBJe88ySrZIfdW
	 jEY3Tnsb5bn5apkjdWyV1ji7judhyxaxIbU1YCfaT0Aw8++oj2KaMXxNHydaQaN8TBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HfJ4Hbvb;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CEDD606A31A
	for <dwarves@vger.kernel.org>; Fri, 25 Dec 2026 18:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CEDD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HfJ4Hbvb
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3c50f9a4c51so8885631fa.0
        for <dwarves@vger.kernel.org>; Fri, 25 Dec 2026 10:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798222070; x=1798826870; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ZrCfkZsTNjuYrw15OAXmxbj1B45UMuEw+sTBd5SfIQ=;
        b=HfJ4Hbvbg2Go0PR5x24qbL+kr0QC9LNI7qx8fsvf5Q3+KNe2nbNSe+KvltdUOeNaUl
         ttTYpqAQuDSB/VLm/WMZGBSZgJVLFZAhISFSJvS0htslZMI6YZ1FNTMk7+ELMnbY3bvM
         dE0Tp+5GBwt/DnD7vLriDe+HJ3Tgh45o1l8QEcjpIFP88Gu9I7jciZCH2UEL9TLzdNuY
         RadbCPBS4r+04Kw0lPJk2/X6rQi6FAmYp3HK/thhUjOivBWrGCpq3Ecm/oJu4gusKGQR
         rJAxEojsm+i+AuHfBKBbf0IKT/l+/HqnH4gloBOHUO0r2+eoqMH3i++PFWzOTEN3Aupo
         fOIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798222070; x=1798826870;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ZrCfkZsTNjuYrw15OAXmxbj1B45UMuEw+sTBd5SfIQ=;
        b=yYeeDHMQknV2z/xJM1KU4LVc3bgf2mAn2OANfGnadN9B4p1UERXndXqM070m8T6nCy
         BVZgfU+3eMRjvEQq6gGfcy/hVHDRjtY5569bvkjlyW4Te8ZRgtywYW5hex9U9CxmgZil
         1N4nPEpZlCY1W4vniLlocfnNYnSeybTjD9JEO/7FuJPYel/0YfQfNyDKL8ppCq4CVVZH
         vvSxWHF86DAarZSjtYOEV+s3sqU3zYploK4xvEAWLKHZ2PmaJ3lf08FqS+Ak/nqA4HjU
         lz2CK3RBYY1SQZ8ErwYMO3zjNS8yPM0onxRYfRn96CzDgg7+J5JHn/Vxmd4P/D9dxicU
         U61w==
X-Gm-Message-State: AB4q+uE2NKA55FKA2uhmKymCD/MWMXXFagVOU14Kffbb+ZU7caQAByIM
	CnyZLITsGIu2n/uO4HVfjHPVNCwTwd24Xe0oASv/Xj6LDIw72SnsOwLFS90wivt38lzY/g==
X-Gm-Gg: AZFdTZdiZnGBnrk9qR2OVJGTUAiUbn3lOY5zXIz/0x97KimTznV8FFyYP7UsjtV08Tz
	w1z/cPNuUHikj+f0Eq/DgIWsUPhGljaye5ymmkACFUaRe1H86sr0Sn8mvSNVYwKPoiFHpvP7+tt
	zm+xos2Qy+3FK4eceNoMI5pAEjEntqb6ahZyt0f03cLvmk0lAX3sURh/iNrVqIB6wkWTS+PY4vD
	AMZJbBscO+mEEFsiGJ6C/6+lxtMaEpVs70RZCMLB63+Z/dxn8Kdz+gqI4tE3UtUOs+5SWeqwtws
	EIO/EGYv0earEDKHQz2jHeaijlQtwrNXFIQz6DotS0WBokSJDEPlB5ELIThfPFGgPbkY2I24Ve1
	Kxo9XNCMRbz9+GYg0OsMknnwwr0CHok0ZCVNnIc/mr+X+BWsVRW5cEqPjl5VLIwdkWnUwsdv1RE
	zF5hJqz6YmAUE1DQmUW0T144VpD0kElm3PXnLF4aksjz5P6Orj/+210KcbQ+TQay9ChGgdrCyra
	PMCEZ0qq+2DRGpjckYbPo20HiADIwClRvQRh5liUfQh5pr4LQw7X29AGUrs8/WL4+kQULX461F2
	b/YmTZZEDbdZlVcX9LlRmO62c0MqJ3ijwgaT80wYKFQCkbXaeC7XppSER/bQBr9xK+rWd+kV+9C
	unvqI4QwpIM7+h2GY+ecnROgw2Xktl/Q/tNwz36DZOtmFpmJNxoUBQmSMv3HVFUoCWa/1HFnRFA
	==
X-Received: by 2002:a05:6512:692:b0:5c3:a4ef:df22 with SMTP id 2adb3069b0e04-5c5a401390emr3040786e87.57.1798222070219;
        Fri, 25 Dec 2026 10:07:50 -0800 (PST)
Received: from localhost.localdomain ([144.31.74.242])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3e2csm5600331fa.29.2026.12.25.10.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:07:50 -0800 (PST)
From: Ichimoku Kageno <elmokinghamae259@gmail.com>
To: dwarves@vger.kernel.org
Cc: acme@kernel.org,
	almagui@kernel.org,
	Ichimoku Kageno <elmokinghamae259@gmail.com>
Subject: [PATCH 1/4] btf_loader: Initialize proto list heads in create_new_function()
Date: Fri, 25 Dec 2026 13:07:37 -0500
Message-ID: <20261225180740.20426-2-elmokinghamae259@gmail.com>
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

create_new_function() allocates struct function with tag__alloc() (zeroed
memory) and initializes func->lexblock.tags, but leaves the list heads
inside func->proto uninitialized.

Any code walking func->proto.parms directly (such as prefcnt on BTF input
or function__delete() via ftype__delete()) dereferences a NULL next
pointer and segfaults.

Initialize func->proto.parms, template_type_params, and
template_value_params just like cu__load_ftype() does.

Link: https://bugs.debian.org/1017440
Assisted-by: LLM
Signed-off-by: Ichimoku Kageno <elmokinghamae259@gmail.com>
---
 btf_loader.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/btf_loader.c b/btf_loader.c
index 821a6d8..50cc56d 100644
--- a/btf_loader.c
+++ b/btf_loader.c
@@ -120,6 +120,9 @@ static int create_new_function(struct cu *cu, const struct btf_type *tp, uint32_
 	func->proto.tag.tag = DW_TAG_subprogram;
 	func->proto.tag.type = tp->type;
 	func->name = cu__btf_str(cu, tp->name_off);
+	INIT_LIST_HEAD(&func->proto.parms);
+	INIT_LIST_HEAD(&func->proto.template_type_params);
+	INIT_LIST_HEAD(&func->proto.template_value_params);
 	INIT_LIST_HEAD(&func->lexblock.tags);
 	cu__add_tag_with_id(cu, &func->proto.tag, id);
 
-- 
2.47.3

