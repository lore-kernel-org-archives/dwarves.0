Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412465;
	b=VtC8L3YPMMfrEw62gXBmcnzHgMLiaqx+IWiNKRSQuJCs2LJHVLB9EWdvRLwQb6uXvSsZ
	 uHOBvE8PwGoLH91fbAv0JsMf4VU4CDnBCNp70cwLRrGwBk2f4sFeYFA0Y3NeUK3Cu8SDS
	 jIWo8DxLixehNt8yKMwGcGgmcZok9Gi10nDh9g/qDncyjBNmn9MAK0+tgVnpxvC9/JJGA
	 BP4RYRrYisDpm0U/+ZBFLCVIIvk4DIo8PHnjucroL8g0wbh/SN3WWMXheDpJVyXnVpWtA
	 cVbIwmTai3H0I37sYixbHxxCHJdQYysbhJeMYOAI3W0yKo3h/utXo/9t4SnbqbUwRbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=895eZdkaVFBfrxhwDFkLrLlspB9JYbWzxxt8Dp3wo54=;
	b=FC85Omutd4K4zLpsgcmzmy9VmJy/Iz9rDTdDgvjA5Pt1zPJbkwlqiYSF4Vz3ml32kESl
	 04isq2JFzjYByDXvKFbxST0jQcQvrQCIgy/Nmz2GH+iWUJzE2wIb5UBj7xx9i/AIkh8o/
	 E0iQH9psK+N8u7bqnufGurRyXptQTdeZORgAMQ3X+d+Ui78uTHVTkyDZeEK4Z37fd+T3d
	 K9CyIr+dqiSAy88AlIbGkNQoGqNKmpLCAnx0LzHZoBybQK34xZFolpmr+TPUdzSTNdxyS
	 c9FNZJwpQnXt6Hka+xUk7O5CGv68jS0dZO38k+ayH2WdVr3KMJd5fgdu1mM8FMSf7fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kP/MiUHV";
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071E0606A32C
	for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 23:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 071E0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kP/MiUHV
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c5d07c1fbeso1555505e87.2
        for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 15:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798412463; x=1799017263; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=895eZdkaVFBfrxhwDFkLrLlspB9JYbWzxxt8Dp3wo54=;
        b=kP/MiUHVCwjTdm8NM90hycVZM6JhEA52GbR1iz9foz8bNrxgfTv53JSoM3BN+C7zdu
         k/uWphCBSDlb9WaUNusXizRkhwB8ihumNjqVjkLEG08D0MURCEn+23iV9t18HEfr5eJB
         m7s4riN/h2tRLioXk4qMV+7KslOIjUff56p4Xo5ucXaJKv1/QxTNHegIe3RC0TPxlwZA
         3fynQNWAYa7S94SqvPRMJUSuwEidY6Oey3zF1DGeV3A58Kyvs6XCdb0hi+Shm0tuhbGu
         DWOaIZudksv0JR0qPHWGgpkI7CDU8ifYP7KaLFjjifAwIoAt3nqaenpXMUnXMFGVxfKT
         oK9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798412463; x=1799017263;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=895eZdkaVFBfrxhwDFkLrLlspB9JYbWzxxt8Dp3wo54=;
        b=BWByVZq91brCDsYgl9XpvM4ZvMPb9h2F9XoRj+pYc7mg2KvuG420uy25iYd/k2xyDr
         bj0B5TRenGcTWYZjHHxOZhQz0bwwOdLe8N6Y4hNQ82Pe5TziBBeXaC6TbJtEkHrtdkYX
         +tlC9euJFXDVEk3G6guwZY4tTVqPqLYGtgNtUMhn17zWpB0DHvnwHPTgJb7OkXr8ZC1z
         gMNomwxdHtMhYbWJdMj6zfJjqvtPcniaaR0VHSx/mwa/aEyjW2cbzmLv/Eqvia2A8cgL
         sV0OlgCG3OefqZNoLz4R13tpgbhHKvstTK/FVoGbd7ZI7XV5T+QtWqukoBMEDno0U84I
         DV/A==
X-Forwarded-Encrypted: i=1; AL+hErHFc2fMoZBagrSxjnLzj2w5zoE+tVMxUy9A0i5qnuWM9fcvIhm0LGbt0fQw6WrPwoQdTe7QBVCw@vger.kernel.org
X-Gm-Message-State: AB4q+uHFehovI6MllpbKdYlco7WdL/duJ2+6rZMJ6hOAvMacQVMbe9Gl
	AN6/MgU5YRD9WFKE2q0WavAva2CHN0gKivGfBn7d9tbT/4bxd+EjTBcM
X-Gm-Gg: AZFdTZd1hWJB2LHsTLq5zehGc1fP0m3KICiw/e3DwTjaikLyLbCvlCf0Lqve/05pxR0
	0C/NVzo4y1qPYO88YURNc+pQz0pe0BsatsG9CInq2WVkKNkI1TFaA5Rldpa41Pk2J1LrmSmiVtD
	aA9jqtsGs6PeUvGGgVymU9IEGQlAMTfc9pxRe1tbYTrLDstEZY+YtVKLz90X1HlAA/mAjVtEY+A
	t3t3U+cjwV5fKmQWbwN8HSOrwcsQBHOCVzhTMO1w0lmw0BHNglsW/v/b/nyUQChzy1LhAmwomlk
	lIhifqHEYHQmbZtczh2SbTMzq48Kd3wp3wmZDHMgJb6jRseAQefrdVt3OzbanxP2sS5GA7lt32B
	6E2gOnZ4im4KLJxT3AyQ8jgGaMMp3ksi+vrCZOxKzwIzmcKixHlcm3d8Dx01L+io+/Bl2hGZXXt
	UqFov5XguSZOcVtk7qO/7FW633e8Dc3UY3ZSDRSEo1GGOrR+03DtZpWbtL7XQ/Kkao4QJr4R1z7
	MPgZ4BbpJcLearMNEYxnt2iVjSUhF20ZaNxkM/zbYuz7b05++VyA0ee2+UaPPlWjktvsPe/OR8F
	cTo1LB4w097tKooLoTPnkS8ZUKDHuTAYI5uEAzECzrygYr4KcEwOxGor8Byp+OmAnp4YD2vxyRd
	xuo4rVtTEJMpvhfs9wMx12Kh7aL0mxTT9/SrQwo0hyZZ2nRqoAYderbc=
X-Received: by 2002:a05:6512:3c91:b0:5c5:cfe1:37f1 with SMTP id 2adb3069b0e04-5c5cfe13e23mr2106452e87.62.1798412462749;
        Sun, 27 Dec 2026 15:01:02 -0800 (PST)
Received: from localhost.localdomain ([104.167.196.105])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea270e8sm4896445e87.82.2026.12.27.15.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:01:02 -0800 (PST)
From: Ichimoku Kagenou <elmokinghamae259@gmail.com>
To: Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Alan Maguire <almagui@kernel.org>,
	Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ichimoku Kagenou <elmokinghamae259@gmail.com>,
	bpf@vger.kernel.org,
	dwarves@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Yonghong Song <yonghong.song@linux.dev>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>
Subject: [BUG/PERF] libbpf: btf__dedup() approaches O(N^2) on Rust enums (+ ~9% in discarded pr_debug)
Date: Sun, 27 Dec 2026 18:00:45 -0500
Message-ID: <20261227230048.7236-1-elmokinghamae259@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

While profiling pahole's BTF encoding on multi-CU Rust objects
(rustc 1.101.0, pahole 23e59e8 synced with libbpf mainline via
028149b, 2026-10-02), I hit two bottlenecks inside libbpf's
btf__dedup() that may matter as Rust BTF support moves forward.
(I haven't re-tested on top of the Dec 23 libbpf sync posted to
dwarves@, so line numbers below are from 028149b.)

1. O(N^2) bucket scans in btf_dedup_struct_types()

btf_hash_common() (btf.c:4565) hashes name_off, info, and size, and
btf_hash_struct() (btf.c:4737) adds member name_off and offset while
deliberately excluding referenced type IDs (since they may not be
deduped yet).

For Rust enums, each monomorphization generates nested
DW_TAG_structure_type entries sharing the same short variant names
(e.g. Some, None, Ok, Err, One, Pair, Named), field names, and
offsets.  When many structs share the same name/size/field layout,
each new candidate does a linear scan of the growing bucket ->
overall cost approaches O(N^2) for that name class.

Note that pahole already emits these inner structs in BTF today
(before DW_TAG_variant_part encoding lands): on the larger test
object below, the deduped BTF contains 97,309 types (92,174 STRUCT,
0 UNION).

Scaling a synthetic multi-CU Rust corpus 4x (8 CUs x 160 types/fns ->
16 CUs x 320 types/fns; pahole built with -O2 -g
-fno-omit-frame-pointer):

  big_merged.o   (~239,712 DIEs, 11 MB):
    btf-default:  0:00.44 wall,  26,896 KB max RSS
    btf-merge:    0:00.45 wall,  77,180 KB max RSS
    (perf record: 1,691,126,309 cycles)

  huge_merged.o  (~958,144 DIEs, 41 MB):
    btf-default:  0:05.67 wall,  90,640 KB max RSS
    btf-merge:    0:05.70 wall, 199,160 KB max RSS
    (earlier btf-merge perf run: 0:05.31 wall, 199,120 KB max RSS,
     20,259,965,085 cycles)

A 4x increase in DIE count produces ~12x more cycles and ~12-13x
wall time, regardless of --btf_features=force_cu_merging.  In the
huge_merged.o flat perf profile (~11K samples, -F 1999):

  32.99%  btf_dedup_is_equiv        (~0.46B -> ~6.68B cycles, ~14.5x)
  13.19%  btf_shallow_equal_struct  (~0.16B -> ~2.67B cycles, ~16.8x)
  10.30%  btf_type_by_id (+2.29% @plt)
   8.29%  btf__dedup
   4.81%  btf__str_by_offset
   1.33%  btf__type_by_id
   1.02%  btf__name_by_offset@plt

Those dedup symbols account for ~74% of total cycles.  Surviving
duplicate STRUCT names after dedup in huge_merged.o:

  10240 One, 10240 Pair, 10240 Named, 5120 Some, 5120 Ok
  (Empty collapsed to 7, None to 6)

Caveat: this corpus is synthetic, and all Mod<M>Type<K> structs share
a 16-byte layout, which exaggerates bucket collisions compared to
mixed real-world crates.  Still, common layouts such as Option<&T>,
Option<u64>, or Result<T, Error> will typically share the same short
names, field names, sizes, and offsets in real Rust code.

2. ~9% spent in discarded pr_debug() calls

In the same huge_merged.o flat profile (-F 1999, default log level):

   4.77%  libbpf_print
   2.33%  __base_pr
   2.08%  __errno_location

Combined, print-related symbols account for ~9% of cycles; the
callgraph capture (-F 499) shows libbpf_print (4.01% total) almost
exclusively under btf_dedup_is_equiv (3.83%), matching btf.c:5466:

  pr_debug("%s '%s' size=%u vlen=%u cand_id[%u] canon_id[%u] "
           "shallow-equal but not equiv for field#%d '%s': %d\n", ...)

Because libbpf has no global "debug disabled" flag, custom callbacks
registered via libbpf_set_print() must still receive LIBBPF_DEBUG
messages since level filtering lives inside the callback itself.
However, when the default __libbpf_pr == __base_pr is active (as in
pahole without -V) or __libbpf_pr == NULL, __base_pr (libbpf.c:238)
simply checks level > min_level and returns 0, after callers have
already paid for entering variadic libbpf_print(), errno save/restore
(__errno_location), va_start, and the indirect call.

A fast path in __pr() (libbpf_internal.h:168) before calling
libbpf_print() — skipping only when __libbpf_pr == NULL or when
__libbpf_pr == __base_pr and the cached effective log level (honoring
LIBBPF_LOG_LEVEL) excludes the message level — could avoid this
overhead without changing behavior for custom loggers.

Reproducer (tested with bash; not tested with fish, kitty, or other
shells/terminals; override pahole binary via PAHOLE=/path/to/pahole):

python3 -c '
import concurrent.futures as cf, os, pathlib, subprocess as sp
import tempfile, time
pahole = os.environ.get("PAHOLE", "pahole")
for ncu, nt in ((8, 160), (16, 320)):
    d = pathlib.Path(tempfile.mkdtemp(prefix=f"btf_{ncu}x{nt}_"))
    def build(m):
        s = (
            "#![allow(dead_code,unused_variables,"
            "non_camel_case_types)]\n"
            "#[repr(C)] pub struct Alpha<T,U>(pub T,pub U);\n"
            "#[repr(C)] pub struct Beta<T,const N:usize>"
            "{pub val:T,pub buf:[u64;N]}\n"
            "pub enum Payload<A,B>"
            "{Empty,One(A),Pair(A,B),Named{tag:u32,val:B}}\n"
            "#[repr(C)] pub struct Node<A,B,const N:usize>{\n"
            "pub meta:Beta<A,N>,pub opt:Option<Alpha<A,u32>>,\n"
            "pub res:Result<B,u64>,pub pay:Payload<A,B>,"
            "pub flag:bool}\n"
            "impl<A,B,const N:usize> Node<A,B,N>{\n"
            "#[inline(never)] pub fn score(&self,k:u64)->u64{\n"
            "let a=match &self.opt{Some(_)=>1,None=>0};\n"
            "let b=match &self.res{Ok(_)=>2,Err(e)=>*e};\n"
            "let c=match &self.pay{Payload::Empty=>0,"
            "Payload::One(_)=>1,Payload::Pair(_,_)=>2,"
            "Payload::Named{tag,..}=>*tag as u64};\n"
            "k.wrapping_add(a+b+c+self.meta.buf[0])}}\n"
        )
        s += "".join(
            f"#[repr(C)] pub struct Mod{m}Type{k}"
            "{pub f0:u64,pub f1:u32,pub f2:u16,pub f3:u8}\n"
            for k in range(nt)
        )
        s += "".join(
            f"pub fn fn_{m}_{k}(p:&Node<Alpha<Mod{m}Type{k},"
            f"Beta<Mod{m}Type{(k+17)%nt},{(k%6)+1}>>,"
            f"Payload<Mod{m}Type{(k+17)%nt},Mod{m}Type{k}>,"
            f"{(k%6)+1}>)->u64{{p.score({k})}}\n"
            for k in range(nt)
        )
        rs, obj = d / f"cu_{m}.rs", d / f"cu_{m}.o"
        rs.write_text(s)
        sp.check_call([
            "rustc", "--edition", "2021", "--crate-type=lib",
            "--emit=obj", "-C", "debuginfo=2", "-C", "opt-level=0",
            str(rs), "-o", str(obj),
        ])
        return str(obj)
    with cf.ThreadPoolExecutor() as ex:
        objs = list(ex.map(build, range(ncu)))
    merged = str(d / "merged.o")
    sp.check_call(["ld", "-r", *objs, "-o", merged])
    t0 = time.monotonic()
    sp.check_call([
        pahole, f"--btf_encode_detached={d}/out.btf", merged,
    ])
    print(f"{ncu}x{nt}: {time.monotonic()-t0:.2f}s ({d})")
'

I haven't prototyped a hash change for btf_hash_struct() since any
extra field hashing has to preserve FWD -> STRUCT/UNION compatibility
and unresolved type IDs, so I wanted to report the data first and ask
whether this is worth addressing in libbpf (along with a fast path
for the default __base_pr / NULL logger).

Best regards,
Ichimoku Kagenou
