Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402137;
	b=JIxs+STWuLY3rta/b1QqWo+RlLB/Wd9gIrmKHnPYvkJdxHGoHq+qIiBFyK8FdOfqH+ak
	 hD0lV+nkEH4zXDu5JXhbv3WCulk/TznJ7hr2xxxKxAA2TF0K3e7hFnoekgU/vTDgagE6d
	 W5W7ZKxgj4FM0bYTlcGlV1pXpoBh67N10yMgI/5dUwt4/7u9iX5PDOKX1fyUhCXKB2thj
	 jOoskriW3Smy2gdqSoQ6ahl5/sRdDt3qeQqD8qR7eVqJaQKTnsrhjz4mhOK0SzJhNWLzQ
	 DODeH6v/pD7B/isC6X2ajC8BScb2JTux9IOLDSJzI7WqaXcDu2mlAH6zhgD309coNGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7kGVwOVNNRVcC/7dRlrxK4+uNzA3p49r1inqow2yuhA=;
	b=CsalAflavU9EXCPGDnK27T2mnGMZ82W9nlNmDyHntQCQ904KyNFBdvOsAkVOEirpwJey
	 lPnzm0hTlpfMy/F2wkZDZgT2pQ90p6IfCoIfovkY5OBg1ahYvIKX6pqpK9qeLYzU7yokE
	 5PSQUWS9jOBVFgBRGu2R7F+nxLsaIfgtisZFwbA3UUnJgJoYtTfqZ+O3Jm2vulPsfL4Au
	 1zF/+CGj77sP0w923Wlbeeg47A3aDFP7Kax8Ipk8/upq99Ef445bSLoi45wt8GFf74G6Q
	 b2GkdwxfFLd0pltKciSap3IDKe3x5cE/rZYnjh6R+WBHVwl2whIZifEvk3ltprlFsqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LVBjPCuy;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46EA606A31A
	for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 20:08:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A46EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LVBjPCuy
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c5c110dab9so3856450e87.0
        for <dwarves@vger.kernel.org>; Sun, 27 Dec 2026 12:08:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798402135; x=1799006935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7kGVwOVNNRVcC/7dRlrxK4+uNzA3p49r1inqow2yuhA=;
        b=LVBjPCuyDswtwkxzzCkZwkpqrvTaUMq6UKpQh+3Hz1pu8P5iiMJK3KoSffM3Z9j1py
         w06bHhBorphijvuMgJjoOzVz3/lQuWqdE3FFJJsxxbDr122iCxBZUwZ04mKL2zy6rKzZ
         stxVi5l/Z4gGvL0A+YM24FNhUpWQIPLwoVYc06Se9dAZm8/3p1WtX6DiUBY4QP8KDpIP
         7LgH18Tl+Pv6imhB8lhYytXvwHr4ytiEJ+KXH3Ux79LobQCuGQTtKBNX7B5BpqeJ2G86
         x4DSjBy7KNTWgtDU3zQJncTt5sSCsG8rnjZqoC5yhLskCbz+F9v10rI+giKCZPfjAQTZ
         yrRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402135; x=1799006935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7kGVwOVNNRVcC/7dRlrxK4+uNzA3p49r1inqow2yuhA=;
        b=Hx8h3nN/b0MZQ37ePE+8tm1zT5TWSfR/7Jj0EsoZHm4PmnKKi61R8U7YvphSVaZonC
         ut15/Cb4OWp8VWFlpZNXlWLYDBZ8gOPdozQ285p5Ne6eOHqAdQgywLsq7tlq/LvKJeue
         ElwSMKMTsUeSt5w/j7wV3aKE9DRJtxAzau3+riWvywitQs3wcM8RvqG/GgaLzMp1qeuX
         98jt5AyiPfUPs2Ng5gzQp4fUN08/iTAnpPoMGbfPq/cG38oGQsWt+JHJlWrdGwLR6Idr
         01vfeJDwA3enCpFb1/bGHz2gbqeN5uK6MSPf0X+gzgBZiKGuEP1W/nWT5XgcOFGBoU88
         qlng==
X-Gm-Message-State: AB4q+uFGIpQnMYBmamHyobVmfQb1DyoyKuNry76IxEjJt8/P8w8rtQO8
	MAO2cEKold1k/SG8mSmpCjyd4LOoXOa2PME1P9lVJ6C/DEPck/s7hd4oVdGeINn29r8=
X-Gm-Gg: AZFdTZd6h95uVfXV2DyDS+woDA0U8zE5ijrG0zt/FJEO/AJk9tstg89dUn1XPKq1UhD
	7hDm0964OLY+1l85FWmbF8oQXTMWhtywaFDmwn8TSvyp3BIR53KueQRTU/iFcxTKJt/U2Gvdmyq
	FiIp9JUf8Qf43JirYthvAmkOMAJIE1bJcokEjc5sxW2xVvB2INgbGg2ySUnte+BvkrRwoLZE5Mu
	s8xlWCLqQFF9qkH0mtgXJkRDbsWOtxW61aRsu5cuxEVDc0gaNsn8+0y6sTOs+RT1039x/Gcq+ks
	/ro0N+Bj47jYXfd2MxznEN+qoWFPUH/8D6Xc/MOzJ6ypsmH57fkMays3g6yMv6T23rzGOXTWh+2
	uowr9gv8Tj7HflZztIz0IaUNjD28OmMR7OKpTflvv0oSHMrcNiv7+GL8y7gl4FRacILpVU03+dJ
	aovBigYhLFwB5gxVHMpxZXd1sPAD3ZP3e7Xxbp2fehgJ4Ie70BiJf2jka/5/x2xtS1+X7Wxqs5W
	cMm9YogJyDTQWRwrLcuoUDf6dPrtG2WAJ47xQBEl3tiTCUW5ubXlu6B8zz9d7gbE5vnf4CoKEJo
	wVuzJPJkXTbh9PR6C6icYV64NC0tiT+60UXIm2PMX0W+1+lkSAWNE9qEKabHQagHQrUjOkwYVId
	y90eoxNPVkyNsjcTxhIjBwVqwzlV53mdL4KYcZVNMbUMRhLTI0RKV
X-Received: by 2002:a05:6512:2216:b0:5c5:85b8:2df8 with SMTP id 2adb3069b0e04-5c5a3ae5a61mr3453931e87.7.1798402134485;
        Sun, 27 Dec 2026 12:08:54 -0800 (PST)
Received: from localhost.localdomain ([80.247.205.32])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5dd1325e0sm1603440e87.53.2026.12.27.12.08.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:08:54 -0800 (PST)
From: Ichimoku Kagenou <elmokinghamae259@gmail.com>
To: dwarves@vger.kernel.org
Cc: acme@kernel.org,
	almagui@kernel.org,
	linux@alanderk.com,
	Ichimoku Kagenou <elmokinghamae259@gmail.com>
Subject: [PATCH 2/6] dwarf_loader: Sort only non-static data members in type__sort_by_offset()
Date: Sun, 27 Dec 2026 15:08:30 -0500
Message-ID: <20261227200834.94025-3-elmokinghamae259@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261227200834.94025-1-elmokinghamae259@gmail.com>
References: <20261227200834.94025-1-elmokinghamae259@gmail.com>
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

type__sort_by_offset() walks namespace.tags with
type__for_each_data_member() and casts current_member->tag.node.next
unconditionally to struct class_member * without checking that the next
entry is a DW_TAG_member.  When a type also holds DW_TAG_subprogram
methods, template parameters, or inheritance tags, it reads a bogus
byte_offset from another tag type and reorders data members around it.
In a Rust object compiled with rustc 1.101.0, method sum_fields (placed
after all fields in DWARF) was moved between fields b (0) and d (8) in
pdwtags output.  The goto restart loop also degrades to O(N^3) on
reverse-ordered lists.

Replace the bubble sort with a stable O(N log N) qsort over
(byte_offset, original index) for non-static DW_TAG_member entries only.
Placeholder list_head markers keep all non-member tags and static
members in their original positions.  Return early without allocating
when members are already sorted.

Fixes: c4eb1897d1f3 ("core: Check that we're adding DW_TAG_member sorted by byte offset")
Signed-off-by: Ichimoku Kagenou <elmokinghamae259@gmail.com>
---
 dwarf_loader.c | 72 ++++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 61 insertions(+), 11 deletions(-)

diff --git a/dwarf_loader.c b/dwarf_loader.c
index ed4ab98..3490308 100644
--- a/dwarf_loader.c
+++ b/dwarf_loader.c
@@ -4807,31 +4807,81 @@ static bool cu__language_reorders_offsets(const struct cu *cu)
 	return cu->language == DW_LANG_Rust;
 }
 
-static int type__sort_by_offset(struct tag *tag, struct cu *cu, void *cookie __maybe_unused)
+struct member_sort_entry {
+	struct class_member *member;
+	size_t		     index;
+};
+
+static int member_sort_entry__cmp(const void *a, const void *b)
+{
+	const struct member_sort_entry *ea = a;
+	const struct member_sort_entry *eb = b;
+
+	if (ea->member->byte_offset != eb->member->byte_offset)
+		return ea->member->byte_offset < eb->member->byte_offset ? -1 : 1;
+	if (ea->index != eb->index)
+		return ea->index < eb->index ? -1 : 1;
+	return 0;
+}
+
+static int type__sort_by_offset(struct tag *tag, struct cu *cu __maybe_unused,
+				void *cookie __maybe_unused)
 {
 	if (!tag__is_type(tag))
 		return 0;
 
 	struct type *type = tag__type(tag);
-	struct class_member *current_member;
+	struct class_member *current_member, *tmp;
+	size_t count = 0, i = 0;
+	uint32_t prev_offset = 0;
+	bool need_sort = false;
 
-	// There may be more than DW_TAG_members entries in the type tags, so do a simple
-	// bubble sort for now, so that the other non tags stay where they are.
-restart:
 	type__for_each_data_member(type, current_member) {
-		if (list_is_last(&current_member->tag.node, &type->namespace.tags))
-		       break;
+		if (current_member->is_static)
+			continue;
+		if (count > 0 && current_member->byte_offset < prev_offset)
+			need_sort = true;
+		prev_offset = current_member->byte_offset;
+		++count;
+	}
 
-		struct class_member *next_member = list_entry(current_member->tag.node.next, typeof(*current_member), tag.node);
+	if (!need_sort)
+		return 0;
 
-		if (current_member->byte_offset <= next_member->byte_offset)
+	struct member_sort_entry *entries = malloc(count * sizeof(*entries));
+	struct list_head *markers = malloc(count * sizeof(*markers));
+
+	if (!entries || !markers) {
+		free(entries);
+		free(markers);
+		return -ENOMEM;
+	}
+
+	type__for_each_data_member_safe(type, current_member, tmp) {
+		struct list_head *prev;
+
+		if (current_member->is_static)
 			continue;
 
+		entries[i].member = current_member;
+		entries[i].index = i;
+		prev = current_member->tag.node.prev;
 		list_del(&current_member->tag.node);
-		list_add(&current_member->tag.node, &next_member->tag.node);
-		goto restart;
+		list_add(&markers[i], prev);
+		++i;
+	}
+
+	qsort(entries, count, sizeof(*entries), member_sort_entry__cmp);
+
+	for (i = 0; i < count; ++i) {
+		struct list_head *prev = markers[i].prev;
+
+		list_del(&markers[i]);
+		list_add(&entries[i].member->tag.node, prev);
 	}
 
+	free(entries);
+	free(markers);
 	return 0;
 }
 
-- 
2.47.3

