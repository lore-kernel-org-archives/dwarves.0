Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193598;
	b=fe+F88rk+sXEguE1NIiujQZ+hgmlZNzG9NCxGZeeZpkgrUNaVlfZ2s7Mw3rjFFZ5DxEB
	 vcrXMAgOD+SKJ+qePbI2v9LZsNXQ17mTWnPrMnOviaozIH16Q0xT8l7XRkgcybrQdopQw
	 a3vo262ZQRO8QuWzelFurFvQLz0K1eMkcGE4qAyRuT0jjXdMTIwA1AlT6JGnrGWDeUuoF
	 Dv97T36tNnPh0nqgLBdgaWuc4yQ7U7leKgV+X8eys1Z0DhjPRDhiyVkoufU06im8DZR0Q
	 VsXMAeIThmGOrBdulRYxDnTt45PRa8Ll4/Dj1MyKSA5OYmTUOzlPx7MALShj/cbAIiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193598;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AzUMHzp0tuENibn0Uo4p/UumJluegpbzV2hooRnq4do=;
	b=QYavB0QH4Gs8abXsCcXGSCYAZJKos8aP2VlLO0Cq6GxCPkKfZ8g33LT1J/4ogZ6GcFkX
	 0wUFDEMSOYTaRvNYYPAQS8eJDhWDfLTN75+jXa/saHnXk0xXXC4jCnvh6jvy1D3eOdGDJ
	 FPwcEU64GLgX02+yFAt2W5BV8P3o8SDjfxyxM3b1FoHxGYmktkrQ0ziKt6bcK7PkC4sLH
	 ybB7qLUGejApyxCq+s+TYps8u0QgWSvLP5crLX1X5EckASd/Zi6EFKJ2H02n+5/lSDHEG
	 Id86lLhcuMdvXeck2P4CWoFa5upZ1iygwQOhBUFb0bWJj4+sYIfFmJVvEksiHiWWWrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8NO6O3i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657F5606A31D
	for <dwarves@vger.kernel.org>; Sun, 13 Dec 2026 20:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8NO6O3i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1A3A1F01563;
	Sun, 13 Dec 2026 20:26:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193598;
	bh=AzUMHzp0tuENibn0Uo4p/UumJluegpbzV2hooRnq4do=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a8NO6O3iunhM4QBJLapJ4WT2lra3CLGkknmgpnZq/i3xyZx0oz7EOsk+E8AZoSt87
	 hKg3YIfWbPQxLChGqRhgY7DPfv6OH9yS6cyCWPcd411aNPkGZs/WMOkZY72cpcTFTT
	 pyZ+IT9/gjXxkvNkDAZOX9KuAPUDzkXaHqAj7KwYcZ56yGDrjkTEqv7l28FPZUvYoJ
	 HpjkQfDUt3avAYCdIJcUsVWe4ganb3vfKyrbuiNrZJJ8wYKy1eB/8C/PgogcgezhZ0
	 uI8wAjcKrCcneArRjiLMhtIT9Q70WBC5q2lI7efyvW0IGbaDea0cc4C5VClvijNwFe
	 nf0I8kDShzxZQ==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Alan Maguire <alan.maguire@oracle.com>
Cc: Jiri Olsa <jolsa@kernel.org>,
	Clark Williams <williams@redhat.com>,
	dwarves@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v1 6/6] tests: Wait for the encoding threads to start
Date: Sun, 13 Dec 2026 17:26:10 -0300
Message-ID: <20261213202610.15140-7-acme@kernel.org>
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

reproducible_build.sh slept 1s after launching pahole -jN and counted
the workers in /proc/$pid/task.  On slow hosts they appear later
(measured ~2s idle on the VisionFive 2 runner, more under parallel test
load), so -j2 saw started 0 and failed though the encoding was fine.

Poll once a second for the expected count, stopping when pahole exits
or after 60 tries.  A pahole that exits successfully before its workers
can be sampled skips the count check instead of failing it, and one
still running on a count mismatch is killed and reaped before failing,
so the cleanup trap cannot delete $outdir under it.

Cc: Alan Maguire <alan.maguire@oracle.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tests/reproducible_build.sh | 47 +++++++++++++++++++++++++++----------
 1 file changed, 35 insertions(+), 12 deletions(-)

diff --git a/tests/reproducible_build.sh b/tests/reproducible_build.sh
index 8b7b8ebe73c2aa67..7b754897ebb0ceef 100755
--- a/tests/reproducible_build.sh
+++ b/tests/reproducible_build.sh
@@ -46,23 +46,46 @@ for threads in $thread_list ; do
 	verbose_log "$threads threads encoding"
 	pahole -j$threads --btf_features=default,reproducible_build --btf_encode_detached=$outdir/vmlinux.btf.parallel.reproducible $vmlinux &
 	pahole=$!
-	# Wait for threads to start, then count via /proc/$pid/task.
-	# Using /proc instead of 'ps -L -p $pid' to avoid ps output
-	# parsing ambiguity.
-	sleep 1s
-	nr_threads_started=$(ls /proc/$pahole/task 2>/dev/null | wc -l)
-	nr_threads_started=$((nr_threads_started - 1)) # subtract main thread
 
 	expected_threads=$threads
 	[ $merged_cus = 1 ] && expected_threads=0
 
-	if [ $expected_threads != $nr_threads_started ] ; then
-		error_log "ERROR: pahole asked to start $threads encoding threads, expected $expected_threads, started $nr_threads_started"
-		test_fail
-	fi
+	# The worker threads appear after an initial serial CU scan,
+	# which takes longer than a second on slow hosts (measured ~2s
+	# idle on a VisionFive 2, more under parallel test load), so
+	# poll for them instead of sampling once after a fixed sleep.
+	# Count via /proc/$pid/task, using /proc instead of 'ps -L -p
+	# $pid' to avoid ps output parsing ambiguity.
+	nr_threads_started=0
+	for try in $(seq 1 60) ; do
+		[ -d /proc/$pahole/task ] || break
+		nr_threads_started=$(ls /proc/$pahole/task 2>/dev/null | wc -l)
+		nr_threads_started=$((nr_threads_started - 1)) # subtract main thread
+		[ $nr_threads_started = $expected_threads ] && break
+		sleep 1
+	done
 
-	verbose_log "$nr_threads_started threads started"
-	wait $pahole
+	# Exited before sampling (small input, fast host)? Count is
+	# stale: reap it and judge by exit status.  On a mismatch kill
+	# and reap first, so cleanup cannot delete $outdir under it.
+	if [ ! -d /proc/$pahole/task ] ; then
+		wait $pahole
+		pahole_rc=$?
+		if [ $pahole_rc != 0 ] ; then
+			error_log "ERROR: pahole -j$threads exited with status $pahole_rc"
+			test_fail
+		fi
+		verbose_log "pahole -j$threads exited before $expected_threads worker threads could be sampled; skipping the thread count check"
+	else
+		if [ $expected_threads != $nr_threads_started ] ; then
+			kill $pahole
+			wait $pahole
+			error_log "ERROR: pahole asked to start $threads encoding threads, expected $expected_threads, started $nr_threads_started"
+			test_fail
+		fi
+		verbose_log "$nr_threads_started threads started"
+		wait $pahole
+	fi
 	rm -f $outdir/bpftool.output.vmlinux.btf.parallel.reproducible
 	bpftool btf dump file $outdir/vmlinux.btf.parallel.reproducible > $outdir/bpftool.output.vmlinux.btf.parallel.reproducible
 	verbose_log "diff from serial encoding:"
-- 
2.56.0

