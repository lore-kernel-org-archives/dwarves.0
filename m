Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796064432;
	b=TzWNySerzmJwOtPQoUt5DHpgDO736aAAnu72p4pATLW2/7RfP298WfP2yd1lS2GbaTAf
	 7FrCfWbttNkxs3ePxaHeTdczJ3p2c4De5FMuCJuA9A8MAy+Utf2pEAl6tZ3U9BLcAcKBn
	 j0Hcdfx+BFHJoo9Whn2oCEMQAIZ4OKpH3okXg0j9B5nYw5b9kVIfoZGcuSOnxtPA+Lykj
	 tVjBdRlYTpBgO5Wg7/baGAT1KXbSE7hKTHjqjjqPquohuXD8cZUaZgHn0XcWVnLY3PuVh
	 GhQclFIF+2XQMxJNvDQ2PRY8tfHQiVoyEYwdPtzzxSw2XotULayIdMjf+cgntwZpyhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064432;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info;
	bh=2fwo6PX3oICVi4j5kuDl/7FRWmZ6F30DXKSpQXcF30E=;
	b=c+LYydeJ+NrGpCMLA86eOn1xAD2/Gl607n5K0zpgKHk+nOdMa3cv3ywkyF71sM0DILUp
	 VDa5WhX8wGFXgJ8+hokhW1ZLrVmqsAeKxQ7kWBEr/vWeqzNGZHpDC9+mC6dla5LI/qRZM
	 HAPftu19sdY0HvjFJcp/rfz038O3Qp7lFDOjGLlGtSzG6y/rPZbXtR7CQXw8V36OiIUBK
	 d4cXjKkVC07gBjUqa3268FDP3iVDTvkqEQZ/yY0nBYV9WUfR22m2GXXt6aQ+bwKPV+zvS
	 GPF01PUoXUBs8tBiOzyU1lj+tyVyaukt0Lb+eknx7kAtJNeltTHUDkoUGdbUWInF+AQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=feEV6+w6;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b="NlrME/Mo";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33EF4606A31C;
	Mon, 30 Nov 2026 18:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33EF4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=feEV6+w6;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=NlrME/Mo
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUBif8s2451006;
	Mon, 30 Nov 2026 18:46:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=2fwo6PX3oICVi4j5kuDl/7FRWmZ6F30DXKSpQXcF30E=; b=
	feEV6+w6ls3YVdHt7WEq2YHlzb04J4G/Gd8WuSfviESKPgsJ50XK4graLp5Wqt0y
	4ScsR4qc4PapL+iprHq7045eCHRQv7nMcQfGWtnDYTv4jt1INTPsLp8Itabr0nfl
	G09YViKCu3t/4NAE4R07ju0A5pa3hY3VLeFfmkv0+lINJFVK4WHC4CVYkIowqoH8
	/pGj4PZskVcg+nhaFHOnqLb6dUsbuu2qcKE4OIrVdlRCu0d73KjNjVmQNqTy9XTP
	RaI45hexqSlI37nuqnY3eoOBb1rTQ2Gl5ntNEeV3+ZjZgulujrAF53e+Iqg1DjqM
	CxdeL8qNAME6LIhPGaE2RA==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4j7pjrj9ca-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 18:46:55 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUHmw1W2466043;
	Mon, 30 Nov 2026 18:46:54 GMT
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010043.outbound.protection.outlook.com [52.101.56.43])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4j9ckuwnne-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 18:46:54 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DhKwPsVk4D2q/2arVYKnanIW+xN0+HvqdmBQHwvj3EYjBPU0v6pDBULWUJsBQGaNRfrAIYcyCHry38ocCrQwjb4dpKW1C6aU5TLRRqRepnl4DF+GOjb+dw9dJjppjmldA5xqoM2GzRdZUy13l4IgqUiINdBpMpYP7gldqJfSbLQm9ZkfDI6XJQtZcV0Br0uq5I8Ff2Zjbgw0YBBVVr6TEv258ZsNszLJHp9LFu4+TlAVOir9AaPQkQ9Kr52ttz6zgiz/Sj/rhB5nnGFLxqsen19e79iJxws+UWSb05MgtsNa/EDxNTuHGGHV765FmwAv+Uln7TKfH+UsKYOBJ4b6FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2fwo6PX3oICVi4j5kuDl/7FRWmZ6F30DXKSpQXcF30E=;
 b=oTY+m5MBPC2CXjdlFNQ4USg03b+kM5xxyB2LHUlkLMkVzBOZA7l1sh/Ex/hlDt+r10/qB+Tgrkzwjgvsi0LhS8tJ0Xgrq5FkxIjk8jCbTR/wL/Aw40iksB/SQvF27vIBlSM915XW6sbZ+AYDDPwR1036wPRWEAh827Q5Dr2TUsFTcIZJO6wvt1FZGScciuAuwLX8t/gh14D+pJGsTFmp/flqPtaLvz7YrXqvKOuyKKbQkMEKpoAm9N2pi5rihDoKqrEjmdtLEuVfytK6YsxAw8IrWHBeF5Dg9MNBnuBvgowA9etDoiGLGUhG4wp7H+kKPcZuRieG+XFIgNFhdlWaoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2fwo6PX3oICVi4j5kuDl/7FRWmZ6F30DXKSpQXcF30E=;
 b=NlrME/Mo2FpLRPESg75i91u5NL5aRK/efRhNSd36Y7lNdr28zshA90KyX61u3ZMRWtXJngUooBZl/tNQ1ALg9TBhXNk79MCd0LqhgrDDgxWpOVep72URElqAIIzzEIADNCNAVVurrTds+jaLA4KboY5Hck3/BJR8ekSrb3SwavQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by DS0PR10MB8102.namprd10.prod.outlook.com (2603:10b6:8:202::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 18:46:50 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 18:46:50 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: dwarves@vger.kernel.org, linux-debuggers@vger.kernel.org,
        Stephen Brennan <stephen.s.brennan@oracle.com>,
        Alan Maguire <alan.maguire@oracle.com>
Subject: [PATCH dwarves v2 2/2] btf_encoder: fix DATASEC assignment for ET_REL files
Date: Mon, 30 Nov 2026 10:46:37 -0800
Message-ID: <20261130184641.84850-3-stephen.s.brennan@oracle.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261130184641.84850-1-stephen.s.brennan@oracle.com>
References: <20261130184641.84850-1-stephen.s.brennan@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH7PR13CA0013.namprd13.prod.outlook.com
 (2603:10b6:510:174::11) To SN6PR10MB2557.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: ad5bd45a-6172-44f9-3a2a-08df4f124b7a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|56012099006|10067099003|261022105027099003|261102123227099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261009223027099003|22082099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	eFolF3gWx0GXBWeWV5uHwDCqj45gW4eJvT+tSZk0P5el62fsu66/GfH+cL3svLXv8xvIPRNmkTkkxJxoIz0bF3mcPnK8kTOj62zqw2bNOWzda5+aBsuRfBsN0ueaWuoQe9SBaD6J5rvR2gJcKBX6Y4Tg3kXJB/OAwJ0Ro+2ZOzp/Y5rcgR2Nq05wZL09eHGvwij2xA2iBMFAmSDGCtuS/NdoZihFz76uUByJ1Qbew3o/uhC0ubIU5TDqdqDAymSatIp+B+LUU5+3F23iYcDFsBcnyWbor2sAC7/NUhUTfnBg6ojzXOV2a6gRf4RKA4XgIkSp9j5NmnOAE6d0RXXJzibweYSiUxquCuBsryGx5/BzpbX7CFe7ioKQt26HUE+lJ8YsReDhUQfDF/PUUE1CmSq/kshHeZi3WaCI2yzljvu8bYx59RHbZquv9ehdWhDj0vLUq09m9EiE/G8FHCd2RXBUzWfbU29faOTlEoxZh5clrXyfeG0KDUUuZ9wT+I56an79IMvJSBZ+ydVH6E20Sak5UZJrnj7n2lTRNXOzv6ouYRObq6gtMUyQxZ4R6Wh0KkV6Vmm1WcnONaBFHskFNAYMxwPweto0M5r5FExTXGmTRFUGc+Z3Xwu/2p0Gv6GYKHqklhW3vPgBtkrgirz3qqEmVTsTD4c8oohPR5ucAHU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(56012099006)(10067099003)(261022105027099003)(261102123227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261009223027099003)(22082099003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?FqJym9PxPs9PWTNEAkQmbw3Ihwj7qxeqqr7cWycO+hr36tyRfrB8qkdtCRgk?=
 =?us-ascii?Q?hddaZoa4Bmq/2GoKRyS2JlymUIfUM5aZoSGYYk/V0c0D/z/aqYlH99o9Hy7d?=
 =?us-ascii?Q?UEDtoy1Z7cF9oCOQz+1vhc0uycs4kG+6Pr8zH9CbPSQ/5KCii6XP/9xZjpE6?=
 =?us-ascii?Q?zmgfecYSrLMah1g1CRETAL7yLOY9G3VDRJWs+A4/jZRk0MorpaTm6Ze2JHwF?=
 =?us-ascii?Q?1KhDU+BwbldJr1XAX1U3s5SzhSClmM1OyHwqh7PMmibKwo5qNNM1utiy8NT2?=
 =?us-ascii?Q?6O5tMKrMmgBz5GuvlV9AAT0HKKLfYIa8bOTlSfsXk5ciUG3g3fiwwVeRU8zc?=
 =?us-ascii?Q?D8U6ItVHxKETapXrMRDOGAMjs6oWMmk9dl+pkV1KatrRPouQj0ysVRTd2Gfx?=
 =?us-ascii?Q?opWORtURt9a7o5MnuWkbYUuunbdMgJPEHq/1P0REu0gYF0xFJHFhth3o3UWj?=
 =?us-ascii?Q?mpTUWVJUGWOJoCEbTVBdQcY5LmPzOcG1RreametQi6mWGN1OhtNEGGtqua2T?=
 =?us-ascii?Q?AJU7OijR8v/2vX/iGC4unEANvupsJdxu8mh9H+YWnVHGVL5LaW/2nXYWhWdQ?=
 =?us-ascii?Q?xbzlsT/Kdkkh1sM1Lme2ozmCc5Aa707PLUcWBgbJXurWtYUJetXIAZQuBOCr?=
 =?us-ascii?Q?9C4Ptxy5EmT5bx1/YIyvH0cdctTNYKvtar8wayVkIEVIKdROjOQtPc7ynD/M?=
 =?us-ascii?Q?2dLRBl1s+FnaAFGVLQuY4uyfptNWJnAPBk9GatwlGjC1BFBZFZsqHc4NgCXk?=
 =?us-ascii?Q?FVXzkrzOYO/CSuI6TPMLnvszqTzZPzNiPrym/fO+KeXnf8J5CN2EKMFq8/w7?=
 =?us-ascii?Q?mANI5SQfk1cAX+ZG6rsdxxxHB5RoV1Oy7LcFovrBzfDmmWQFmVRA5YXzPgTX?=
 =?us-ascii?Q?WYkGt2W4Rixos7N0gE10wgsHyfJGoOuIg9nartFDGe6nnerGRLx+mzt2qGID?=
 =?us-ascii?Q?h8ljVqDOkb7PYpYL7mPYTvfE1exm4rGKXTkzzW5lcIK4m9WMxm37KCc/K1A1?=
 =?us-ascii?Q?HK0MhU9DsDNwiJTA+lUAzq+id0uTDaNgMvueYo2ALoGIaDRFpGB/gvdih9XY?=
 =?us-ascii?Q?VgO8mzoVXGNgBeT0wz1M3GDHrIgWVlrx0/YfTcRyS1WC6wjsqMXaM1f9dawJ?=
 =?us-ascii?Q?b9c8TdGkrn1RRY2kmQCIHw6ev6GQ2sHx2k6dbDibcNtXfRy66BwRGzq5HYR5?=
 =?us-ascii?Q?B+dsZVmx0MDk87gp64lGzDAv8X05XhDh0tZfZOFwxTUDyhLwJkii/ZgeYcih?=
 =?us-ascii?Q?x98Ulkkn46GeY+3hz2MNNRxiWl2nVbfUNrEcBlUoxK4QFZTmV58lwd+eDXnn?=
 =?us-ascii?Q?dy3jFYkdpZj0fauteYYZuNabprq4eBHZDWeAwiSxQW4dUbYZUrpoi1ppbo1c?=
 =?us-ascii?Q?BJXqmA9zfQN0hdIxnwUABfgzffgPpXT1QXxHy6Ik7ItIKJd0SAiyQXJNf5Ik?=
 =?us-ascii?Q?wxuXnYmLc6+amxHkyGpdtn/2KbbLziZA8cqlEe17/roT3lLXr85yvRwaPsOT?=
 =?us-ascii?Q?8cMWgcAk/B6D+XWNda2g4Vt+BGS8smv3JUrKgHv/+NEyrYui8GxnrSxjSYdp?=
 =?us-ascii?Q?Oyw6xQlBFaG9P+ahqUAi0gYh+29Hp0t5YhRUMz7EUakd/C7bMUKiGghvWsQ0?=
 =?us-ascii?Q?ywPp5W99rm0hJGKQCbLEtI8R9J6jjPXNfjcyov+OYqjh2e67+Kfd4hkF4ZI8?=
 =?us-ascii?Q?idIteGFEafLyC8IYTr1dp5OmGWMlVXRTT9CXff45W/QSmVh4b6B+fOViZSJN?=
 =?us-ascii?Q?BK8W2ZBuwuFgLIZQV5muO8TecdOwnjc=3D?=
X-Exchange-RoutingPolicyChecked:
	iObFi/W2HLKWFYC3FVhG7ZOvmuSyXCywB8EVycJ0uYR5YHfI9rI2zJruy06FUeMc/18O5JEMBF2O+dLuNeT9rbNDSVTZdPaDcnFTcg6KU8ujLY4MOT/QEb0MyS1c3DwnfndosAlzI7lH0v9a6ogMeJNEY5xabNcWeQgGVqt0h8FpNIHe33T1RfU3rsNv3VlxYpowVRD1O1GAWuKepbpfoLMdpPts4t7MgDSciihm8NR2jHNH2lAbPUhUE/sZ5GjH4M56L7oqG5b3taeRzzZKniArY8iOq+1IOqn5ViXAgjHoKSzN6gDnb2XgIRTSF6ed8dyzItORThkctCpnr+ZxEA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	1mzrD6RDgWqImVfWSDiI/9tdHXIxvFqoeJZxQOUav7hwO4ZkxSwbPblz1HtIS84ud8CKsQD8rwaKYuZjdTB5vFFJ8rUKS+v9of4pGKWEY6Xg0rYaGGLoqnXZbknnLokpX34mN9H0DzbSiEd7UoYncrUxemyNg0bBLtZRtr0LbX1tCeFqBRhQYPjF+pONtLXwI05dcz9ULNVoQjbpDtDZcHCMNT4wDAibdmXIdiePPgaci2YtvyMpNVUCCOXK4MEM+KJXA2lZyxVAZvE1ofagPoYpR6wfs7HFKxHHtYB7mInoEHw0XB4eOrpn3HaOsxUz7e5qAicShp5V2MUyZtzV2qSQ38ucgRuwmv3VY1aIuJGhWdu3dd7CGZBRiu8785hNrXIk0TFLa2MeF6pqjlHnuqAasVeAtG0SaPNeFRbMNyJjeUkvROBgBjsaObGwkOO9yM0zFsRJ+4umQvL5T4ICzkLOX5u2m7emAkn10SsVq261lfDurn2/s38RsNYJe9arA8tCDbRhMyq0CZhPJ7NJ++uoQGC+/azuab2v2fgHkp8G5GA85izl3rHrIhJLjV0w1YmbmABE0rQ+s0OiYPrEW7E/irDHPIqLlyKtlCJoVag=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ad5bd45a-6172-44f9-3a2a-08df4f124b7a
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 18:46:50.5118
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7CVVbFio4wq/YwdW0gpj0/YzKmOod+MUvD7wi5So47oPD8gb/5dJtxq5VlGhho05vUrnJGcdWyQTIoxromAToNPljdkz9zN5R7VKney3ZzQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB8102
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 mlxlogscore=999 suspectscore=0 phishscore=0 lowpriorityscore=0 spamscore=0
 bulkscore=0 malwarescore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2611040001 definitions=main-2611300074
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3NCBTYWx0ZWRfX1mSk4gbFLTwd
 /pAfTMn5/jWVeCZ1lXZljYR3VzGKH2MCR9RI6GInWpyU8KKtBdKFKoPQczw8S/7k6vJ1ydnHKW5
 SbVyRqd3Xt6Suj+K+tg+faKXFdOU3zzd+g58Kjgum9Ki7Dj/Gnh0Vbgc7XjrcBYd9gLYPEYj2B1
 moO+JdoJbT3dqQOvcoX+o+YOX0NcMpAUiZaN1fnrys8632j2cm1pyhR4lczzpfXFLgAfuHETZZv
 LOnoWvNmFBgxSDIdOlnWNstiQ9Fakc7CK7aFy2upIu2Uvug9g6Iv7suCswXX3/cS/B7pPcl3d0l
 U900G6x5a5I0xj4PHqneM5SXm2BjwV8OZynYtFraRj3wXDAQk3o1U3t1Ioouk9SfwKaNqvXu0fS
 3Lr4++Cc5ZONAg6W5vry+Bj80ctgH2WNftZN5sRMkuO/wFlC22ol+vO3oI1HYqRgZJimaH21TNR
 Qv2d6Qc2dJJMXMoY8/LY8alFN/DrdFveIkILVdGw=
X-Authority-Analysis: v=2.4 cv=F8/C5ahN c=1 sm=1 tr=0 ts=6b0dc49f b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=zJRp6_cAMcgA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=3I1J8UUJPc9JN9BFgKH3:22 a=yPCof4ZbAAAA:8 a=u68iNqgcvBqxp0ftrokA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:13532
X-Proofpoint-ORIG-GUID: R36Ka92bSFG_JHta_rYkLWpCsg1Qo7OR
X-Proofpoint-GUID: R36Ka92bSFG_JHta_rYkLWpCsg1Qo7OR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3NCBTYWx0ZWRfXzDkmdHo+XzxZ
 cMnz5ZREJcpdFd4TSLnD65P4RBJDfphFz505atlGMHfZqU8R+BNuT1KNSCqBIZlbRuTX4aSNa0j
 ZOV7upeJR8VOpu/pqOMDNB53SJQ5wjVg2cFVItbgC1qi2+i0gAF8

When building a kernel with the global_var feature, I encountered some
kernel modules whose BTF encoded a DATASEC named ".debug_info" and
assigned some variables, such as "__this_module" to this section.

For ET_REL files, libdwfl assigns a synthetic address to allocated
sections, starting at around 0x10000. Non-allocated sections, like
.debug_info, start at address 0. If large enough, a non-allocated
section's address range can extend past 0x10000, into the synthetic
address range of an allocated section. This can happen with Linux kernel
modules, resulting in overlapping address ranges.

To find the relevant ELF section for a variable, get_elf_section() uses
the first match, so if a variable's address falls into the overlapping
range, and the non-allocated section appears first, it is assigned to
the non-allocated section, in this case ".debug_info". To fix this,
only consider sections with SHF_ALLOC flag set, as these are the only
sections which could contain a variable.

Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
---
 btf_encoder.c        |  3 +++
 tests/btf_datasec.sh | 56 +++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 58 insertions(+), 1 deletion(-)

diff --git a/btf_encoder.c b/btf_encoder.c
index 8537628..028ccdd 100644
--- a/btf_encoder.c
+++ b/btf_encoder.c
@@ -2730,6 +2730,9 @@ static size_t get_elf_section(struct btf_encoder *encoder, uint64_t addr)
 		if (!(encoder->secinfo[i].type == SHT_PROGBITS ||
 		     encoder->secinfo[i].type == SHT_NOBITS))
 			continue;
+		/* Variables are only present in runtime allocated sections. */
+		if (!(encoder->secinfo[i].flags & SHF_ALLOC))
+			continue;
 
 		if (encoder->secinfo[i].addr <= addr &&
 		    (addr - encoder->secinfo[i].addr) < encoder->secinfo[i].sz)
diff --git a/tests/btf_datasec.sh b/tests/btf_datasec.sh
index 470c7f2..31d590f 100755
--- a/tests/btf_datasec.sh
+++ b/tests/btf_datasec.sh
@@ -4,7 +4,8 @@
 #
 # Test BTF VAR and DATASEC encoding for global variables via
 # btf_encoder__add_var() and btf_encoder__add_datasec() in btf_encoder.c,
-# exercised through --btf_features=global_var on a small linked binary.
+# exercised through --btf_features=global_var on a small linked binary
+# and a relocatable object with overlapping non-allocated sections.
 #
 # External globals and statics must each produce a BTF_KIND_VAR entry with
 # the correct linkage, and their ELF section must appear as a
@@ -119,4 +120,57 @@ else
 	info_log "DATASEC VAR references: skipped (old bpftool format)"
 fi
 
+# For ET_REL files, libdwfl assigns synthetic addresses starting at 0x10000
+# to allocated sections. Non-allocated sections retain address zero, so a
+# sufficiently large one appears to overlap the variables' addresses.
+# Put one before .late_data to catch lookups that ignore SHF_ALLOC.
+cat > "$src" << 'EOF'
+asm(".pushsection .debug_padding, \"\"\n"
+    ".zero 0x20000\n"
+    ".popsection\n");
+int late_first __attribute__((section(".late_data"))) = 1;
+int late_second __attribute__((section(".late_data"))) = 2;
+EOF
+
+obj="$outdir/btf_datasec.o"
+btf="$outdir/btf_datasec_rel.btf"
+if ! $CC -g -O0 -c -o "$obj" "$src" 2>/dev/null; then
+	error_log "FAIL: relocatable object compilation failed"
+	test_fail
+fi
+
+if ! pahole --btf_features=global_var --btf_encode_detached="$btf" "$obj" 2>/dev/null; then
+	error_log "FAIL: relocatable object BTF encoding failed"
+	test_fail
+fi
+
+dump=$(bpftool btf dump file "$btf" 2>/dev/null)
+if ! echo "$dump" | grep -q "DATASEC '\.late_data' size=8 vlen=2"; then
+	error_log "FAIL: expected two variables in .late_data DATASEC"
+	test_fail
+fi
+if echo "$dump" | grep -q "DATASEC '\.debug_padding'"; then
+	error_log "FAIL: non-allocated .debug_padding encoded as a DATASEC"
+	test_fail
+fi
+
+for var in late_first late_second; do
+	if ! echo "$dump" | grep -q "VAR '$var'"; then
+		error_log "FAIL: BTF_KIND_VAR '$var' not found"
+		test_fail
+	fi
+done
+
+if echo "$dump" | grep -q "(VAR '"; then
+	for var in late_first late_second; do
+		if ! echo "$dump" | grep -q "(VAR '$var')"; then
+			error_log "FAIL: no DATASEC references VAR '$var'"
+			test_fail
+		fi
+	done
+else
+	info_log "DATASEC VAR references: skipped (old bpftool format)"
+fi
+info_log "Relocatable object ignores non-allocated sections: ok"
+
 test_pass
-- 
2.52.0

