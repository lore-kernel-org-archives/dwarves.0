Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027519;
	b=V9hIxpcyEqRUyJfR6vB6pBppnGdw5TD9sD5ZnOy+jCvLCCsT7oVRU2Z9yQpPjV66fG+k
	 UboS+fQRcoXpl99seRijQ6t57csfcvPyAQ6IT+5GlRdZmzNQKmDfAG1o6BewLCR6eVVm7
	 Rb0I0Ki02NdThMbgpdZcEenb3dKF8h3e+SBkwLfcTWueVuacTAbOaCGJHkzE1X1pgj7xr
	 0VZ5PWskDpGxa0luhwfp/WdNL1SncgmaMrfI8PvuZA+RtEKLoKYYy93XvJ0yP60z1kYCq
	 UxEpGv1HPnQtA3PqXepvFcUTfx8WHZkN0V6q334hzWCaHHrINmvQScRaen9CkNqp6Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027519;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M2YRLave35vJW3lhTcChyuU5kQ+gIBip6ynpL9i9Qzk=;
	b=Xo2PgbnvKCIzzA5A055OiNVypUZn1sX7/+ayIlbG49ouYLgev9rjAPLHV2soi0lpJ3qB
	 CURFuGXiGAqcZWEVgsuSNgIvH3J/YOjOKheLGTsbE4BY6QoaajmVuIN/MsbmYRlRF6QDk
	 IamZUutEZS1M18sseckVjZjOvowN2jNT9mOulp4vWXnsc58lEx6kdyx81kQtyfTB94Cls
	 qenxp2YywLXK/x4zxjU24keH1gs54YWMtQC1nSXqvTRgqgncORQ8iWWNLlBOTndU6vany
	 YetjYffxjAo6sGef4GAxmjFxFu5NezKJzAU0dICl9PoFcazXOSq9+dFhULYgj/mQogA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkTmZ6Al;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D90606A338
	for <dwarves@vger.kernel.org>; Wed, 23 Dec 2026 12:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkTmZ6Al
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCDFF1F000DA;
	Wed, 23 Dec 2026 12:05:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027519;
	bh=M2YRLave35vJW3lhTcChyuU5kQ+gIBip6ynpL9i9Qzk=;
	h=From:To:Cc:Subject:Date;
	b=fkTmZ6AlxnG51YpRSdKTsqWUoPI9qzhRtHKGmKfCJfjosHnR2USi5zcOoNr/Rs1wQ
	 oMEo1J/q4fq9GLcY835pL5S12qGybIVFrcgWkjsTxGff+tLFfV8a2gLY0qIPGNsX3k
	 RkJr2bfwoGk/5dUIfxdaT7fKrXIIp1OxLmPCdFsKabuCquDcjbdXsOjJ1Gx11P8CPE
	 J/Dx4CMBA7nYZPfTs0+3oDuSM2aDiTER8N6ITpZAAnETg/6t39N198O59BJynvgmLU
	 P4ctels6YCXjeZvnqCeMV5AAaC9/Oo8VSeuzUY+wHESF1cq17t0FdpxtZx1XjdV/xA
	 f4eFTH0KOEccQ==
From: Alan Maguire <almagui@kernel.org>
To: acme@kernel.org
Cc: ast@kernel.org,
	andrii@kernel.org,
	jolsa@kernel.org,
	dwarves@vger.kernel.org,
	Alan Maguire <almagui@kernel.org>
Subject: [PATCH dwarves] pahole: Sync with libbpf mainline
Date: Wed, 23 Dec 2026 12:05:16 +0000
Message-ID: <20261223120516.1981306-1-almagui@kernel.org>
X-Mailer: git-send-email 2.56.0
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

Sync with libbpf commit 0a49968aa1bb ("Makefile: hide libbpf internals
in the static library too") [1].

Among other changes since the last sync, this pulls in the
btf__add_loc_param_opts() API, which allows a section name to be
specified for BTF_KIND_LOC_PARAM addresses.

Note that btf__dedup() no longer merges FUNCs of split BTF into
identical FUNCs in base BTF by default, so module BTF will keep its
own FUNCs; see libbpf commit 3825a30088c9 ("libbpf: Do not merge FUNCs
of split BTF into base BTF").

[1] https://github.com/libbpf/libbpf/commit/0a49968aa1bb092fce6cbe4c13e14ce7f4d01155

Signed-off-by: Alan Maguire <almagui@kernel.org>
---
 lib/bpf | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/bpf b/lib/bpf
index 6d0328e..0a49968 160000
--- a/lib/bpf
+++ b/lib/bpf
@@ -1 +1 @@
-Subproject commit 6d0328e76bddfbfeb67a1c7217fe9dfaec96fa10
+Subproject commit 0a49968aa1bb092fce6cbe4c13e14ce7f4d01155
-- 
2.56.0

