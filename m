Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.211.166.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431584;
	b=Xkaai8Bks+lD2rqH0lpvtuwxZBH93Jxmsq7dvJhiLP3T5nXPpeQyyKCuuEJbWMn1al0L
	 ZlAdUR1A3BrGwYdRDNoHr9tvwBHKJ5TFpS3M12bjcTMuZJ/ilBp26JnGg3jml3Z9gxHWy
	 mSk0LeJjQ5qzitkktgtaUy9YuUh+kNJxR7M541EeYjTuIId4v1HhRYLtegyqqijwbiqjP
	 Aqr0n/CwadMqjIRauTMc9dAGksO4lnKaM97QnXDqk22qqDMpX9ThcSh5VESKo/RRfoLQZ
	 bNjIDBoBRK05SZ6zU5Z0QXSRpf3cLpdI1Z/sUBZ7wVA5dEZA95ptK09Lq0bQUNuWvpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431584;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sygHP/TCcNiKhrJLwtkyP73lb/LLs7co3kGdaC2H/5c=;
	b=eKTgCDVJ4W9uJS60bhq/8oEa6N22BivNhxZWML9eEU0X7iL205B3vaPjcKlwM0vOfCQ7
	 6YBy1ZlkNs3RZh/FJNqyh25l3TwX6odP3bFATKeCLHYPcaD5T+CMIgqriv1oTI8CyJMQ2
	 cT4+m/VILIyGPfVxVNBiVt1PhNQfflvyxiLW5dQ6G5NVU5jT0M9l+vvLUTeIEYlpo6IT5
	 7fzliCAyo6+mqThJ8DNIV+boR41zPtfoDYbYoG18xUDoYORKVcqCIU0FIhCc4bQx/PNiB
	 4L7r5X+vpzVkHjHit+ncCvOeUK+RwjAs2H+POYxnD5DnVmuftkCFbWlZnsXJbn4ofAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gentoo.org;
	spf=pass smtp.mailfrom=gentoo.org;
	arc=none smtp.remote-ip=140.211.166.183
Received: from smtp.gentoo.org (woodpecker.gentoo.org [140.211.166.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D531606A320
	for <dwarves@vger.kernel.org>; Wed, 16 Dec 2026 14:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D531606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gentoo.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gentoo.org
Received: from localhost (gentoo.cern.ch [IPv6:2001:1458:202:227::100:45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: amadio)
	by smtp.gentoo.org (Postfix) with ESMTPSA id 912CA342965;
	Wed, 16 Dec 2026 14:33:03 +0000 (UTC)
From: Guilherme Amadio <amadio@gentoo.org>
To: dwarves@vger.kernel.org
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Guilherme Amadio <amadio@gentoo.org>
Subject: [PATCH 0/2] Fix libraries installed directly into CMAKE_INSTALL_PREFIX
Date: Wed, 16 Dec 2026 15:32:43 +0100
Message-ID: <20261216143245.307659-1-amadio@gentoo.org>
X-Mailer: git-send-email 2.56.1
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

Hi Arnaldo,

I'd like to make a few contributions to pahole, as I discussed with you
offline. So, to start, I'm sending you these two small fixes first. The
two commits below fix the installation paths by using the variables from
the GNUInstallDirs module from CMake, and stop ignoring the old
LIB_INSTALL_DIR for backward compatibility. In the future, after the
spec file and other distro packaging is updated, that can go away,
leaving only CMAKE_INSTALL_<DIR>, for <DIR> in <LIBDIR>, <DATADIR>, etc.
On GitHub, the problem being fixed here is reported at
https://github.com/acmel/dwarves/issues/48.

My plan for later, which I'd like you to comment on, is to modernize the
CMake build system (replacing variables with targets, etc), and connect
the tests to the build using CMake's own add_test() command, which then
will run with a simple "make test". If you are interested in this kind
of work, then I will gradually send you patches to do it.

Best regards,
-Guilherme

Guilherme Amadio (2):
  CMakeLists.txt: Install the libraries into CMAKE_INSTALL_LIBDIR
  CMakeLists.txt: Use GNUInstallDirs for all install destinations

 CMakeLists.txt | 28 +++++++++++++++++-----------
 1 file changed, 17 insertions(+), 11 deletions(-)

-- 
2.56.1
