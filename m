Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193583;
	b=gvJl4sXA5zFFrEoCNc6HPgkaXI9fz6VFKHCpw2bsdRn4paIle5j5yZ+9EEKiWaZzAV98
	 HvMJPJ9Z09+V/8O8nfz86njwUJ4ongcdIUDivF5bg5fMZNBYBxS+MEENa8KTsdiEdG4Mb
	 jo7VgHXAkSWO4lrX98TxhctXjMuH0yu8fTV7n+at+8f/PjinBRYafpL7j6g/TF5UvMt63
	 RP8GLZBnu37tPGBhkvL4p4g67Us45lHKmLSuleykc5pAY+vVMqi4bu1mRYgDftFm5mOHc
	 szfBtnG8dkiLCVTlWGD4u6RM0LGTrREwiA2dXZhpdXo4s5oUXeEJFVFEZHaqvKjs9QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193583;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZiWD2le2HIjqQ7NKo0JLdsFvh1gVlOezIOD+V8gZ0AM=;
	b=1wYFaMj/BA1L5zAWIT2gA+Y9e33ST3Wm5miznvXJLkOAWtzfXiiR+An8TESwFyEkNY8Z
	 cvMuGAedhQG5D7w+RxNjdGAecEmKtPysQtVCJH5XddT69JOoEiu+YJmQvrol5M39r3u87
	 784C0iZxC0bVsgcz8qlPUQD9jpe+zQtgxKao97gmRhH9Mm2IgBQV8roS07jsAEO84NbJ0
	 pT+r+P8+DkVIU/smt/sW2pevVy9kjs0B6efW94anvccc5L74tKj5Dn+L78igKvE9zvrVD
	 YPDDiKxkKNYgWUylV/8fTTpJd/9gtf44CnOnbDAv5TXiXfzlIlb90uMgbJ3Fe+GASZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y7o/emvz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658AD606A31D
	for <dwarves@vger.kernel.org>; Sun, 13 Dec 2026 20:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7o/emvz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1410B1F01562;
	Sun, 13 Dec 2026 20:26:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193583;
	bh=ZiWD2le2HIjqQ7NKo0JLdsFvh1gVlOezIOD+V8gZ0AM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y7o/emvzDT1QDWu4L2E7NliMYdZuiV/fZkTIe5CITwdtvzPXhztHketpByNGqUCqp
	 3CFAni8olosb9NjqJPlJibk2baL4zgcXZVxPPJHNmcaa/AbM+ohNjgY5LxgEt7v5mm
	 E+i6Q7rEbOcKaYK9bPwKt2Dt75/iV20/xqNCpuJZ619pN98EZzNJYQ0St6LxTSF/tx
	 o9J9iDDiTx8nFVDyrHJSfEhpLHz+Rumxi+ciUW7ZCr1UBFqnlu2BRt6pAmc1w/jm4C
	 D+5kk+FzYM44dHzKo2sloX6rjaKgsHkf/UeA3L5sVp3d6I1g/pdPziCmes2KueAcoW
	 8n7PTCu2uqx6A==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Alan Maguire <alan.maguire@oracle.com>
Cc: Jiri Olsa <jolsa@kernel.org>,
	Clark Williams <williams@redhat.com>,
	dwarves@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Daniel Xu <dxu@dxuuu.xyz>,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v1 1/6] btf_encoder: Keep kfunc set addresses in 64 bits
Date: Sun, 13 Dec 2026 17:26:05 -0300
Message-ID: <20261213202610.15140-2-acme@kernel.org>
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

An i386 build of pahole tags no kfunc at all when it encodes a 64-bit
x86_64 vmlinux, while the same tree built for x86_64 does:

  $ ./pahole -J --btf_features=default,decl_tag_kfuncs \
        --btf_encode_detached=out.btf vmlinux
  $ bpftool btf dump file out.btf | grep -c "DECL_TAG 'bpf_kfunc'"
  0	# built with the 32-bit toolchain, before
  308	# same image and vmlinux, after

Both the offset of a __BTF_ID__set8__ symbol into .BTF_ids and the offset
of each __BTF_ID__func__ id are computed from st_value and from the
section's sh_addr, which are kernel addresses, but through size_t and
ptrdiff_t.  Do the arithmetic in uint64_t, where it is the size check
that bounds the offset.

Nothing changes for a 64-bit build: 319 kfuncs tagged before and after on
the same vmlinux, and tests/btf_vmlinux.sh still passes.

Fixes: 72e88f29c6f7e142 ("pahole: Inject kfunc decl tags into BTF")
Cc: Daniel Xu <dxu@dxuuu.xyz>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 btf_encoder.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/btf_encoder.c b/btf_encoder.c
index d76e102ed8273df5..c23b12e7e7cce4f7 100644
--- a/btf_encoder.c
+++ b/btf_encoder.c
@@ -2262,18 +2262,23 @@ out:
 }
 
 /* Returns if `sym` points to a kfunc set */
-static int is_sym_kfunc_set(GElf_Sym *sym, const char *name, Elf_Data *idlist, size_t idlist_addr)
+static int is_sym_kfunc_set(GElf_Sym *sym, const char *name, Elf_Data *idlist, uint64_t idlist_addr)
 {
 	void *ptr = idlist->d_buf;
 	struct btf_id_set8 *set;
-	ptrdiff_t off;
+	uint64_t off;
 
 	/* kfuncs are only found in BTF_SET8's */
 	if (!strstarts(name, BTF_ID_SET8_PFX))
 		return false;
 
+	/* st_value and sh_addr are kernel addresses, so keep this in 64 bits:
+	 * a 32-bit build of pahole tagged no kfunc at all.  What bounds off
+	 * now is the size check below.
+	 */
 	off = sym->st_value - idlist_addr;
-	if (off < 0 || (size_t)off + sizeof(*set) > idlist->d_size) {
+	if (off > (uint64_t)idlist->d_size ||
+	    (uint64_t)idlist->d_size - off < sizeof(*set)) {
 		fprintf(stderr, "%s: symbol '%s' out of bounds\n", __func__, name);
 		return false;
 	}
@@ -2331,7 +2336,7 @@ static int btf_encoder__collect_kfuncs(struct btf_encoder *encoder)
 	Elf_Data *idlist = NULL;
 	Elf_Scn *symscn = NULL;
 	int symbols_shndx = -1;
-	size_t idlist_addr = 0;
+	uint64_t idlist_addr = 0;
 	int fd = -1, err = -1;
 	int idlist_shndx = -1;
 	size_t strtabidx = 0;
@@ -2458,7 +2463,7 @@ static int btf_encoder__collect_kfuncs(struct btf_encoder *encoder)
 		struct elf_function *elf_fn;
 		unsigned int ranges_cnt;
 		char *func, *name;
-		ptrdiff_t off;
+		uint64_t off;
 		GElf_Sym sym;
 		bool found;
 		unsigned int j;
@@ -2483,12 +2488,13 @@ static int btf_encoder__collect_kfuncs(struct btf_encoder *encoder)
 		ranges_cnt = gobuffer__nr_entries(&btf_kfunc_ranges);
 		found = false;
 		for (j = 0; j < ranges_cnt; j++) {
-			size_t addr = sym.st_value;
+			uint64_t addr = sym.st_value;
 
 			if (ranges[j].start <= addr && addr < ranges[j].end) {
 				found = true;
 				off = addr - idlist_addr;
-				if (off < 0 || off + sizeof(*pair) > idlist->d_size) {
+				if (off > (uint64_t)idlist->d_size ||
+				    (uint64_t)idlist->d_size - off < sizeof(*pair)) {
 					fprintf(stderr, "%s: kfunc '%s' offset outside section '%s'\n",
 						__func__, func, BTF_IDS_SECTION);
 					free(func);
-- 
2.56.0

