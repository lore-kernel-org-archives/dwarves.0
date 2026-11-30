Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796064418;
	b=krqXW7c2/5n74uI+qpAAbdm9YehNK2wSDTCvCop8kvRE1NQ4QoopQTBJAkMe3vQoxvYe
	 pQX3LUdiW/k/pHqzGYNQDJkt8f8UJMS5A9McD55Y+BIvxP6GqH9Pe+gXKXNEyT28wdt/N
	 smWEAnkKmOz/zlm+EzTjy54H1ggUInIW6KRbzwCIdli4GzlE9W4pwts8mCu3Mnik9nVDh
	 M+UtJjxOpp8PX825MKBGyoqXe+ic/e/IO/cZsxrcgkLi8wY2nvHYmdHyX7JFvnAhCq4+h
	 xyXbsGIgkIRcDaTh9ZEG5lvv9TIVblZxGbiW4YotfBYmPiTjnh+UE1L70Y6dVkDZDVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064418;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID;
	bh=s2fYPyQwP6IQxS+I5lDYU8dMcGE6wF9LLysKNj0HnJE=;
	b=WL3CoEkDelkOLHPUDcXfzeFYkj5U+EKJ6esXgWV3SRDygy3ZE02kDLI6y0i8nN6BZ+HS
	 kOrmo7awjZg/k9UNe2x2aaOcXpRVTGLi+E7kxb/kMfbaHevsozbT69Gu89ebAFqqvvI7P
	 zqnJLimUraRsEPmwrnzfSHbHZAh6wBgFvKsGXqR7zoTBg1IfqVXmeprnjC9kN03x4c2Tt
	 eXDBbLkJEG1rrH82pn7kPncu8C3RQk/wqUBSLULOY9ymlbx3b09To37yzwXx0S91OtaKF
	 yckmKR8l5XRytoM4mLb68TpxkdeWzn9c0zVMgKys8LwjknS0WctnEfVXNrIap1PJgMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=KtuM+Nav;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=FNgCIBQC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F44606A32C;
	Mon, 30 Nov 2026 18:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49F44606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=KtuM+Nav;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=FNgCIBQC
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUBitIc2627009;
	Mon, 30 Nov 2026 18:46:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=corp-2026-11-19; bh=s2fYPyQwP6IQxS+I
	5lDYU8dMcGE6wF9LLysKNj0HnJE=; b=KtuM+Nav5L6MbeDpR6cbMQoKHjnbIRC5
	K2vy4wHJ2epaKuuzZybrzsQ5g5dK3xo8vdQUhBTFz3hJ9CLLg+32SM07cOZWeJEu
	5vQz53wU5RpyXjuA673u/X4YPbRcIeeH/L4OzHlLqkVI20gJfhImxLprV+CFSisY
	eXm5+R+UQvbL3hSWlmPLSL4FKWOnzPiF6ShEoD5G1HVlw5iPDy/mV50UTBFcukPL
	BUjMkJceKq8ASNlRLZ+RXJXbz7DuZS0pQHw/MmMM4oi0EKYIFf7QJa6b8KF67B+f
	uIoB9lS2G+zXwoHGIiyP4As6fg/lHTdWcbBH/3MOtATdugQocVf7NA==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4j7nr1j9r0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 18:46:52 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUHn40b1780260;
	Mon, 30 Nov 2026 18:46:52 GMT
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011007.outbound.protection.outlook.com [52.101.52.7])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4j9cmc5kc1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 18:46:52 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mhhBVzUOUb0ZlRYyxG2DMApG2nqlS45MxrrI4DjkCQVrzXvsmcOTUeMpmTpu4At4Irra0/zdQGgLUuIM1J3IgFsUvwXBqztEXnUII3/yWI0sroq5qeuEeZhHLf18dohEhSN8sKOoJuKbhga7asNAVkrdW50s/c8F5z3yrw/NhXc0yE/dZ5tE5kh+zS6UBenGCDw4bfD9/YOLLpBYGFMUwMsEIMnk6y3QhT/Gm/apU02XKjbaZYSIa4F5BRxZtj7nT5h9Hw21bSKYOAMvyct7Kl0rUcbJ317lo4PF8FjfvETdwpo19exr0WI94Yz3t+3IudG/AX97IsU7q/lEewmiuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s2fYPyQwP6IQxS+I5lDYU8dMcGE6wF9LLysKNj0HnJE=;
 b=Jd1SRCxLEJS3X7rsqYFM1fhQKGsY9aMepuW/pWQrZehYmGyhq6+r5VUnT1qD3MMRutgQOavRLR6Kan0T3jHm4hDlm4WIE8iZf40MghqmddiVZZbkhW+pnTHILpoUk4l1aksBTvCMLpEp4zvCGhzEJxiUHtmHY0SlBRQiE7f2dsV9o7Mx0PsRvOESi/VDzTDDQ0y2Lqu3Sv9VAoS8iwMA9ODRVI9wYxKhPZqOdWChuPhGLiPgV4mwOak8XqZbE+WJR29C2yMDvCChWHuvxQYWpWPwhCY3NtmwwsNwCZCMHIofNV4iXQhofBlxlKyh1qfLvYH1uTgko6YpAW0smCjp2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s2fYPyQwP6IQxS+I5lDYU8dMcGE6wF9LLysKNj0HnJE=;
 b=FNgCIBQCsUZ4+MmlT43THloJrDA6tFMXgM1wGxn1o5fDUfjFAjexdNxWA+m3sE4WBetkkMDFOQxzxV7IT0OinjE/14UiL9r4LaoVtPVsbQTeAWDTPes1Pyh3JK9G/Fz38yukuE+v9HiRREDxglwqVRnE7PsmtCEP7C+PqQ4Z0yM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by DS0PR10MB8102.namprd10.prod.outlook.com (2603:10b6:8:202::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 18:46:47 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 18:46:44 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: dwarves@vger.kernel.org, linux-debuggers@vger.kernel.org,
        Stephen Brennan <stephen.s.brennan@oracle.com>,
        Alan Maguire <alan.maguire@oracle.com>
Subject: [PATCH dwarves v2 0/2] Fix DATASEC assignment for global_var VARs
Date: Mon, 30 Nov 2026 10:46:35 -0800
Message-ID: <20261130184641.84850-1-stephen.s.brennan@oracle.com>
X-Mailer: git-send-email 2.52.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH7P220CA0120.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:32d::22) To SN6PR10MB2557.namprd10.prod.outlook.com
 (2603:10b6:805:3f::22)
X-Mailing-List: dwarves@vger.kernel.org
List-Id: <dwarves.vger.kernel.org>
List-Post: <mailto:dwarves@vger.kernel.org>
List-Help: <mailto:dwarves+help@vger.kernel.org>
List-Subscribe: <mailto:dwarves+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dwarves+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dwarves+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|DS0PR10MB8102:EE_
X-MS-Office365-Filtering-Correlation-Id: aac480f8-1261-4640-b6d6-08df4f1247a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|56012099006|10067099003|261102123227099003|261022075727099003|261021121427099003|261021123027099003|261026121527099003|261009223027099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	nWl8IVQpcU2FJTVR4R7BF6nPAISstYRJn5KKKD9uIoUuytkd+wCJ6vUreFBp/sVT+bXarZEDQejQdd4i+l8ikDWeN6PME7AhL+xkPukQcf7j0GW13P815kj+uWSxrk7WZVEuHyxFeQJ6YnJwwsU4k/B47EfeYUuAmvpl8VyscDc+JS6+jO0DCR/HvtGUMYUO1dye7Ph7a0BupvQp23zYgdNxqBD1R5HbCfOO6PP3Bgmqn+/oUwnRtQvn9tLfjaVevJwmTl6QsJWx9brbo6Rl/srEkX557eFcb/P5VOtiBXqR35ROM6Dg1JQeIpivvMbMAGkYlZil5JYeADGo8s4WuBSvhu+pVN7EsHzHL6oSBkokMJ/NCLgMqt8jeFFumo5M+cbwlrOqqYCV3uz3xWcXOcsH+08tBKF+kBCL0Jr+95MNVQeRlLfVt5SeK6A+q/1Ya5E5tj+LRzS20Hrn7tF2eme4nR5YFuQayB/XLm4ZEMwBYHsLmi5suaCL56xEKc7Q9obSKYTtaEvO3dNzR0kP8roMFzlFK8bt7r8kytOVXGq+LsBwZUD1FOxSLMIOBALqTm5R1vml0JqPswA0K//xQ31xEa4iJPcy4hl1el7xvZGVQRGbjbFbmENHaWDI1OgM
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(56012099006)(10067099003)(261102123227099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261009223027099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?r427HuNFA06wH2PAPYqDi7hN+7qNCvXovHgXGuNv9W0agkkQo3+XZutSwF6G?=
 =?us-ascii?Q?U5ILwRMZhgUFRvfD4Df7qPrXHWk9KdY+a5I37bVRIUAzINmlHvYZZVyzYC3h?=
 =?us-ascii?Q?F8e6LsqJ7c2ckQCgR8aT8BFZGKZLABKhixheT2Nny3LH0L2e6GgFTjQxPNOP?=
 =?us-ascii?Q?0zQeIwK0YPrwECWU/WhKFxnasVBJVMpEp/KY2Rjf28es1dLV34k/WKedUKh2?=
 =?us-ascii?Q?11ZD+yHaX9ib6dKZzCRb2Mr957/RRZPZlfw90XDxOXuUnmHMeFjYoxjtEQdM?=
 =?us-ascii?Q?t5PDtkSvu52vBnSYyb4ZIIzHwOEXF7hg9laetsyc1lmtjy8V+vJVQTH+8818?=
 =?us-ascii?Q?pZhP605z0BLH0IlpEzUF0gOhLY7Cycn91Y1UEvvZlmxTddNUvJwOrjibuS1Q?=
 =?us-ascii?Q?xSl3wOTMZW2cEqNXk1/uqq7gC51j91H6k+dHUQ3A/jVht99kMnDt0tXgFzIO?=
 =?us-ascii?Q?eO7p0LQ2Y8Ub0d5UQQHoNv1vVYHu+Kfpnbnlgdo5r3DIqMYdLPdC/qwZk/Wh?=
 =?us-ascii?Q?0OItWP7YjzoIc7+VvMSauKbSqQHNNiW08qJz7J9zECCNTEEJyPb2KuyHwCoT?=
 =?us-ascii?Q?EtDwpBJOWA3svq42otQsmev3ncj3JuBds9COkELoUVsk1mfRsJaP/MzasTJK?=
 =?us-ascii?Q?gub6ERpU8/W/QGi3+QV5zhWv/4LmySCDj32Jal2cZesJmS1jzf0JG3l5ck4X?=
 =?us-ascii?Q?7dDWedF+i/K1ISM2Rs3ny9U6seLSkFncWUe072vaK2XDOzlHqLM2AZatP18h?=
 =?us-ascii?Q?qz3lP1CDvPIXGLYahzwkw6VnH+2MUAf+5CX4wEZGQt2S4NcDjKcePGOiRUCh?=
 =?us-ascii?Q?vxHI6Klp6Pb61I2JOGOTOgPmxTpfBBhXGdov0wOKnzRY4CdeTc20l5JkQ13h?=
 =?us-ascii?Q?tf1n+tQkPGOBz+OxhfNR7kV0DhhjJhYrUgZmH1x5jIpwdPKkMbMqahYu1ehT?=
 =?us-ascii?Q?qfKs3YC9udoQNphvQoRk7sGhzdOtwIaV9qWcjRch/NKZrQl1jgRQrvdV0wr8?=
 =?us-ascii?Q?aRfi9SEGz82DnDRyYb2hJgMbFIMtugiKTujZIaoEetpnonOo48ciZN6o7m6+?=
 =?us-ascii?Q?PshABvhD6CMa9bi8Woz+tksQ9HB5eQjQN0ulLj44O3mTFXA8WcVmWcGryV7e?=
 =?us-ascii?Q?j5NvA3eOONgQVp9ZXyWuvrtPT1b5N6oeNs3JXOLFpSNuvwaZUYb5pKEqlXgl?=
 =?us-ascii?Q?BHsPSsmAAZZHwStNecw60oiqE0TyzeZDYC762Jum2rmfVdmNkVKx6V/uW6bm?=
 =?us-ascii?Q?vfNhxR38VRmXV0n5oQjB5hXb/ir76f66eHB5kcQg2g/M5seKGe/3GC/H2fNn?=
 =?us-ascii?Q?YYmGcFo/ASQ1+jVv2gcJ2tthiq3iZW5T36BW7GbzemlonXDVU/Fi8pvNq1xh?=
 =?us-ascii?Q?sSWci8KBnjQ/90P5D2706BzZ6VUqSpCIPvVTVaoOonRxpi4XQQdf8AqDqORs?=
 =?us-ascii?Q?Dk/29wsW6JFHuqfapII6Gb1LD1lIVKg1iaeE7/eH7yLRYQZUj9QEsLguQIPD?=
 =?us-ascii?Q?5euKFpqzZLNML4WxT9ikbw2u1PXdbyP+exB1emaAzMjXN2CkYQ58jjpyu5Zs?=
 =?us-ascii?Q?5bqA2qO4BhkdP8zpreCj4RSQ1Kn4l7mfcA2SMe+ImTx23D2CAc/LQhVKVwQP?=
 =?us-ascii?Q?CMeYZy7Ly41SKw+3Wcb4/pbUawgaFDAkF9AtpG6BHHif2uqCMg6tgLu1bZG6?=
 =?us-ascii?Q?T4s8DrAG1bHXbkv0iHgsvFTxg/Nmckvov5FaKDRs5qfrus+TszJQX0BjMbL+?=
 =?us-ascii?Q?CbHX4Gig11YDgbcx6HeS55NSGtUf3lg=3D?=
X-Exchange-RoutingPolicyChecked:
	ar15GlDf8DxKieg85TXa1lCKT2S2vYNhXmcxC7NiaDlgweVWbrRGxLTJroSBmGferTX/U8QgRMujP++Gk8en1pQafInjIKWCi1QWGtqvLbbnNv2OfB1m0119VqZYqf6bcgjbZQPPZfmgckOpvFSwP6MCpwnu16Qt4i0x7WF+cC5HEpMqD+sPpt/7fXupvAmVhPnN0PxPDshPveSP9LcOs4TKDODdhEC2AAZrf39nXBsG1urd8yx59yIooR4jl2MKKZDJ0ClyZNHqSBzMXps2gUSxaNqhYmYp/VZKfQgSX9YhEGXLEM/hN67I4bkxAzNyt9q86n4k7tx7wyRX7GsSnA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	mv78sTAZJhx2u/F1XnuGAIpkq48/dqlV1WEbl+B/08bBOtqYJFef+Dyq2+jfGaMl0M9m7Wbm3XOJd9m/6rG+RN/eyzWf/4oN0kIvfRzT0Chho97PtBhN4ojl7CRYeTN57pCc3aGOltczJ/69zEXsGkS3VPkO3MvYpjufKNNub/T6hbZNoM/rLXXTl6bd+PWKG8ol6Ofk7f6qMfcsgdBMxe70NV1LbaK9iWIi+pctYR0BPrftkaWcErR8H/z4LVAl645wbbqmDoZj8Dbit73Uu6vM++RpYIO8qqE5xUFRvyZN5Gv7EOm8hs9E0QwZcEL6nBMUWahZ1GXqfjJAX5e4Ist8zqfvnyQkQY1G7ZY8Ph34k37BfDV7CVhYwA+eJAEIwNm5p65k28vbCXAkTpPl63Na6DUEvgJqwjMNEHMQ1/cJeh57rzBnBj0bxuWISxFDFKsH5vx73vxL/V+JX43z7bxx4eqZWg4q7DpZHBt6fbOCF/RIbHebQR2zOBIDwJeISsCjIw+lLy7GcHPOw9KrwiWrwCCfVueP06b9jDcuyVLtS5hdNVc7anMhTfzhCAvg8BNvJpVdO9v7TsIPQ9zs8dEOSaO2W/y34sb/7fi0Jz4=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aac480f8-1261-4640-b6d6-08df4f1247a5
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 18:46:44.1754
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YPBIL4I0KI0ILm9lPrGFZxSs5KlUeGauH6yBoyEvnKi0qMkMVE2R86JBnDwQyWA7ZefcVvoiip76kzrUhTG0WoNU4/T5YWNm9i/7xYKgKfw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB8102
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 mlxlogscore=999
 spamscore=0 phishscore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2611040001 definitions=main-2611300074
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3NCBTYWx0ZWRfX/GBeBGJgDlNq
 2++dkeXPQGEG6srFLVPK4zjThQgZkgESZNlAoj8s877UTCnAHdNNIHxDTiXFBXKYKZzQqAHEWjg
 VnYZhZVCPCItn95jb12a627kTLEWi2HzwN9WLdW9LwBDTK9LQpdznFW8H1E1mKmhTjw5ucvQzIK
 6fkYuMAq+wrkx8HXs3YWSpApkX9EJ7K75zt+4dnK7b0sAKEqdU7YUN3PWZ1kWbQ+fTH0yqc1hhb
 NTJJY6Q8l52VQa8W3m0bIHgOGeardPFmPIPo1O2k1s60sLtMcAgotanQvymVlN9DugPr3CL4G5b
 40AZAGILvS0wWmHPrKVYWiCk3qHo5pKDtnI1TYrkTxeQR3aJ1nWcNt4qgXeFAIkGIYRMWhZXBys
 nDMLXSA5m7Z3KBF7WCxKuBkSJb/WyL1SNYCUANw05DRe0r9VW9xdu0sMtSM/SP5qgn9GePP5RUH
 XiuadlxU0wcGiiCefwZlR/Y5eyZGPJpYsngsz0As=
X-Proofpoint-ORIG-GUID: ziivt9J8cCYi5L0K78pPorM81pV60me5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3NCBTYWx0ZWRfXzS3HwQdFIqlG
 cTQWqyu55K3EJEU1xwEGSMxh6V4MXIuaJSsBg85ojzDT7YFeMfxg/3AXovr87s8ZUYYZJK2cq5T
 LQZCmpGHtPxtLXOBAbh/QcRiWNQyyp0PSViUesx5iBTlgdNCTmBW
X-Authority-Analysis: v=2.4 cv=SpcFe/O0 c=1 sm=1 tr=0 ts=6b0dc49c b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=zJRp6_cAMcgA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=o5oIOnhZENCTenyL_yNV:22 a=VwQbUJbxAAAA:8 a=yPCof4ZbAAAA:8
 a=KYgN9qZ80ElNmDDQBPcA:9 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:12101
X-Proofpoint-GUID: ziivt9J8cCYi5L0K78pPorM81pV60me5

Hello Arnaldo & Alan,

This respins my earlier set of quick fixes onto the correct upstream branch.
Due to Alan's changes in btf_encoder.c, it was best to switch my approach on
patch 2 to use the new cached sh_flags. The regresison test is unchanged and
still passes. The full test suite passes on my machine.

v1: https://lore.kernel.org/dwarves/20261119185236.4113166-1-stephen.s.brennan@oracle.com/

Stephen Brennan (2):
  tests: prep_release: use $VISUAL, not $EDITOR
  btf_encoder: fix DATASEC assignment for ET_REL files

 btf_encoder.c         |  3 +++
 tests/btf_datasec.sh  | 56 ++++++++++++++++++++++++++++++++++++++++++-
 tests/prep_release.sh |  2 +-
 3 files changed, 59 insertions(+), 2 deletions(-)

-- 
2.52.0

