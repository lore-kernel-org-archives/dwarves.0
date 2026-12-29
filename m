Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509928;
	b=gL63gJry/IiJL7dpTCKsVKwxtmkN/uoA9clIadxZo4sWAMjjASQKJUz++8JHNdvmEbnE
	 bAj3GlIRaH9dmupKebVrx47Q0Qlg3HGEjkkLINVhuabHHBFscKTIcwgA1UYdiRwHP0S9n
	 eUbfXF4ZxrPFgR53jnUeqZUlu/8T0wW9xzmWratx0hrJva6gcCxXMANSoUxCeQUob2LP8
	 /Tnf1UlkAlJEroZ9v0Osre+fC9sDKuhc5mygZvHZmnjZRqDdpWl4OhXBs9rMR5aX/+UFi
	 mPcGg81Ps91W3PMfnxH5fAqy1kgAXdgU3gwdJcVTEtAEoHw/dXoLrSBt01zv1u3UY7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HOkPH7EBJOofvD1YWRgv4IDQC5SYDNcTc0vr62iYjIc=;
	b=WuTxREfk2eL7hyO0F17CccbLQ8oqULjjNPcz5Dq2/n4xpYGi7c1B9B1MnDk0+CwlHWRd
	 09UDnz31vdygXRdjLNvUDVGNvR2pCF9n3X2vgRCqUbx4OhCwqoxsPXwDyjYe5LgcVAqaZ
	 qcbzQ2EKJQlcO7jac6mph1jUHlEmXLvroAfbGgqm0Aw9VvVY0l5OqtctNXX/lP8vIObRc
	 mEB2Igzv8VJhX4ATpPaASiB4AoTw8tE0dl2eYk2PZb6AcmlKK3N5j2XFZhamlAdLjk+cc
	 9+R7OXSluluK2jj3O5cWs0IqBpjRpkQoxVOPKKiu+jbuhcS4aRRWRsz1sONhACYYSJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xd9n6Fww;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 136E1606A68C
	for <dwarves@vger.kernel.org>; Tue, 29 Dec 2026 02:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 136E1606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xd9n6Fww
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3c344338b16so52298111fa.0
        for <dwarves@vger.kernel.org>; Mon, 28 Dec 2026 18:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509926; x=1799114726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HOkPH7EBJOofvD1YWRgv4IDQC5SYDNcTc0vr62iYjIc=;
        b=xd9n6Fwwg35fAiIq7jTm+IjAyGWlUhj2OqcC2yj4j6/VMwEu9F3DHcM973vy74Zg0y
         ZAfCwDvCycWHyWyGHXV2Qyj11dg+HucovBCHUZgbNR/lWMZ+TsxryMTp//KkcFeqC/ne
         D+rKsBWwPmvIx8l/1oX/+Rjx7GI4Vg9tsuPc2hPV/Sl1HmGdfd/5Ex6kfMdCGjIZJeqW
         R/St2yCeCRXejEIwiM4bbEczZIzfUNYdvdDDnSgWJ2JNRNFClOA8IrFmoXCY9nRMBq48
         3YC1AjqDa05b4yz10sr3rx41s0wKKI4K2kqLnkszdsotS+lFLT06PCVZY5ubyMqX2f9a
         ZQsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509926; x=1799114726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HOkPH7EBJOofvD1YWRgv4IDQC5SYDNcTc0vr62iYjIc=;
        b=dDrziFrdd6ROLlhISx5jH+Wxs3MJQUsAYbh+bLjYopGx0a4cS7cbnqg92v7LIptkI1
         vK10FFTA8p+fEcf3uyNPhhSredUJ2kNaHsaYHxls+eoK6n77EnVfoun6Y7F8B0qE7V+j
         yO/48ZJQX7b37Dz7eRX7IiutA5/Vjo4RVtnzot0EHZDfHccCaDGL5H9uVRpM0qH+YDxw
         JEKcYP2r32XfeCQOfFWsKtZ8UaUh6AzRFqVDWZT6fYxwnqPyDfsywOvRJcvCgTbhywjT
         T+OrnZSus1XuiJZg/q16yFCeIu+4/Y5iaxrQa5VMSzEq308XMdd3hCLlK9S7wvJuhNO/
         zKUQ==
X-Forwarded-Encrypted: i=1; AL+hErGAmsss9e9kw82B1vdkyELa/PvkyRqrYyM35Zr9QIQa+m0TT3PVuAxgIrjByEg65Ttgcwi2MsOr@vger.kernel.org
X-Gm-Message-State: AB4q+uEYBZ/NXEEsY+FmxIyy6AgeFpVn4sXP06okVDW3ZWwpgsZm/a8R
	UIekFWHlkFDyRI2fRslxWHXoKYU9CROKwIV+wTPwqY8uNkBd7HhE16AM
X-Gm-Gg: AZFdTZdiWaie6zBkDuKp367f/RqTKYdoCQDMhpIK8EP3ECQkX2i/s1tWhsGg9m3kq4i
	4uoIN64AoSia2tqaExc0gxa5HqlK8eSppJt0xZNEFksBzVsatioVxJBK5K8w0kdzpPbiERqX7v/
	8CxpSBR63ubFV5k5lOiMiCDUUvqHozpAIHx+YuvqIU+S4zEVewMPaEog78X9dy64u3xVWjU1j/t
	fgLVX8oqZzyFEVhRHCKM8/lnwtkwe28kNYjW25Zw87Gy+NynDwQBxNsFr3i4w5hw0Q0uRwMZXpg
	VeUzOWZ21XEGZxOpDlfJSXayKw62UfrxNWw79N6XIu2PxFezx5fg8Qh3weyf9e/Vu3vuGnlioHP
	fKqvPaR5xzWBdBDpxK42KDaCts1WJGU3DfQmbiX1cs2xGD+luBM+LAknM7rX0mv1hhKdkqBTAr4
	KeMYwQr/HfPAWgU7Ll/ZQABizxJnPhhCzHCl0K32KaSaKXqeKAFpVhR9wjxY9FgtLqL22+KQ6Ix
	J+TiYsL7SLQK3qK0esfMlCR7gGirxk3fJWxjVFGBMtmLLjemOPL4PIJiQY8E613Boat1mn7DpJd
	ECGKRqrofasQMgZyYkk2jCE/B3C7fp0quDNasjRWOUWSk4g7qn6NJRkYSSB+VxI0Zwocbb+kzo1
	gEaMkPBp58idkyv4gLN1t5Be6w2rlDzNdYVVTpmBoRxHr8qUyIZXENl5PdeDh0ub5l51Y96hbCQ
	==
X-Received: by 2002:a05:651c:1990:b0:3c3:9a0b:c5fa with SMTP id 38308e7fff4ca-3c39a0bc847mr34920901fa.23.1798509926103;
        Mon, 28 Dec 2026 18:05:26 -0800 (PST)
Received: from localhost.localdomain ([144.31.74.242])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm71375811fa.16.2026.12.28.18.05.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:05:25 -0800 (PST)
From: Ichimoku Kagenou <elmokinghamae259@gmail.com>
To: Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	dwarves@vger.kernel.org,
	Alan Maguire <almagui@kernel.org>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	rust-for-linux@vger.kernel.org
Subject: [PATCH bpf-next 2/2] selftests/bpf: test 1-hop struct hash FWD/ENUM64/FUNC_PROTO invariants
Date: Mon, 28 Dec 2026 21:05:17 -0500
Message-ID: <20261229020518.52512-3-elmokinghamae259@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229020518.52512-1-elmokinghamae259@gmail.com>
References: <20261229020518.52512-1-elmokinghamae259@gmail.com>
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

Add split_struct_hash_1hop subtest to btf_dedup_split verifying that
btf_hash_struct()'s 1-hop member signature preserves deduplication
equivalence across base and split BTF for:
- PTR -> FUNC_PROTO referencing FWD(struct) vs full STRUCT
- Forward ENUM (vlen=0) vs full signed ENUM64 (size=8)
- FWD(union) vs full UNION
- PTR -> CONST -> TYPE_TAG -> FWD(struct) vs full STRUCT
- Variadic FUNC_PROTO (void return, type_id=0 variadic param)

Signed-off-by: Ichimoku Kagenou <elmokinghamae259@gmail.com>
---
 .../bpf/prog_tests/btf_dedup_split.c          | 97 +++++++++++++++++++
 1 file changed, 97 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c b/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c
index 5e0feaf46d..323c6da3f3 100644
--- a/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c
+++ b/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c
@@ -743,6 +743,101 @@ static void test_split_funcs(void)
 	btf__free(btf1);
 }
 
+static void test_split_struct_hash_1hop(void)
+{
+	struct btf *btf1, *btf2 = NULL;
+	int err, t_int, t_s1, t_p_s1, t_fp1, t_p_fp1, t_enum64, t_u1, t_p_u1;
+	int t_tag, t_const, t_p_tag;
+	int s_int, s_fwd_s1, s_p_fwd_s1, s_fp1, s_p_fp1, s_enum_fwd, s_fwd_u1, s_p_fwd_u1;
+	int s_tag, s_const, s_p_tag, s_fp_var, s_p_fp_var;
+
+	btf1 = btf__new_empty();
+	if (!ASSERT_OK_PTR(btf1, "empty_main_btf"))
+		return;
+
+	btf__set_pointer_size(btf1, 8);
+
+	t_int = btf__add_int(btf1, "int", 4, BTF_INT_SIGNED);
+	ASSERT_GT(t_int, 0, "t_int");
+
+	/* Full struct s1 + PTR -> FUNC_PROTO(int (*)(struct s1 *x)) wrapped in Some */
+	t_s1 = btf__add_struct(btf1, "s1", 4);
+	btf__add_field(btf1, "a", t_int, 0, 0);
+	t_p_s1 = btf__add_ptr(btf1, t_s1);
+	t_fp1 = btf__add_func_proto(btf1, t_int);
+	btf__add_func_param(btf1, "x", t_p_s1);
+	t_p_fp1 = btf__add_ptr(btf1, t_fp1);
+	btf__add_struct(btf1, "Some", 8);
+	btf__add_field(btf1, "__0", t_p_fp1, 0, 0);
+
+	/* Full ENUM64 (signed, size=8) wrapped in Some */
+	t_enum64 = btf__add_enum64(btf1, "e1", 8, true);
+	btf__add_enum64_value(btf1, "E1_A", -1);
+	btf__add_struct(btf1, "Some", 8);
+	btf__add_field(btf1, "__0", t_enum64, 0, 0);
+
+	/* Full UNION + PTR -> CONST -> TYPE_TAG -> STRUCT wrapped in Some */
+	t_u1 = btf__add_union(btf1, "u1", 4);
+	btf__add_field(btf1, "a", t_int, 0, 0);
+	t_p_u1 = btf__add_ptr(btf1, t_u1);
+	btf__add_struct(btf1, "Some", 8);
+	btf__add_field(btf1, "__0", t_p_u1, 0, 0);
+
+	t_tag = btf__add_type_tag(btf1, "rcu", t_s1);
+	t_const = btf__add_const(btf1, t_tag);
+	t_p_tag = btf__add_ptr(btf1, t_const);
+	btf__add_struct(btf1, "Some", 8);
+	btf__add_field(btf1, "__0", t_p_tag, 0, 0);
+
+	/* Split BTF using FWD/forward-enum equivalents + a distinct variadic FUNC_PROTO */
+	btf2 = btf__new_empty_split(btf1);
+	if (!ASSERT_OK_PTR(btf2, "empty_split_btf"))
+		goto cleanup;
+
+	s_int = btf__add_int(btf2, "int", 4, BTF_INT_SIGNED);
+	s_fwd_s1 = btf__add_fwd(btf2, "s1", BTF_FWD_STRUCT);
+	s_p_fwd_s1 = btf__add_ptr(btf2, s_fwd_s1);
+	s_fp1 = btf__add_func_proto(btf2, s_int);
+	btf__add_func_param(btf2, "x", s_p_fwd_s1);
+	s_p_fp1 = btf__add_ptr(btf2, s_fp1);
+	btf__add_struct(btf2, "Some", 8);
+	btf__add_field(btf2, "__0", s_p_fp1, 0, 0);
+
+	s_enum_fwd = btf__add_enum(btf2, "e1", 4);
+	btf__add_struct(btf2, "Some", 8);
+	btf__add_field(btf2, "__0", s_enum_fwd, 0, 0);
+
+	s_fwd_u1 = btf__add_fwd(btf2, "u1", BTF_FWD_UNION);
+	s_p_fwd_u1 = btf__add_ptr(btf2, s_fwd_u1);
+	btf__add_struct(btf2, "Some", 8);
+	btf__add_field(btf2, "__0", s_p_fwd_u1, 0, 0);
+
+	s_tag = btf__add_type_tag(btf2, "rcu", s_fwd_s1);
+	s_const = btf__add_const(btf2, s_tag);
+	s_p_tag = btf__add_ptr(btf2, s_const);
+	btf__add_struct(btf2, "Some", 8);
+	btf__add_field(btf2, "__0", s_p_tag, 0, 0);
+
+	/* Distinct variadic FUNC_PROTO (void (*)(int, ...)) must remain in split BTF */
+	s_fp_var = btf__add_func_proto(btf2, 0);
+	btf__add_func_param(btf2, "a", s_int);
+	btf__add_func_param(btf2, NULL, 0);
+	s_p_fp_var = btf__add_ptr(btf2, s_fp_var);
+	btf__add_struct(btf2, "Some", 8);
+	btf__add_field(btf2, "__0", s_p_fp_var, 0, 0);
+
+	err = btf__dedup(btf2, NULL);
+	if (!ASSERT_OK(err, "btf_dedup"))
+		goto cleanup;
+
+	/* Only the 3 types for the distinct variadic Some (FUNC_PROTO, PTR, STRUCT) remain */
+	ASSERT_EQ(btf__type_cnt(btf2) - btf__type_cnt(btf1), 3u, "split_type_cnt");
+
+cleanup:
+	btf__free(btf2);
+	btf__free(btf1);
+}
+
 void test_btf_dedup_split()
 {
 	if (test__start_subtest("split_simple"))
@@ -759,4 +854,6 @@ void test_btf_dedup_split()
 		test_split_loc();
 	if (test__start_subtest("split_funcs"))
 		test_split_funcs();
+	if (test__start_subtest("split_struct_hash_1hop"))
+		test_split_struct_hash_1hop();
 }
-- 
2.47.3

