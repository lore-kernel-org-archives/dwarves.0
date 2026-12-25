Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222075;
	b=j88WYrDmsoE4R2BPOWkKq11fg7VjW/+W/6PQQL25CbaeqXxY7BvEQGsVFS9D39dQWZPH
	 42AxAThlkJKV67KHGQdpS+a8hOolUQZGk2BZGVZruT+7dAWIBGRnKI7oSPx1V3NaEY4lD
	 4qbbNzGsRlT3oFSn19qN8W6APy3MACBcOJCZSbIeaTkFrvTDWrsWplandxnFc+GmUmjcm
	 aBte0eEazqXbl9J0TC4RXB6ezOylhz6RUEnw3Wmaxf3jOLnHJSEFur9cUf8O4S9NeECqu
	 S+O8H6sqVFYoAKxzvpCzuJIF801W3fd3VRTCqyZavw9MiShnpTCjbHtPf2p8RZefnLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1gCutGmx/8yJHaDhXtECpiyR8Od6GkFkXUlgqfbThiA=;
	b=LcN/gM/y6IfrOsM8WQq6Uhr6qlxd7PhcT+MffcLbmoYvf6PphkbvxpP7iJfmoUuDU4GA
	 LT4CfpG2PYP5idTw/Tw67q+vOZLYBxlU+Cu8DUNsaJ97ms1mML1N2MbE4acAeXeBC8Xzn
	 CuwRG4ntRDyC+ltaYbW9wvBViZRxCu352gh7hvqjKlk8e6Y3TMih2MwNUmExQRYH+NiWQ
	 geXWabz9tR+IeOHGV1KfXVWB1o/tlwKwh0tRgetS6iA/XLJ82z0YWfcSx491ESWACfnYu
	 J1CNugHTcLjg83P40mfyuDn06GSf6STIGa9eP85L3y3Jd5jn0g2yvB5Vhabbj0u/Ivg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LqtUP0mG;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57187606A31A
	for <dwarves@vger.kernel.org>; Fri, 25 Dec 2026 18:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57187606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LqtUP0mG
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3c4a50a7f89so17724761fa.2
        for <dwarves@vger.kernel.org>; Fri, 25 Dec 2026 10:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798222073; x=1798826873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1gCutGmx/8yJHaDhXtECpiyR8Od6GkFkXUlgqfbThiA=;
        b=LqtUP0mG3kmw5B8tzbHAXB/qQVHLYGcpA29rkBOTipyDB9m2g19MqtwB8pxOyGDAZa
         j8HPZQv3cYoaMFWyjcw8hHtAq8rCiozrf31qLq8uqlVY/lFU33D6iHlY1DmqPS0LKW0g
         fiRpyoUu1wrlgEAwZUF3RjtK/+bjJ5fJA/XNfY5v2AfZ/7eyaYihmlzQ1SOEaeT5V3Qv
         oZS4Loo3fJxhKkEAPdoa5zghHl8dglr7Lchm4CbjhfqueXzFab+owR/AJAYnCGQqaJG2
         CF7Df6poyujMqZxw5HMRwPLhYkW/TYlr2abMjRrvc6ZVa1hq3R4qr9dOZKOb0jO6v00T
         n/gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798222073; x=1798826873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1gCutGmx/8yJHaDhXtECpiyR8Od6GkFkXUlgqfbThiA=;
        b=UG7xfZg5lJsnmz9g9r2terD01NlrhDV1xg5QdFsZBVpp/qEjlbWYdlq4iv/2++OLRb
         b/vP8s1dAt34Cy581Vms87PlvFbsGAJ1pJld/w4DlFxV5daSYxtKMH2TUcXoR+D+IKYC
         Ha28xpLhiHv92mgKkK8uWEWCd6qq2GeX4zb6L+N5Tx4eChjpIR1PImsFdqD7+54ULQja
         g9/lwNmA1pWoUnr3pmJmxe7JL4pz4fOZ/4gdt1tUi/SRzT7gdmLR4W74e8WQ9FIvFbzK
         g4zSEj5tGkEOkQWqoAAgJz1ytZZc/sdGbKudGMq47heV5Ry2u98PX2kpSHdtE258lbhG
         tl9A==
X-Gm-Message-State: AB4q+uHdViyJ3YuEVnarKM3fpG8CHVeltX6C3d4g1Vyaqg6XS/qzIuiN
	t1d5CsTWXb9t/hHKGWl7BN4gmLKrx7PoZ73jrt1z9EaarXNBphJFJEcL0bEaJK8qUZ1V1g==
X-Gm-Gg: AZFdTZfI4pHK9SokMUhlJgc5hmvls0vua5TxZmQvI+J4jucVAvX7JTlcYzuk3EvTFb/
	pOnVrdNNr7wI+fFQdWSppMEuAPrGnFmFU6NiRFuhMkMkfziYAoyHFEp2F8UUvEGGXI5xPjP1KAu
	O20g6x61SjXXS2tmwAKjLNX5NGEtfln+IDBxH2Jw/7g2fsj0tEJJ6jIHCbFiq41S9u0dU9yiYd5
	NiGhHfGvzOOIDzzX1IV/Vuq1zwhtrFntmmZssRfJith9/Nxx6IT/1QibvYtpCBkIpxx7Rn4RHFv
	2rV9chOLC8yEMUkKmvr+fn68/S//it5xPoIKpMFC12DMgjQ3iKwbvHFSG9FV5Mb9EJA1zax4GAf
	CPe4vntY/fXcUO4Is0Hvxha0VR+vqXK3aDsd2dFAwA3kJviWijCMsaoo0n1ZZtSERFyIsmhVMoD
	stgujVS9qqskJEx46GFtMSwqmlJEboNi8gUxzY7TsqcrUt8GqY+wDm4G3Q3QLBmEyW10dkufhYL
	Iy44PAFr4UlVfQZIWdGpYkH/m4s7BCwRKdbUv7WGMeXziyCNQrxTyD8lporJ2XBkshLIXZ7yhBw
	tOI4R0wF9X4quj4I3EvGC5/lWmZIhABejPFIEX+NnbF72y9HsHtLXE7F0pU2B34rzkJpCqae2PK
	yt679dg8VMvWRa/b4YPTViuxAZWWb1kuHDZFGMWnlnC+bEAys/upu
X-Received: by 2002:a2e:be8a:0:b0:3c3:494e:4225 with SMTP id 38308e7fff4ca-3c3494ed806mr25140751fa.28.1798222073321;
        Fri, 25 Dec 2026 10:07:53 -0800 (PST)
Received: from localhost.localdomain ([144.31.74.242])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3e2csm5600331fa.29.2026.12.25.10.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:07:53 -0800 (PST)
From: Ichimoku Kageno <elmokinghamae259@gmail.com>
To: dwarves@vger.kernel.org
Cc: acme@kernel.org,
	almagui@kernel.org,
	Ichimoku Kageno <elmokinghamae259@gmail.com>
Subject: [PATCH 4/4] tests: Cover BTF loading in prefcnt_coverage.sh
Date: Fri, 25 Dec 2026 13:07:40 -0500
Message-ID: <20261225180740.20426-5-elmokinghamae259@gmail.com>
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

Add a standalone BTF test case to prefcnt_coverage.sh by encoding a small
object containing bitfields, a union, and a function via
'pahole --btf_encode_detached' and running prefcnt on the resulting BTF.

This exercises BTF function prototype handling in prefcnt as well as
btf_loader's create_new_function() and class__infer_alignment() without
requiring a host vmlinux.

Assisted-by: LLM
Signed-off-by: Ichimoku Kageno <elmokinghamae259@gmail.com>
---
 tests/prefcnt_coverage.sh | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/tests/prefcnt_coverage.sh b/tests/prefcnt_coverage.sh
index 9cfd03a..e771c86 100755
--- a/tests/prefcnt_coverage.sh
+++ b/tests/prefcnt_coverage.sh
@@ -94,4 +94,34 @@ if ! prefcnt "$obj2" > /dev/null 2>&1; then
 fi
 info_log "   prefcnt (unoptimized): ok"
 
+
+# Exercise BTF loading path (btf_loader + prefcnt function prototype resolution)
+if command -v pahole > /dev/null 2>&1; then
+	btf_src="$outdir/refcnt_btf.c"
+	btf_obj="$outdir/refcnt_btf.o"
+	btf_file="$outdir/refcnt.btf"
+
+	cat > "$btf_src" << 'BTF_EOF'
+struct bf { unsigned int a:1; unsigned int b:1; int c; };
+union u { long x; int y; };
+int use_btf(struct bf *p, union u *q) { return p->c + q->y; }
+BTF_EOF
+
+	if ! $CC -g -c -o "$btf_obj" "$btf_src" 2>/dev/null; then
+		error_log "FAIL: BTF test compilation failed"
+		test_fail
+	fi
+
+	if ! pahole --btf_encode_detached="$btf_file" "$btf_obj" 2>/dev/null; then
+		error_log "FAIL: BTF encoding failed"
+		test_fail
+	fi
+
+	if ! prefcnt "$btf_file" > /dev/null 2>&1; then
+		error_log "FAIL: prefcnt (BTF) exited non-zero"
+		test_fail
+	fi
+	info_log "   prefcnt (BTF): ok"
+fi
+
 test_pass
-- 
2.47.3

