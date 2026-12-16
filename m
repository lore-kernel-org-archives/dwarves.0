Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.211.166.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431593;
	b=oBkJTDHjZeRcTQhKBwBEk8SLDKwqfYlxlcetTrpkhszfby5ZjVKaRVXewZGEy2ca3Jj7
	 lu1hlTkPmcIBwY5DvrZBhYoCW1yFdHYFSiBR+XiWvzvY2Zg31UPMl+K0CBXSmvtnMqSsy
	 1OeC23erhMqrpqvuDaq8DiNOPuoFZ6UHp0Ca5tT7+UcMWWEvJZ9OkdMfZmoPykSYyZgp8
	 GLDL7yP+z4BOdFRMEJrxP3gzBJVwsEzm0MGvPMJqMvjTNwkEKE55lqyPTUhTBnr8Vdj6V
	 0Kw7q4XkyvNZ90fbFYupt78Pi+2ajbT5wMeg/2NtpyRc1egkUOWE2i6B627SHgGAv7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431593;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ogUiVI6uOMvA8oAnDrAdvg12BqG135tAnzFRq5nd8Bw=;
	b=rxplBRTu1DAaq96jZ8dqjNtJ9PHRWEA8G51hoy6e6ooGmjyLjXKA3SG+hIO9hhVx/whH
	 GREBQdbdUmwhv0+vTHS5eyeN3JI3pBtx3e6mpmgmWUsQkiXp//Axyv3WAn5XJ9RgrfGkJ
	 GlXHCq2t0G4peJTo+y5p26V6C2EN1Rjs4TJXNX/zy+ytfWThlwm7AKPnGRYeU6ACrZuv0
	 V7p/Lc7ROZT3jGbJUWkz+JijNdrtNifXR5BfpUfxXUXm0F1KCqj0oZSu3HOQ/3ZrDdmec
	 6o4yK9JBEq3wdsNcdh+ufGIqyslS7eRwqHxRnAtagyYMSj7cCGAGZWiAlZ5w7X+o24Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gentoo.org;
	spf=pass smtp.mailfrom=gentoo.org;
	arc=none smtp.remote-ip=140.211.166.183
Received: from smtp.gentoo.org (woodpecker.gentoo.org [140.211.166.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71014606A320
	for <dwarves@vger.kernel.org>; Wed, 16 Dec 2026 14:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71014606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gentoo.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gentoo.org
Received: from localhost (gentoo.cern.ch [IPv6:2001:1458:202:227::100:45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: amadio)
	by smtp.gentoo.org (Postfix) with ESMTPSA id 489DA342BCF;
	Wed, 16 Dec 2026 14:33:12 +0000 (UTC)
From: Guilherme Amadio <amadio@gentoo.org>
To: dwarves@vger.kernel.org
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Guilherme Amadio <amadio@gentoo.org>
Subject: [PATCH 1/2] CMakeLists.txt: Install the libraries into CMAKE_INSTALL_LIBDIR
Date: Wed, 16 Dec 2026 15:32:44 +0100
Message-ID: <20261216143245.307659-2-amadio@gentoo.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216143245.307659-1-amadio@gentoo.org>
References: <20261216143245.307659-1-amadio@gentoo.org>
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

Commit 0612877facbf ("CMakeLists.txt: Remove custom `LIB_INSTALL_DIR`
handling") removed the definition of LIB_INSTALL_DIR, but the install
rules of the libraries still use it. GNUInstallDirs does not set it, so
unless the caller passes it, their destinations are empty. CMake 3.14
and later then fall back to CMAKE_INSTALL_LIBDIR, but older versions,
which cmake_minimum_required(VERSION 3.10) accepts, fail to configure:

  install TARGETS given no LIBRARY DESTINATION for shared library target
  "dwarves".

Use CMAKE_INSTALL_LIBDIR in the install rules, and set it from
LIB_INSTALL_DIR when the caller passes it, as the %cmake macro of RPM
does, so that the libraries go to the same place as before. Also remove
a duplicate install rule of the dwarves library.

Fixes: 0612877facbf ("CMakeLists.txt: Remove custom `LIB_INSTALL_DIR` handling")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Guilherme Amadio <amadio@gentoo.org>
---
 CMakeLists.txt | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/CMakeLists.txt b/CMakeLists.txt
index bff332c..62a076b 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -21,7 +21,14 @@ else()
 	LINK_DIRECTORIES(${LIBBPF_LIBRARY_DIRS})
 endif()
 
+# Use LIB_INSTALL_DIR if specified, for backward compatibility
+
+if(DEFINED LIB_INSTALL_DIR)
+	set(CMAKE_INSTALL_LIBDIR "${LIB_INSTALL_DIR}")
+endif()
+
 # Use the standard library installation directory
+
 include(GNUInstallDirs)
 
 # where to look first for cmake modules,
@@ -218,8 +225,8 @@ target_link_libraries(syscse dwarves)
 install(TARGETS codiff ctracer dtagnames pahole pdwtags
 		pfunct pglobal prefcnt scncopy syscse RUNTIME DESTINATION
 		${CMAKE_INSTALL_PREFIX}/bin)
-install(TARGETS dwarves LIBRARY DESTINATION ${LIB_INSTALL_DIR} ARCHIVE DESTINATION ${LIB_INSTALL_DIR})
-install(TARGETS dwarves dwarves_emit dwarves_reorganize LIBRARY DESTINATION ${LIB_INSTALL_DIR} ARCHIVE DESTINATION ${LIB_INSTALL_DIR})
+install(TARGETS dwarves dwarves_emit dwarves_reorganize
+		LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR} ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR})
 install(FILES dwarves.h dwarves_emit.h dwarves_reorganize.h
 	      dutil.h gobuffer.h list.h rbtree.h
 	      btf_encoder.h config.h ctf.h
-- 
2.56.1

