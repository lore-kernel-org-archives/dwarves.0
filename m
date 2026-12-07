Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796687394;
	b=TlUHzGoDlGHiT7inW0FG4oDg+pGS04kydUZX/3qf/hjBvcpuRKFSZRh8t2+Zct63XRyk
	 W99GaDYW4soNL2XukizgbZAFrzfNOKIQheJKc4B+EbHWPl5+Gd9pR8JMk5ZrKBc4p3jWI
	 xJNpZ38H+l+pl/2UkbdNdXgdvPLPdy8orKiStHz2F4l8cw0WcJ6aJZDjrzzENBVGOhZcw
	 R+PkPIOQfp7Ymh75lMat4CLVUjcPhf64cVw4zm5H1vNKItZmWs6yQ/YMifRKvnM60/7mk
	 VDSod9l2vzpQ/XhImlAigPnl6O3nY6g5lJsGfapcG2KcEH4AC+0q5v2h0XAk3r4sbPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687394;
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
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc;
	bh=MobJbHldURBJtaV67lk5Kt+iw2LOOyhyrPIBqjqk4ok=;
	b=FskaWLmIY0/oUBfut8QwmHWOIFlVmnZZ0vVSCpfr+Cx8LFEk69KiCG6fVYR2EjX09Qny
	 1kS0cIy3WS/BhY7bay5N3hpTVr4xlVsI3uNalaI5pFwjWiWjPbV2oXe40cjNjd4o0sIHR
	 iZJF4Kc9lvEN6VCHdIDaTTJS8lbPiZ2/7neCKXNqVIo8wy2IU0WdxsHNn8NJ+OlQ6PjsM
	 2JvyKKcIFrFlJh+bOf04ivhOK1+/7Uw98aS3le2ALBAgtv9PZW4OJv6wfhL1pxLMJtmrA
	 Xr/tRAx876NnnzppqVM4otCGDLyCMHouF5MjfyxBPhzef/4wapS2ZjA/ywvfpEGsAPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=KyeawwSI;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=B5TyjxBW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79904606A32D;
	Mon,  7 Dec 2026 23:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79904606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=KyeawwSI;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=B5TyjxBW
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JFH4q2802637;
	Mon, 7 Dec 2026 23:49:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=corp-2026-11-19; bh=MobJbHldURBJtaV6
	7lk5Kt+iw2LOOyhyrPIBqjqk4ok=; b=KyeawwSIg58tZ5Gk/zk7NmNYdqLjhNYS
	EE23Yb9FwbY+d5zY2vZ2jSnSPKgzjZupX36foKdje0SOLXJLLNyiDlgjzxBX5tOW
	xNsDCPPCEVnteh5dOFeKJ6Gln3dq7kOBLLgqh9bUCOTVChXpEjz/5fdtjiWYhHkp
	fWUyXNr3tL9a6+GKDRFJ1wl6xvopUu7Ig4oljofRReHNidBSJVkUcIqcb1xatKjU
	CHKNcQQa03sDIV7VKF8oj4iD0c9bkta9rAoqZVF4hKfZl4j7C11b138bjHY4qylJ
	VKcVkWadOT3T767EqBINRPYhwR/yDdIWYiUd6dIBL2p3L8e5b5JWlA==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc9d0ks56-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 23:49:50 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7MawR42656777;
	Mon, 7 Dec 2026 23:49:49 GMT
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11010044.outbound.protection.outlook.com [52.101.193.44])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4je3r5nb8a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 23:49:49 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ew6cP8UHqmYlDJvh2VY9fnmimkdQvLI5OVsBstRZCnmtnJN18LC2LAgOxPnt54hzjkdzoFP5DD+ES30VvuBAN2gTlPhe/pg1OAcSXJb3FdN0yUUvnUmJAHbJ0X3SOFPFdMAovBRjiqoMnSLkHKiJ0cogVDgVlN5GBwj+l0306odbTFxedvrDIwessQXKQqvMc+Z0BORfJ86VV9bwN1jvmLSoUZo1eBpN9pe1/RNywJ73MD7ckU5MJyHZsNAHuEviEN0ycmrcak+bREzc7E7vJECkVbPE+GBkImNG871yqZ5avnq3yP55BCZ7B/m6jdOmtls/OyB/qEXjzGdSL73a8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MobJbHldURBJtaV67lk5Kt+iw2LOOyhyrPIBqjqk4ok=;
 b=holysEo3cD403Uqb29nj9X7uquZppDWna+rN2bxch+qOodXb9OjIHJo/pxUd3IuqmOQKgHf9DOPHEw2lxKJ+cTDUSBr2NxX5H820q8Zmm5DIdIk9D63TuKS64ubMUMBlKF7GieTVYDnbRi1HNtOR50Kwv1kf7VhyEcSYKSBA6rQ+tCPZGwRnTGJ70Aj0d/AbWj3BE+Epb1srWGngs+jLyCSUXrkEBytrDH/xt00ZAzTfn2OMKCJaOmcuvIAybYIytwjHBwO3BSh1xMuc47p6RXEr8u3zHl58FGdiTt5ATtLPcV+nfMWBiQ0ISLV5ATJhNQqTGlHQgvWjLuYOlhfK2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MobJbHldURBJtaV67lk5Kt+iw2LOOyhyrPIBqjqk4ok=;
 b=B5TyjxBWNSa9Anb3P/oii/aTgzhKKWFgDC6f3Zc5Fc2Vnz6S3RA77g63vde6seaV8AuvJF28yo4TlCLVyQoBCn2h3TH0Adm3Or5sdAhPH52nFRGD41HNG8eCdFQm9tz0c3yG/jYEYgZAsQfBmfu2j/il0G3hYnI9TSpeCvT/B5Y=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by IA4PR10MB8518.namprd10.prod.outlook.com (2603:10b6:208:56a::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 7 Dec
 2026 23:49:46 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 23:49:46 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: dwarves@vger.kernel.org, linux-debuggers@vger.kernel.org,
        Stephen Brennan <stephen.s.brennan@oracle.com>,
        Alan Maguire <alan.maguire@oracle.com>
Subject: [PATCH dwarves] btf_encoder: skip variables with composite DWARF locations
Date: Mon,  7 Dec 2026 15:49:40 -0800
Message-ID: <20261207234944.2423696-1-stephen.s.brennan@oracle.com>
X-Mailer: git-send-email 2.52.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH2PEPF0000385E.namprd17.prod.outlook.com
 (2603:10b6:518:1::6c) To SN6PR10MB2557.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|IA4PR10MB8518:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f7544cc-1e27-4d97-4097-08df54bcc645
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|56012099006|261026140227099003|261026121527099003|261102123227099003|261022075727099003|261021123027099003|261022105027099003|261021121427099003|261028144727099003|10067099003|6133799003|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	I+K879n4FCVswe2CRpl2zLg+lLn6FzrZMv7eSzx44zEwiB/qVs74GQT3h/w1xGJsOcsAaunHKgrJa+0q1NsxaCi00K3ZNAVbO0MeJjZiro/5qavYoC7BeeSzM1OsHRjPci3cjTcL5ofpBTY0kiBkiiA5U2UDXuSYlfcTIbFsrHhnHKgBtoE/3gQTBdWr+s8RYz0td7rfcqbGW+IMcgk67dkLZhAkw56E0wk6G+lbXLbOqvvSjBpOREqZNJIvdXj/cHKT6FoNXw6IAXFXS+ylJVuWWXqHN42wRrYWS0BeDQl6rwt2+MeDTIYYeg0xdPF59E8xiM7w0xwal1LdCQ+ZcbefA4C/ye05nVhf0kTXFANzlD3jDGntY88kcVPK7W8ipThq1Wa4yBfVk8Ec1u9/4s19oIjEbjLl5BukIxp3hXK9nTDe5TwhZsdOuwii18Q4U19Tp3VIBADTzqxWvuEOiOzPhsvl4B3gNvLeXQfi5nLUdL/MxL+M3f9S/huBdhqeSNvj4OJ8nBVul7t1NsRE5oo0HWLyKMnawRGhCkU36yUIRJAYjj0gXc2gwjqu5/Q9sD//S6ssQvJ3z0eEMM3SfE0Ej2zqh7KS5D7WQRMGmZ+c7W/OPePQ8lLb8xQFY/ZF9Fml7aRwG/Rqt00tZj7z/FoqLp1Wk90faJT7adP2Ddk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(56012099006)(261026140227099003)(261026121527099003)(261102123227099003)(261022075727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261028144727099003)(10067099003)(6133799003)(261009223027099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?D3gxw/jyEwwcgaUn8TUaoLb6k0iArBEpWZaKY0HLavd+f6dwJD5DKSZQist1?=
 =?us-ascii?Q?ZIc33C0ORVfKO3m9IhJlEvmglhRwuQTEqQUxzUrbkDMGHZsxIXejfxIrodxQ?=
 =?us-ascii?Q?3JU3eq28my2hbK2BpZUPOjlysUDx/cUaUpukfIdAQ+UYXC/6PtrpEXqdIEVU?=
 =?us-ascii?Q?VZnkVm7W7atFGFkJJfkgMYqAFaNEF+8MXPkrO0/FnWuHK83nhj4GUbVTK4vo?=
 =?us-ascii?Q?TdLj9aUyzuTWnNoM3e2ngWhUSUkcaKVcMnqxX6N3+Oi0ixYgoVk/JmZSVX9+?=
 =?us-ascii?Q?0VftcqV06E3EmGxvld5M3AdVtfQknm93cu7XfoGNHYpqA09YT0fx8VHeP2fK?=
 =?us-ascii?Q?fsrVjCFUdlIU+QwZQID9jZMo/RSm3mkP1nrzTWXjlJLJpZAM4fdF79mHcalD?=
 =?us-ascii?Q?4I1A1x70I4gkYkDKHvYNzmYPZmpOvAo/by1OmPlYQ2QnDOOZrYWFAnoRFi6s?=
 =?us-ascii?Q?1m1zvq/F7S0xcAugzJMm1sxnP/NUcdMo3GDs6l/Ha66DxUtRD6f2FfGyfw/R?=
 =?us-ascii?Q?g4bJksolrpw3lUq3Z1GbnOgJKycGzW6VrK33TDQLgCkwOcjAsZ06TVhSPP/4?=
 =?us-ascii?Q?RY2ChJNnpuMf8qb5QJanTjcVSvbjcvy3fRVqmJRL8oCdUSMgL1pVvmQdHs8d?=
 =?us-ascii?Q?OXdguNK5Za0rpKlgir6+Nz87B0Ilcxd3atkJkV32FMCdICMChOaFo7NmZMvn?=
 =?us-ascii?Q?bJJE9poa7c/Up5EjR2LF2Rw1k2TqnuInGTeIyH1svkUXFa9lfE+jbFujFm4D?=
 =?us-ascii?Q?CQ0eEVzEl61Q490lrTZe0wGjvDFxdUuT60ynGi1ff+hh/G8xMGaZUIT4vHWe?=
 =?us-ascii?Q?iJNwpTHALJKBZmjhshFAfmPoV9dnVc2PoeDOmdKTTU8NR27RCrzqm0v9cjpT?=
 =?us-ascii?Q?5wk8qaHmvEy0Tx3Zc22i/wIQLOfsZlCJnfKWcOjU8Y0Lj+0pIM+9aWZphG6o?=
 =?us-ascii?Q?ZMp4GgeLwEgLXGXvkFjRgFu+i5xkjF/jizRKXtJTlXmw+sl9w8qqCyNyy3Bp?=
 =?us-ascii?Q?njAYO5lHL/niGYkAFUgW+1QTQtAsAmt89HeNfbrstjMJTdxOLcYEEbuSH4i0?=
 =?us-ascii?Q?575k4Oq4LvsA+2QXg8ZiUfQrHsU/jZuSzGvyjMnlbLyhZHMV7CwphawzZVg9?=
 =?us-ascii?Q?KPwd/9ElcnS9ID3JUwQ1DRSP2esdTJEkNU+icjhZ2zgBqhAeliotIAGYvwuS?=
 =?us-ascii?Q?wUmX0TUM6V80ib0oT9J2ZuRh9iRSeirIvuLL8p/yVfbieap3KvIJ0kOJEl0n?=
 =?us-ascii?Q?IKu2S+NOBHhql/3bqLQ5TQYl6x827Bxaa7/ZqDI11DP23ABWhPCwYPMSjgll?=
 =?us-ascii?Q?/KrMcHySE5RzCFQlQbTJCS3C+Wo+j75WtxLCF/LeLNV/TRPMqwz8xOH4aR+i?=
 =?us-ascii?Q?IhpE9ykAV1wTEeRIuhX/Kct5t/knKPmOB5s0wRlRkoavNjxmMNnltmpwW7mU?=
 =?us-ascii?Q?IZj5B2dGfN5cwAOsOuZUb1+HZ8mbw66I3G5gR5sCZ5neaJ5lnsZeVsuo66aj?=
 =?us-ascii?Q?o6otUb7kW8AJqNY30yAXxQneoBNL2HpgyIcJWw6E8FgA0K0J9EIXE7AASpS/?=
 =?us-ascii?Q?H4Pr/+mVYRU4qNTnesK7t9PncWa+bLClRFr66VgygE679tWJJ/jGJ3RtuKR2?=
 =?us-ascii?Q?SVJuLsaHKVZcNDatRh8hRYAefxm069S6iTEkO24rsK236todVmnKQxv4ERHk?=
 =?us-ascii?Q?7yhQoII5mndHrecd+6S9cTLA3G+kiDArvwjUnpzRHh2nfRdOZdppMa0ZMt6p?=
 =?us-ascii?Q?BgDdTvdyM0OHAJ+oqbqzwLC8xIKo1cY=3D?=
X-Exchange-RoutingPolicyChecked:
	esvDnhTRU8VSwkkhOo95PGWVSXvPXp5JS73V8lfE+/uWZMp7mHp4Tg7ckFiBRnMmYxVNmWjhsn6oru62y1cVTtsgksgaaB0ym04EHQ/PWgqohr/s/FkPjZ+E9ZjT8K+34mM0tCZ55wc7sSaY+WYzBtFSt1cFLF4pNSaRwczm8D7sPCoEusF2oGxyA2SToVQo2i+xBwhoz8xV2EmZYQCCX1sDyKzsJ4rqalbbCEs1s1aB6otKbIjzEM5NeeCx4oNOtdSZ2dsVZJSI1bfEAee4/x3jreb82TaHGXgtnSiW3lSwWzB1ADBcK2cd4b0cgd3JF0T1fJgRDZ+/dOI359dp5g==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	fiNUZ6ZqydAyxBgivjI7YxVbkV3GPVt0aF4w/3jOdCEhKiIKyyiMaKHY+BPJMEe0owbAAK/SZNAGN41uqi+kghyHz9ehy9nJEKm0sQzUqcQXsZu7OxbOQ0CGtIzRDxo/DUX2XETMMgQwmGMLzr56C8OXroxLnrymTQB5NLDUcLA39JyB+OD3zO9kjO5iMM0DaXg1fjT1g5rEh+CiDS2cZrR6nyQv+gTAiPi7kVgEhZR9+Gk3JPlsaGPyFdtYuIRMEmygocymMzdUBQX8LZUvq37djtxXDo6c3WmW+flqDrMz5ZHqd5nbRVXXmrX6RzXyc7W9hMK/tuWThG5vFWtmoo7cdYRxp6MPUDrQ4+3otLIZf2hT+oPdIwgsStuqwWRtH2wom0McwhTPE5HzYV+G6H89dDpisRb4NChJLEOW3p6OTSi9oLqe3SIr53aqxHme009TJPOYOxKm18djgAnRqSzfEzi7E/LAB8fbtBEgz55qX7yULh6W3pr3xmZVX4SgBdHrvuxhcC5iEK8lTlqsTP1DGStglvNvdcWtkH12hZxg1L9LMJ/JYlc6kPrhbeEJXLxfMiu6dh814v//ym7EmO8J1PL8Cmynh1Ctqh5p5Co=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f7544cc-1e27-4d97-4097-08df54bcc645
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 23:49:46.8500
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yduScfX5cZQybzmgbJFnth+jQfs/Ia+WKGpzIhb8OgDSSzZsnHZoS/ArvNaXUkIVTbwywqamS24ggQ2P7FIeo3D166h8e32DdKRNW+64feo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR10MB8518
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 spamscore=0 adultscore=0 suspectscore=0 mlxscore=0 malwarescore=0
 lowpriorityscore=0 bulkscore=0 mlxlogscore=999 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070084
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4NCBTYWx0ZWRfXz2BlnugzR0pT
 H6snMJN2b4VBpuat4HET0B093wQnm3zHHvr1HK18O5vwISxOaSvJK8Cc01eGwmVk5GHz+pg/RNs
 kP/ng/sO6Ls3FxAZXUY0Oksgx6D3ZKJTNucsvtGmaf/AP8qO7bBc
X-Authority-Analysis: v=2.4 cv=LP/z05W9 c=1 sm=1 tr=0 ts=6b17461e b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=o5oIOnhZENCTenyL_yNV:22 a=yPCof4ZbAAAA:8 a=ZTQLfMsDpIH2-mrP8IYA:9
 a=WmVTiCyuxqgg3mnwYu6p:22
X-Proofpoint-GUID: 7XwWvLQQalhFv_VSTcQBUZaEtgpD1EFj
X-Proofpoint-ORIG-GUID: 7XwWvLQQalhFv_VSTcQBUZaEtgpD1EFj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4NCBTYWx0ZWRfX5+fUhweay0Cv
 ptDR1mm4oNYs9jiXptM2duBXkWW36NSj+A4bxkjMu/tNNlrqOAN4XmXzzYS6ZhXqyFl8lpeLWMo
 WxdnxkNZZX7IeP665yRbWemuk0q4xJBSauyW1ubtt/kRnkolCqYmPP60zITYdQj4wLTy68V+S2i
 Iasue8XjFw9JTLNZXGkO3t1Vfnv5mgR30g3ZlC6IqL4+gC9+66ZKya6OIokn61GgsetNsIJCJbA
 wVRZEhGwmd5EbrWsh+SHWEURtURSKAelzJHWDbxtLNAARBcqBw5mqcqYwB0UyCy/fXNeDAc1jb/
 sYCwjlNLzfJYCSMVDAcDdEXmuewZ9tgjL5aC+9nN17pGGSYCNvAddHOb+N2I20ZkJ7RuJF7zhAs
 454clryAT3LQ63nKseKmJSZwtglYxwtjI5dGaWRibBnd2aZkLyw2JhUoF3x2KylEhcvqzebmguX
 SCTOJbVn5GxbmOOptiw==

Clang can optimize a static global variable to eliminate unused fields
within the structure. For example, a global variable which has unused
fields could be split:

    struct my_global {
        int foo;
        int unused;
        int bar;
    } my_global;

If "unused" is indeed unused, clang may eliminate its storage, and
simply allocate two integers "foo" and "bar". The DWARF debuginfo will
represent the variable using a "compound location description" (see
DWARF5 spec, Section 2.6.1.2). Each part of the variable resident in
memory will have a DW_OP_piece describing it.

BTF cannot represent anything more complex than a variable resident in a
single contiguous memory region. Use of a composite location description
implies a more complex storage strategy. Since we cannot represent them,
skip over these variables. If we do not, we may end up with a situation
where a BTF VAR has an unexpected size, or the subsequent variable in
the DATASEC is wrongly seen by the verifier as "overlapping" it.

In addition, add a small regression test to the existing test suite. It
uses a crafted C source file to generate a composite location, verifies
that the composite location was generated, and ensures that pahole
doesn't emit that variable. The test fails prior to the patch, and
passes with it.

Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
---
 btf_encoder.c        | 17 ++++++++++
 tests/btf_datasec.sh | 80 ++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 97 insertions(+)

diff --git a/btf_encoder.c b/btf_encoder.c
index 26bff20..d76e102 100644
--- a/btf_encoder.c
+++ b/btf_encoder.c
@@ -2788,6 +2788,19 @@ bool variable_in_sec(struct btf_encoder *encoder, const char *name, size_t shndx
 	return false;
 }
 
+static bool variable_has_composite_location(const struct variable *var)
+{
+	const struct location *loc = &var->location;
+
+	for (size_t i = 0; i < loc->exprlen; i++) {
+		if (loc->expr[i].atom == DW_OP_piece ||
+		    loc->expr[i].atom == DW_OP_bit_piece)
+			return true;
+	}
+
+	return false;
+}
+
 static int btf_encoder__encode_cu_variables(struct btf_encoder *encoder)
 {
 	struct cu *cu = encoder->cu;
@@ -2834,6 +2847,10 @@ static int btf_encoder__encode_cu_variables(struct btf_encoder *encoder)
 		if (!var->top_level || var->artificial || var->scope != VSCOPE_GLOBAL)
 			continue;
 
+		/* BTF cannot describe composite variable locations */
+		if (variable_has_composite_location(var))
+			continue;
+
 		/* addr has to be recorded before we follow spec */
 		addr = var->ip.addr;
 
diff --git a/tests/btf_datasec.sh b/tests/btf_datasec.sh
index 31d590f..ed3c1a7 100755
--- a/tests/btf_datasec.sh
+++ b/tests/btf_datasec.sh
@@ -6,6 +6,7 @@
 # btf_encoder__add_var() and btf_encoder__add_datasec() in btf_encoder.c,
 # exercised through --btf_features=global_var on a small linked binary
 # and a relocatable object with overlapping non-allocated sections.
+# Also check that variables with composite DWARF locations are omitted.
 #
 # External globals and statics must each produce a BTF_KIND_VAR entry with
 # the correct linkage, and their ELF section must appear as a
@@ -173,4 +174,83 @@ else
 fi
 info_log "Relocatable object ignores non-allocated sections: ok"
 
+CLANG=${CLANG:-clang}
+if ! command -v "$CLANG" > /dev/null 2>&1 ||
+   ! command -v readelf > /dev/null 2>&1; then
+	info_log "Composite DWARF location: skipped (requires Clang and readelf)"
+	test_pass
+fi
+
+# Give Clang two independently used fields and a member it can drop.
+# The aggregate's address never escapes.
+cat > "$src" << 'EOF'
+static struct {
+	unsigned int seq;
+	unsigned long unused;
+	unsigned int mode;
+} split_state;
+
+void update(unsigned int mode)
+{
+	split_state.seq++;
+	split_state.mode = mode;
+}
+
+unsigned int get_seq(void)
+{
+	return split_state.seq;
+}
+
+unsigned int get_mode(void)
+{
+	return split_state.mode;
+}
+
+unsigned int ordinary_state;
+EOF
+
+bin="$outdir/btf_datasec_split.so"
+btf="$outdir/btf_datasec_split.btf"
+if ! "$CLANG" -g -gdwarf-5 -O2 -fPIC -shared -o "$bin" "$src"; then
+	error_log "FAIL: split variable fixture compilation failed"
+	test_fail
+fi
+
+if ! dwarf=$(LC_ALL=C readelf --debug-dump=info --wide "$bin"); then
+	error_log "FAIL: could not read split variable fixture DWARF"
+	test_fail
+fi
+
+# Only check BTF when the compiler actually emitted a composite location
+# for split_state.
+if ! printf '%s\n' "$dwarf" | awk '
+	/Abbrev Number:/ { named = piece = 0 }
+	/DW_AT_name.*: split_state$/ { named = 1 }
+	/DW_AT_location.*DW_OP_piece/ { piece = 1 }
+	named && piece { found = 1 }
+	END { exit !found }
+'; then
+	info_log "Composite DWARF location: skipped (Clang did not split split_state)"
+	test_pass
+fi
+
+if ! pahole --btf_features=global_var --btf_encode_detached="$btf" "$bin"; then
+	error_log "FAIL: split variable fixture BTF encoding failed"
+	test_fail
+fi
+
+if ! dump=$(bpftool btf dump file "$btf"); then
+	error_log "FAIL: could not dump split variable fixture BTF"
+	test_fail
+fi
+if printf '%s\n' "$dump" | grep -q "VAR 'split_state'"; then
+	error_log "FAIL: variable with a composite DWARF location was encoded"
+	test_fail
+fi
+if ! printf '%s\n' "$dump" | grep -q "VAR 'ordinary_state'"; then
+	error_log "FAIL: BTF_KIND_VAR 'ordinary_state' not found"
+	test_fail
+fi
+info_log "Composite DWARF location omitted: ok"
+
 test_pass
-- 
2.52.0

