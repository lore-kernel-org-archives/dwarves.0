Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193589;
	b=V9wILzAw4PQlyWEf4dvRVdAeT/H4lVS+NDZQbsY0q6rD5bu2ykV7kmP3Pmon0aXP5tXo
	 OHQKBtfeXxbLTrx9b4Oc+SuZpobzcdV9WXNVQjBwtFQRnVOA+BDg+h1gPWuaAQLM/KQGA
	 QReKyuommFGS1NdMjnWe1+DTFoByuBIKxe77SKOGHai0mEO9may68z7DMEv9id9XLAV7I
	 vQpEiIKAb44Mw8cv+vm+ElE/5OL7Zga3tSN0Mkosq2bSFliqyPdv5O8P+6QnF2AOYwgsT
	 9O0aUsNL+UONPlzFPqz0gtFTujJlu7Q9bRx6MRv2t0r77U+rw8rTiw8WEMXmGPn1tzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193589;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zs/FSjASxSksjyCtt1qKmhjiytXxoOfRvkl8CLArTcE=;
	b=r8rkRkJNSkTFXmPkgOW5ggVEVJ0ySRRYc3lk+NLDJQjwnba4gnlX525La0Iknf03Ymw1
	 YFnPJ5dxptXAHyX6hv4/4hKvk3KX5ps5dB0cpE6jOqmifwCoHx71Nt8MaEsGXXiP6fOqP
	 P9lcq5G7+IuzzBFcxhHmhO2GxWRQeJxGBT3t86c5UWX21h2BgQTBjCTBxzBXOCwV2WzRD
	 pfemjLBboRy75zWhjd2bdopQtGeIv652YFBZ9G6Cs9vgi7K7SFRI/4HbwFrkQBYqmYzBE
	 aRDZ/dYfsufSMkouWWzsWambBCdxEDobHwnmOVvK8DzuSk/S53JwORLcerIu24+GcUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i/eoGP+d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 458D6606A31D
	for <dwarves@vger.kernel.org>; Sun, 13 Dec 2026 20:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/eoGP+d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F41581F01562;
	Sun, 13 Dec 2026 20:26:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193589;
	bh=zs/FSjASxSksjyCtt1qKmhjiytXxoOfRvkl8CLArTcE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i/eoGP+dAHzdvPzTWmpuOrhN9OGsDQkXQxDSSJ7QEKYQ6Bs1dIuccsIQBWwWJddHu
	 YyhMTVfdKsX7b7T4+hv1oK0hM5nkg4sNBiDM1/pBDfaj3+qM9XCBFn9sU3efZ4f2ix
	 OMq+1FGcNrOFNHAn9owhQ/FecaR7ohB0/YV5HaLEpFvdVoeFRh/fuyleoXDqug3EX+
	 MPcqBirlMDZEgz8yE8J0Ukc2cZWsuwxJjQztVx0akEo9o39l9J95oae0KiTVGQamE8
	 lSyyQjlS++wyUKWEen1WzDQNS/zDjS30HTl+7GESSaZm2aQ0hMpMNepftly+PpKWy3
	 m/W5Qo2HyIAeA==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Alan Maguire <alan.maguire@oracle.com>
Cc: Jiri Olsa <jolsa@kernel.org>,
	Clark Williams <williams@redhat.com>,
	dwarves@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v1 3/6] tests: Accept a stack parameter location
Date: Sun, 13 Dec 2026 17:26:07 -0300
Message-ID: <20261213202610.15140-4-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213202610.15140-1-acme@kernel.org>
References: <20261213202610.15140-1-acme@kernel.org>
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

The fallback check only takes a register number, which is what DWARF gives
for an x86_64 inline parameter.  Where the ABI passes the argument on the
stack, as i386 does, pfunct renders the same parameter as a frame-pointer
offset and the test fails:

  $ pfunct --inline_sites btf_inline.btf
  0 [.text +0] scale(int value [*(fbreg)], int factor [const 0x2])

Accept that form next to the register number.  Nothing else is let in: the
pattern still rejects anything that is neither.  The ELF-resolved check
below it needs no change, pfunct keeps the stack rendering there too.

Fixes: 5ed045f621a87e79 ("tests: Validate inline BTF encoding")
Cc: Alan Maguire <alan.maguire@oracle.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tests/btf_inline.sh | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/tests/btf_inline.sh b/tests/btf_inline.sh
index 51ea199e0a467c9f..0f93f0d164a871e7 100755
--- a/tests/btf_inline.sh
+++ b/tests/btf_inline.sh
@@ -113,9 +113,12 @@ if ! pfunct --all --format_path=btf "$btf" 2>/dev/null | grep -Fq "inline int co
 	test_fail
 fi
 
+# Without the ELF a parameter location is whatever DWARF says: a
+# register number on x86_64, a frame-pointer offset where the ABI
+# passes it on the stack, as i386 does here.
 if ! inline_sites=$(pfunct --inline_sites "$btf" 2>/dev/null) ||
-	   ! grep -Eq 'scale\(int value \[reg[0-9]+\], int factor \[const 0x2\]\)' <<<"$inline_sites"; then
-	error_log "pfunct did not render a fallback register name for an inline parameter"
+	   ! grep -Eq 'scale\(int value \[(reg[0-9]+|\*[(]fbreg(\+[0-9]+)?[)])\], int factor \[const 0x2\]\)' <<<"$inline_sites"; then
+	error_log "pfunct did not render a fallback location for an inline parameter"
 	test_fail
 fi
 
-- 
2.56.0

