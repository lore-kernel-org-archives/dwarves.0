Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905183;
	b=0VBWMRWHgkXq6Ig8jhqjAAtaW8kH0CcFjLfMvAFobhjRAetlcaz38BDv8i9LCv3xdE36
	 lrBKPP/ptOB12h0ewPebFTrr+ZKajkLMug/Nr7JRPVI6dHTAsRa98Kl3dmIgKooI7eHvN
	 doMYPWnPwzXcvmVcYuVbaBbSWU6f5xW4Y4XUTfCgz1WFsNbQUKq6Wvk34ayF2H2kAXXDW
	 wYLUaHAIWaSnVcn/W0jM32BssJ1lfNchgUC9aFX5iOAPx8AM9NsqOPUhSz2vF+jzQPSIt
	 IjrQqWcdR9DOvWmshTSfXIlEhXuKmOROReVRtTCCgvJbRWHEXB0HYwD/2zUmZ9jqj+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905183;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IooK2tiJ5qHgkpyxdK21YHBdF+DvkDFd5ai2Rggc8ok=;
	b=kfRNxWVn2JEIl/KorJ0R6yKy4rmUbp2jk4FI/uLAMC87OogGa+0TBwNKC/4nGNAOfdM/
	 JDKvhfF02xhWhnecupzL6HxJ0CXzmEx8TBaQUYxvkG0/nKKLL0fr87v2ILu+UYQQ4y5+P
	 7hVnrDlFKHlvk/dvc7WfYTQAW9kPTdcDOO9+1nN+WIhONMwnxfcPXWVzpQd3bDhDni0F1
	 KNmzhCCNfm9U2JhV+mSyDCIqY15z2pOwtnAwurokiUI6Aosu62z90eJJt7DXfhLYGJXw9
	 nUyAZS6WdYoCyn/vnv2zX00T8sT/Yr7/yZuSXkqVqqpo91umdXsYHnnofjmlcQmz2Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nw/p3gGg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E1E606A329;
	Thu, 10 Dec 2026 12:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nw/p3gGg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23ED31F00936;
	Thu, 10 Dec 2026 12:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905182;
	bh=IooK2tiJ5qHgkpyxdK21YHBdF+DvkDFd5ai2Rggc8ok=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nw/p3gGgc8gNRcakeCfkr6QceFvFYo8TL10zkAO2c0Ey3iuY9urddJ1Zuk/tOJUat
	 kYFw2mcVGskOQQS7VSTzWg1sw/nDBXgoVP+ifhBJixtCG7VE98KXMBKczCI1FyWoxr
	 OHvFYBdnks+azzHo2kcSvd0YRZPPf/iU4YPPJ5aDOqlTQ+okyIsj1SHabPzhfw4peL
	 cRzP3qlipYe8iUHCwElNqYdJzIRvEZccJYgfBGscO4DpVFJb5Gzrjhu3qpbSeWfUvD
	 qcyiXM6dFRSDONyA/lgjxQMEcydQ3Ymxt+su9UotchlQyjTYsQhwXr2e8G4oeaLJ0j
	 /e5U3dZtbg+aQ==
From: Alan Maguire <almagui@kernel.org>
To: acme@kernel.org,
	ast@kernel.org,
	andrii@kernel.org,
	eddyz87@gmail.com,
	jolsa@kernel.org
Cc: qmo@kernel.org,
	dwarves@vger.kernel.org,
	daniel@iogearbox.net,
	ihor.solodrai@linux.dev,
	yonghong.song@linux.dev,
	song@kernel.org,
	bpf@vger.kernel.org,
	Alan Maguire <almagui@kernel.org>
Subject: [PATCH dwarves 9/9] CI: Install gdb for the inline site location accuracy test
Date: Thu, 10 Dec 2026 12:19:07 +0000
Message-ID: <20261210121908.2046792-10-almagui@kernel.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210121908.2046792-1-almagui@kernel.org>
References: <20261210121908.2046792-1-almagui@kernel.org>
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

btf_inline_accuracy.sh stops at inline sites with gdb and checks the
parameter locations in BTF against the known argument values, using
gdb's Python support.  Neither the GitHub Ubuntu 24.04 runner images nor
libbpf/ci's setup-build-env install gdb, so the test would always skip in
CI.  Install gdb, which Ubuntu builds with Python, before running the
selftests.

Assisted-by: LLM
Signed-off-by: Alan Maguire <almagui@kernel.org>
---
 .github/workflows/vmtest.yml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/.github/workflows/vmtest.yml b/.github/workflows/vmtest.yml
index 7010205..fc64a5c 100644
--- a/.github/workflows/vmtest.yml
+++ b/.github/workflows/vmtest.yml
@@ -72,6 +72,14 @@ jobs:
           LTO: ${{ inputs.lto }}
         run: .github/scripts/build-kernel.sh
 
+      # btf_inline_accuracy.sh checks inline site locations with gdb's
+      # Python support, and skips without it.
+      - name: Install gdb
+        shell: bash
+        run: |
+          sudo apt-get update
+          sudo apt-get install -y --no-install-recommends gdb
+
       - name: Run selftests
         shell: bash
         env:
-- 
2.56.0

