Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.211.166.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431597;
	b=B4GnPVj9fJio2qysM+jX8gN/6FDAzx3dvRvfmKckwHCpwJrsgr0PIBoPM4SS+R+OPS+W
	 xZSZSsQofl2munnwNO18SpVh30ZHsH+CzaMm65Ird3iCGVlNH8M/v7HepyP1J1Edx1T9n
	 BADtWACMh/4sZ5WdqMZ7LEgTevYu3ANq8pHF9nPmn3ILLpO296pNOvxX4/IMoBW1EDXRQ
	 MQuTWlEgwvM9QIXIKLRm1XGgrfhQ/pJGXHQK4WiT3oMMYV2MhhQb0cx5GcakxWWuXl83M
	 h6/a+N2ZsgbIZ0u4EVGAT4B7CyIFsRnTXypMX0rhdKV5/SS/DfjqKTBCwH4t8soh6hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431597;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gTM3HZXu/qWzjZjFLUR9C/n8vEPpPuAFDV7Gy2FR2Mk=;
	b=C6+zUdE2imqxI/us4b2cW82DyW1qDbiNvEqy6L6V8WczE6l5IzQIIK7YWl7UkcVyqBL2
	 pZ/Gj2Q7BsQcQX928acGARqQzIrdpyW6wgLsk/wNCFB34py/B/QsuHPVTqkUpoaOqO1OX
	 2PtR5zDfDVdbihljIFrI/blLMhNcPFC5ihTjKGkHgqlNmcAAKuvQ3OhxIvllE9gWKjFuQ
	 DVUY5iedMhdKmnJbgjrRii9sMqFZFXn60+iTmWsOZougs+lsDtllZOe1w5OiXxu0Rbh7X
	 uR91qs6L22gHnJm7PS1hZJw/AHW0zD5Az5Sj1F9vUiQH0ryviZ/q//AFTU+tEJh/h0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gentoo.org;
	spf=pass smtp.mailfrom=gentoo.org;
	arc=none smtp.remote-ip=140.211.166.183
Received: from smtp.gentoo.org (woodpecker.gentoo.org [140.211.166.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E34E8606A31D
	for <dwarves@vger.kernel.org>; Wed, 16 Dec 2026 14:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E34E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gentoo.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gentoo.org
Received: from localhost (gentoo.cern.ch [IPv6:2001:1458:202:227::100:45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: amadio)
	by smtp.gentoo.org (Postfix) with ESMTPSA id 286C9342965;
	Wed, 16 Dec 2026 14:33:16 +0000 (UTC)
From: Guilherme Amadio <amadio@gentoo.org>
To: dwarves@vger.kernel.org
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Guilherme Amadio <amadio@gentoo.org>
Subject: [PATCH 2/2] CMakeLists.txt: Use GNUInstallDirs for all install destinations
Date: Wed, 16 Dec 2026 15:32:45 +0100
Message-ID: <20261216143245.307659-3-amadio@gentoo.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The programs, headers, man pages and runtime files are installed into
absolute paths made from CMAKE_INSTALL_PREFIX. Thus the
CMAKE_INSTALL_<dir> variables of GNUInstallDirs have no effect on them,
and "cmake --install --prefix" moves only the libraries.

Use the GNUInstallDirs variables, which are relative to the prefix.
Their default values give the same paths as before.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Guilherme Amadio <amadio@gentoo.org>
---
 CMakeLists.txt | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/CMakeLists.txt b/CMakeLists.txt
index 62a076b..b381c28 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -223,24 +223,23 @@ add_executable(syscse ${syscse_SRCS})
 target_link_libraries(syscse dwarves)
 
 install(TARGETS codiff ctracer dtagnames pahole pdwtags
-		pfunct pglobal prefcnt scncopy syscse RUNTIME DESTINATION
-		${CMAKE_INSTALL_PREFIX}/bin)
+		pfunct pglobal prefcnt scncopy syscse RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
 install(TARGETS dwarves dwarves_emit dwarves_reorganize
 		LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR} ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR})
 install(FILES dwarves.h dwarves_emit.h dwarves_reorganize.h
 	      dutil.h gobuffer.h list.h rbtree.h
 	      btf_encoder.h config.h ctf.h
 	      elfcreator.h elf_symtab.h hash.h libctf.h
-	DESTINATION ${CMAKE_INSTALL_PREFIX}/include/dwarves/)
-install(FILES man-pages/pahole.1 DESTINATION ${CMAKE_INSTALL_PREFIX}/share/man/man1/)
-install(FILES man-pages/pfunct.1 DESTINATION ${CMAKE_INSTALL_PREFIX}/share/man/man1/)
+	DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/dwarves)
+install(FILES man-pages/pahole.1 DESTINATION ${CMAKE_INSTALL_MANDIR}/man1)
+install(FILES man-pages/pfunct.1 DESTINATION ${CMAKE_INSTALL_MANDIR}/man1)
 if(Python3_FOUND)
-	install(PROGRAMS ostra/ostra-cg DESTINATION ${CMAKE_INSTALL_PREFIX}/bin)
-	install(FILES ostra/python/ostra.py DESTINATION ${CMAKE_INSTALL_PREFIX}/share/dwarves/runtime/python)
+	install(PROGRAMS ostra/ostra-cg DESTINATION ${CMAKE_INSTALL_BINDIR})
+	install(FILES ostra/python/ostra.py DESTINATION ${CMAKE_INSTALL_DATADIR}/dwarves/runtime/python)
 endif()
-install(PROGRAMS btfdiff fullcircle DESTINATION ${CMAKE_INSTALL_PREFIX}/bin)
+install(PROGRAMS btfdiff fullcircle DESTINATION ${CMAKE_INSTALL_BINDIR})
 install(FILES lib/Makefile lib/ctracer_relay.c lib/ctracer_relay.h lib/linux.blacklist.cu
-	DESTINATION ${CMAKE_INSTALL_PREFIX}/share/dwarves/runtime)
+	DESTINATION ${CMAKE_INSTALL_DATADIR}/dwarves/runtime)
 
 # ── Test and coverage targets ────────────────────────────────────────
 
-- 
2.56.1

