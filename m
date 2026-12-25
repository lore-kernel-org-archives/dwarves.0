Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222072;
	b=AvBNdHL2HEoWndyJOXIGxNNDW6AVEbPjPrr/0kg2OJltMMv0QfyiOsMaZOr+Otf/3Sv9
	 tyvZZjOqa2DUl7/9jtOg+bMcTc5YuEP2lGwBW3TxH3gAvHdSbLxar1TIv5Bm4v4enIzJI
	 Owgj/tYqD96DJG+5jdZP2+WiSpyMGVWTYaP/82dRV6CqepuN/a9B0fi6Mq8kTeqv6zhVg
	 mdY+xE6o4RLPpDzGEtzh6f9F6RgeQGHkfcfLFYCoCrc/KjCS9hKI9PW5pJ18zWT/FRQgR
	 ULObtWS+RlCe4jkZ4icbDtXlExgBbfmsQZtAuJArdRFC0GKkCZBbIKgLMRVkewR+slg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=eZE/6SOmY3XnrEEPqbr7JH/7xF9rVVVCq59DztT/6Ns=;
	b=I/qX56/o8D/NzGptdOKiAeRa6nHFx8oEAjzNAEHGBeVwhQ+9fhtJRgTdkjdZ+gu+FG4V
	 WufJBDYUsrDkMXksDoQzlZIEhFNiMg/c35mDpMrEmHezoKEARGKlqsaccPHlNxUqlRId1
	 9eiDXuPxRLSOz+oBaCXbYyPBcuxxkI2EK6iC3ru9fSd/8kCS4rfT+wcXQUnlwA9LNrFku
	 MNnGMDYsAqVS3ycl9T/nOd7S/Y3ITThkHWH5ata08mdOTgZy/BteYCG1shMsCuDl+mSsK
	 igzcH9sVNUMuhV9djMBrJLuQoOWq2utVWZtafW4TqS9yKa+J1UpYzuVY+8lKHG6FUTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lzZmJgES;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 954DC606A31A
	for <dwarves@vger.kernel.org>; Fri, 25 Dec 2026 18:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 954DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lzZmJgES
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3afe9073bc3so35920221fa.0
        for <dwarves@vger.kernel.org>; Fri, 25 Dec 2026 10:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798222070; x=1798826870; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eZE/6SOmY3XnrEEPqbr7JH/7xF9rVVVCq59DztT/6Ns=;
        b=lzZmJgESrUhqN+XANN9YhdNBylHQCNyJi3DmLZK/tQOZ09Ob0rxENv3mB9U6j8+knN
         fEP+iX2q15ag1HS6GZP/dVZzpCRI8tsNkVbPIZtW3hxW0rTtaY0HJaEcLnJ54DWi03no
         Gt3N3qz9c0FxQIvqdhC773IVJ4OYnyP1v0POr+UNbvvT9GVuaONtPs4h5Zn+wjtUw336
         bXkmoWnE00yYtcqqgDvZDYwSm9OKpfQN/RGihlvqJKQvOdudtwIFjkmh8qaNZrkdX9Fa
         YNlVG3QY4MmyOare8vWIHIkV/GEmmJYmgdy/YWgQc22bacS8ZZI2fNrmFUw16wy2PH16
         z5xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798222070; x=1798826870;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eZE/6SOmY3XnrEEPqbr7JH/7xF9rVVVCq59DztT/6Ns=;
        b=G4mxe6DZnqN6PJk6wvV0VjsnDnkxwTjzgHD3j+3I3iQlkY6fdw456u6OQoWSqcKhoA
         11cydQUEGJy0PBkhqYh2ahTzadQtE0TxjxL4kt3KWc9P6CN4dFTUhqPoKAla8PUWm8sF
         9MWgr+PKtfkglDMaedA9pk0DisxGC+groEBNztNB4IQcCeKfdH4BeI8mo8MBWywhv3e5
         MMICx93O9mM45V4x43unTe94ob5rJpqiDXaVlFAgEjb5GBLYiZQyjXF0nJ3k15+n9vEX
         f4dVGO+cxD5UdlHezkCZc8zoMUe2VGKLgPLbuxhQ8Grdu2b9VwWkgHJcnKKnhVypCjkI
         AaLg==
X-Gm-Message-State: AB4q+uE7AvVGwIjIuydoBnpKQ2n3xXROAGAnIJ4piU2/5lXZri8DAjq7
	gdKfAIMjwLeK74YDFcpgHVDVSbe4szUna0FX/E/uEHv/1luY2k4wgxP1VxmUKx8yiPYhwg==
X-Gm-Gg: AZFdTZc0of5GvtOI8IxDDQAYOOCnuOxQsCWxwRRHUKpVMOcrvOTMpgmjc3KcbGXAOD5
	K6sY1qiS/zAwOetb174F3YAXsi7z/tlJSonKfkcOk5Agk/qQfJex04VX/ynb0wKMZvilE1AMfPv
	lRpw99a3Y5wA048OXu9QeI+yg1334n9PnHpJhOd9LJcC9JsUlGbf4+1HiIXE0BiTlxUwFn/b2sR
	qfuixkZaLf/JypCnT+wcFaMlZVsDVG4KlDg7wQn5lj9FhjkSkKjAVkCjaCedTJfHezOp3QVHOZs
	ykieuoqN6qZf6q71soa+40YLzj6EUOuYnbFAROq/8mQkzC/ifjQoPbqwDjyVadsP8eAlvFQjJUU
	Q82JpLkfRTuDnHWaWPkW9GRvfIFlfquiZjzD8LjkPqCRFIV4qyaVP4l36qnj+9CDBVkv5Pq3ZGl
	+Nr3ko5yJ79TmEx/3dM1DilxOIKE47iOvQHPQ2Smo6LamLt37O+nZXHJB/T7Z34v+U5cKwGIy3y
	6jaC2aeayIZsFaZf9vlw9tmvKRBFgz8DdGr62xf7qrBAn+6q8HBtherlE5D2Fl+DlaO7pZNRUWQ
	Xh+seJnrtbq1PGQS5iBUrJWidpbkXTEBQi6f1bK3pjNvwzbVUPjgNbC9IWij2M3+Ypg7hShI3b6
	L+0IPcH1NbWZ1ZCyCdst6fDrg2SSM91tUwbrGlcHMXq1240qMPTMv7AI=
X-Received: by 2002:a05:6512:124d:b0:5c5:6a11:3afd with SMTP id 2adb3069b0e04-5c5a4013bc7mr2889473e87.64.1798222069347;
        Fri, 25 Dec 2026 10:07:49 -0800 (PST)
Received: from localhost.localdomain ([144.31.74.242])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3e2csm5600331fa.29.2026.12.25.10.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:07:49 -0800 (PST)
From: Ichimoku Kageno <elmokinghamae259@gmail.com>
To: dwarves@vger.kernel.org
Cc: acme@kernel.org,
	almagui@kernel.org,
	Ichimoku Kageno <elmokinghamae259@gmail.com>
Subject: [PATCH 0/4] btf_loader, prefcnt: Fix BTF segfault and UBSan shift in alignment inference
Date: Fri, 25 Dec 2026 13:07:36 -0500
Message-ID: <20261225180740.20426-1-elmokinghamae259@gmail.com>
X-Mailer: git-send-email 2.47.3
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

While investigating Debian bug #1017440 (prefcnt segfaulting when invoked
without arguments, which falls back to loading /sys/kernel/btf/vmlinux),
ASan/UBSan exposed two bugs in btf_loader.c and missing BTF prototype
resolution in prefcnt.c:

1. create_new_function() leaves func->proto list heads zero-initialized,
   causing a NULL pointer dereference in prefcnt (and any caller walking
   func->proto.parms).
2. class__infer_alignment() underflows (byte_offset - smallest_offset) on
   unions and shared-unit bitfields, triggering a 32-bit signed shift UB.
3. prefcnt walks function->proto.parms directly instead of resolving the
   BTF_KIND_FUNC_PROTO ftype when function->btf is set.
4. Add a standalone BTF regression case to tests/prefcnt_coverage.sh.

Tested with AddressSanitizer and UndefinedBehaviorSanitizer against both
/sys/kernel/btf/vmlinux and tests/prefcnt_coverage.sh.

Ichimoku Kageno (4):
  btf_loader: Initialize proto list heads in create_new_function()
  btf_loader: Avoid unsigned underflow in class__infer_alignment()
  prefcnt: Resolve BTF function prototypes
  tests: Cover BTF loading in prefcnt_coverage.sh

 btf_loader.c              | 24 +++++++++++++-----------
 prefcnt.c                 | 14 ++++++++++++--
 tests/prefcnt_coverage.sh | 30 ++++++++++++++++++++++++++++++
 3 files changed, 55 insertions(+), 13 deletions(-)

-- 
2.47.3

