Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402141;
	b=aofCV+06RP691QC0ls1Wf7+5eiRnxkcTfhzUBH7bEwOeS9UD7Jn3mrmZt4Whr1lxAWMc
	 pKvNmuLQvTl+t9Xwn2iNfGqfOTJc/u1e3Q6J5DH9Rnon4Ktb9wqFLm1ROevS9slKAJufE
	 gV6OkUq/sVQNGPBFBtyjDC9364JaiJBvY5qH+y6hu5rPRzuZrwcHDz61MGkL1j+4wOLGy
	 0mgR7zJfzourFCV7NFNlc+Ib6cNPMWZZETvVT3eyRwhJcWe+X9wl8TcyYEJrqO6zI4lkm
	 AzmMkoiNxBcIy+3NhZDSA2AMnghYb5yrOLPX/rwiOkvP5UY+9eZA2IzK39enmYKGmuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=98SRHcPLzWLg6xpmE3SBGeYSAbvIxC+m71VRCP/9WOo=;
	b=Z/8sUu69ECmcxk41t+VdCaUQAlJRL4vncyShlwEamuLECjM4dnDSrQMvEeOiqV/3fAcY
	 MZ4KQfx1urVHm7aSeOhvY0uNrLQ3uQMg0WKYbIMa81kP/r2gHTaWzoSJEDjqW8pM1CnD4
	 2Z/BvMPNU936HGdWq5btjcV0cfeCpV3Kl413pMUvNMaPKslaVg3HgRcTmMpd2qTAA3wBG
	 dByyBEU7QXgGY5V1/d0ge8CbWU5J73nG+FwZYkbUkGt3Cj6e6QfLmmzfYbTMVcTmLan5i
	 Frrn0jY+kbs2XEj6ZDx7b0U/WtqAUW8AgBM23eS9WFYjBHyy37Dy57Jel7xSk5WELrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GxipK6T/";
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD25606A31A
	for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 20:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BD25606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GxipK6T/
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c5cc57c6cfso2290617e87.2
        for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 12:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798402139; x=1799006939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=98SRHcPLzWLg6xpmE3SBGeYSAbvIxC+m71VRCP/9WOo=;
        b=GxipK6T/LyVwUmV6ZEYC3KA1C4y8oFkDjgLblrH1Fj7m9Sx+CEZGukynGS98+0mvx1
         GAKlWvlBCHCie7Kq6kClWqtvaI8W9hYU0UZK6y+n23xAGk2d4IKwVCCzA6kLX+fJVDD1
         fWG7aBQ6nGe9/zK0IZcqE5daYjHzts2NgFExbrjbtxnUOiqxKkiMhWmdwY65BTRSULYe
         IoD6VEffyN+owz+N16eGyErinH6MrGqA00asYjxoP3ewxgXMIk5cnHxbqGvt96hjj5s3
         CBPCH3dYglZm8/B6sNjTLoedWwrqFwbwv1A8Je+CfoJcUACJEkvH8QpRbKkohNhVPhNm
         WcVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402139; x=1799006939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=98SRHcPLzWLg6xpmE3SBGeYSAbvIxC+m71VRCP/9WOo=;
        b=VezVbNPb6OW6AjbLqLw3UC9aKnNgI6R0C/bq6XcD0J+EDVTvxnn00yEhdsWsCzeimn
         daJVmPrDHp8JnvP8eoCRWjaXgcy9fqKcR6Ka4fXwMFyMzS/LD/aZJbt+nJ661vaTutSS
         PYQrFV4TuJwcMu8Jepf0rMOpf9/LI4aSrvwjHKAPBxVZKtFiiEt0apNPD6msvmieOyK3
         pg4mPMKNH0qm8+9CQZ7jq2iXhXI4QEw2xdxC1nlSku/fDwqe1nyps3Te2CGWmY+Qh51q
         Nb6wztll4ZQ8WXlyr2SdEs/YIfyo9Lo9QEpo4FWuIbCgYLD1r9OL0+8uRF+LbONSXGrU
         FrcA==
X-Gm-Message-State: AB4q+uEs8gbNispdu3dq4ibx5K2sz2CLxd0BM+6Z76/+IqBsaUXLWjh9
	p/rEbUpdRR+G4ZPCujFriOFAhPKdRY63mP+8OKwwCV3s3vegy+sTXxHOzJF7pa+UZew=
X-Gm-Gg: AZFdTZcy6BpRiJjT9Z0ubmyCuJ4CFoNOTIT58ZZEpibXNWkGocWDUB27ld0TUYJwoR2
	7rAmrhTr/HwcpciWyIRqE3xso3smpK9/Agmc5pJmBPvlvB0XHKvBTew1Q4hmyoTMNKT5gHyRejm
	GUBKOmPro+sdscRmyyV0wDTVsF8XTFGNLFuvpUiR5YxDRRckHS4+z1A2BMwc77qjz2MIGxvIpdX
	6ZqPsC3OmGQFi+CA4S09H9MmTDDz7GiqhZmA/74mzt38twckryMAFzCTJpEwjvB5tq13co/B+yM
	4D1eD9aV0do8hX6E4UJxtKMAHMsdMZ6NbE+OgDWcUH2IyNq4h5ro5skoOfJyWClS5sosk2iFIuR
	ky4fR5vDqZs3grEYBLPZUZnqz6ID1Bgu04Y1hadRzDGEFu/5tt4A4RCwaETTnTuxCtRXVkf85s0
	FKregLxgzXqs5vFrgqzaA1XeAmmV1OSutzGlnoVHEL79HcDQxOfpjkZopX94qHEYCQ2twhsZvfj
	sne0Vl1AsI5GfoazqVJOWnHYibqBUZVSBXoX8pUMPnmMmxJi6e+ulc7K6w2PaShLjpmAtMJFiyZ
	azIG5C0up85RcbmnLzHSxDy5wMHWBU1QLIawsIif5k6Lve7E7pkeTddA4v6PzFMBB6WhrvJygAQ
	rFyEimcwHW8QisaSzgcbp5y7r/mTDFPB6XSAJPCySH32G2pNJdJyX
X-Received: by 2002:a05:6512:2507:b0:5c5:7edb:d52c with SMTP id 2adb3069b0e04-5c5a3cff723mr3373308e87.31.1798402139481;
        Sun, 27 Dec 2026 12:08:59 -0800 (PST)
Received: from localhost.localdomain ([80.247.205.32])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5dd1325e0sm1603440e87.53.2026.12.27.12.08.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:08:59 -0800 (PST)
From: Ichimoku Kagenou <elmokinghamae259@gmail.com>
To: dwarves@vger.kernel.org
Cc: acme@kernel.org,
	almagui@kernel.org,
	linux@alanderk.com,
	Ichimoku Kagenou <elmokinghamae259@gmail.com>
Subject: [PATCH 5/6] dwarves_fprintf: Enlarge stack buffers for long type names
Date: Sun, 27 Dec 2026 15:08:33 -0500
Message-ID: <20261227200834.94025-6-elmokinghamae259@gmail.com>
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

Long generic Rust and templated C++ type names get silently truncated in
128-byte (and 256-byte) formatting buffers in dwarves_fprintf.c.  For
example, pfunct truncates a nested generic parameter type at 127 bytes,
cutting off the closing '>' and pointer token.

Enlarge tmpbf, tbf, and both sbf buffers from 128 to 512 bytes, and
namebf/namebfptr from 256/258 to 512/514 bytes, matching the existing
512-byte bf buffers elsewhere in dwarves_fprintf.c.

Signed-off-by: Ichimoku Kagenou <elmokinghamae259@gmail.com>
---
 dwarves_fprintf.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/dwarves_fprintf.c b/dwarves_fprintf.c
index 7561507..60324fa 100644
--- a/dwarves_fprintf.c
+++ b/dwarves_fprintf.c
@@ -644,7 +644,7 @@ static const char *__tag__name(const struct tag *tag, const struct cu *cu,
 		if (type == NULL && tag->type != 0)
 			tag__id_not_found_snprintf(bf, len, tag->type);
 		else if (!tag__has_type_loop(tag, type, bf, len, NULL)) {
-			char tmpbf[128];
+			char tmpbf[512];
 			const char *prefix = "", *suffix = "",
 				   *type_str = __tag__name(type, cu, tmpbf,
 							   sizeof(tmpbf),
@@ -772,9 +772,9 @@ static size_t type__fprintf(struct tag *type, const struct cu *cu,
 			    const char *name, const struct conf_fprintf *conf,
 			    FILE *fp)
 {
-	char tbf[128];
-	char namebf[256];
-	char namebfptr[258];
+	char tbf[512];
+	char namebf[512];
+	char namebfptr[514];
 	struct type *ctype;
 	struct tag *type_expanded = NULL;
 	struct conf_fprintf tconf = {
@@ -1246,7 +1246,7 @@ size_t ftype__fprintf_parms(const struct ftype *ftype,
 {
 	struct parameter *pos;
 	int first_parm = 1;
-	char sbf[128];
+	char sbf[512];
 	struct tag *type;
 	const char *name, *stype;
 	size_t printed = fprintf(fp, "(");
@@ -1430,7 +1430,7 @@ size_t ftype__fprintf(const struct ftype *ftype, const struct cu *cu,
 		      const struct conf_fprintf *conf, FILE *fp)
 {
 	struct tag *type = cu__type(cu, ftype->tag.type);
-	char sbf[128];
+	char sbf[512];
 	const char *stype = tag__name(type, cu, sbf, sizeof(sbf), conf);
 	size_t printed = fprintf(fp, "%s%-*s %s%s%s%s",
 				 inlined ? "inline " : "",
-- 
2.47.3

