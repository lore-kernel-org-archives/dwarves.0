Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796064422;
	b=Ac/tEKCdj6OG+LRpp15ifT+QxF6lYrK2Bh38Kz2DGyFsY3WuRvHi1H4iuEq1R1VjA3QT
	 9XZytsZq/ADnPsHIEAFJvrPYaVztTZfBdUaW7W71+HKa3cGAYbN+4MXBTHrzG6pm4qbdG
	 TBRBhyuYI3aWO/dygBBuHUFlBooWvgE5MXVKJM7dvI4srmGHErHeBpHaTmxrtQr6ncvku
	 bwqAtn/90ihNtE61xPdVxhzvkWg0eJwbEgRzXSW/ZX+0tvg48Ij8U0JeXgRY8PNdrUlPn
	 0bmSFsPfV3lc9lDxfi40QPY4qUvfBWocj0XI3aO1y63hmeYmZIKSkxbB6ymB/DapDMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064422;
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
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID;
	bh=nHqz2HmPD9jZffoAFZWk+3VPfc8/aTTMHJido9pW6F0=;
	b=rINKqEzYDJsp6MCzctyD4QwlwSm9biLK0pR8iiLUDoN+4E133m4jSJK8ED7NLdhOiGas
	 Md7I535qpr1VfLW5z9PD4PSCwGXaDQbKaBAA9whzjG3JdCfpC6b5/Hlfk7XABq1KIZcuZ
	 WZ/mGYTzm1z+pYCBdeW1Fd8j2Ze4d2gd/I3699fvzAf0j4ePPh4/g0phGSJOPlfq8Ay/z
	 ulOEVNYC53y3vf4SebEDgu5cDfcOt7OJ4AONCyvYcCUG+IVHIsXE4kY1OtirypCngT+7t
	 BuvSJ/DOk4E55ezjA77cnJj3oxpFZk+dLfi27ie6/u3ijDPuaVrNK4gfudndbauXWbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=mKCCPOSR;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=T16mYP2d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B66606A31C;
	Mon, 30 Nov 2026 18:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33B66606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=mKCCPOSR;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=T16mYP2d
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUBj3Ge862203;
	Mon, 30 Nov 2026 18:46:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=nHqz2HmPD9jZffoAFZWk+3VPfc8/aTTMHJido9pW6F0=; b=
	mKCCPOSRNC5bJbF5c3EM/ZdSRGHhgv5cbAWF/BRHaS7EA1sKL9J2xFYGQCUf7gpX
	Ml5Cml9dA+VXkCky3B/4tvBIOT+WBb4O/DKuqOcCeWYudu1PW7GvUoqCcOVI3a9y
	BcZemmTcyGv9deHHjwjSDZyqD1wsD4qZ3zlNcG4suNKJLWLDve+JEiKV978mfEm4
	tH5A8k07nVAp06DFGOrTFXOZjOW1QltHBuYgtvbOZD2zfv2h5J5Dq68I38TS5Hvg
	8wiG3i44QGJMbo4kop9qJNiwmnF4g0mNIXy8vS0KSbNSV+zlcSo8UvsDnXkx0GaZ
	WWk9y6cpz44TnFKE1D/8aQ==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4j7nhy2avx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 18:46:53 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUHn40c1780260;
	Mon, 30 Nov 2026 18:46:52 GMT
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011007.outbound.protection.outlook.com [52.101.52.7])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4j9cmc5kc1-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 18:46:52 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xKkV9ZlDLHOVbxWHWkc2QIfPTQl394BKcFfQmbWNEnHS31iPdeUG3O8fpMjafxDljZ33z0aA9OsXLRVRBFZ/eAOwtHAE7+ekXcUtJWlGldGhTD+U+K+yK0PjlIvHCwLJ7JktxAC0XHCFbNneLKqxcLYlYd1IPN6+DhFKkwTmRDzcKURwEyd1Z7ycdbVYP/Glb7xQwxU+OgXf9Jcefpl5SeOgOcV5WlfXJWMecmOlI6Dwqii2WjAgIS5WwfNoqluzCoGLUagtSJHnUFuFhkLvEYlOiz13sLoYKdE+ZcfZzAC2CmCdXkq7Q3eWcPfGmm8+Y6r+HY1zPtOCGeNoY+Kkng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nHqz2HmPD9jZffoAFZWk+3VPfc8/aTTMHJido9pW6F0=;
 b=jrnBvNvlyvTXBDi42EEm7JUEawRnNTbnBjAD7Bo1a99GVNZRXXjcUYyliYh1BxXxNRzQJkvuQsYzrMFe9j9mQvjTrionrop1sRFRWTZ5LK8mKEckR/e2xqiZJ4OA88p6LCH1jrKZi2i2sWtqL5uEOafm6mnuFOSon7C27uc8Gqdz1tQd/s4cyGum2Z80ywpwk98urnZVGCZlQB6BLIhZy2FQ21G2mNqQ293k9GKN3crb+IdefUAvQJy3pa+jQ3KoaWj0mU2Ic/lSlyFfjyNZiXVbv/KN1O8sUxrpjLrjLvjaOBX//VLnZgL0jSDb+eAN9VfhlcGWvY3dji73duf+eg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nHqz2HmPD9jZffoAFZWk+3VPfc8/aTTMHJido9pW6F0=;
 b=T16mYP2dE8KnRRBVqMHbwjsaw8vJcWg58MMJjpZonKIx8p64712ymjY/kaEihNR8q1/NescYgd58kAsBke9TatK2sG92jm+sFDbuk0YctVZy51gATxP3d4ZpV8z7ZeCfr54e5hY1Yku8GHkHCgM+iHBS5fmuvsMnoQlCyIxLgHI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by DS0PR10MB8102.namprd10.prod.outlook.com (2603:10b6:8:202::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 18:46:48 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 18:46:48 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: dwarves@vger.kernel.org, linux-debuggers@vger.kernel.org,
        Stephen Brennan <stephen.s.brennan@oracle.com>,
        Alan Maguire <alan.maguire@oracle.com>
Subject: [PATCH dwarves v2 1/2] tests: prep_release: use $VISUAL, not $EDITOR
Date: Mon, 30 Nov 2026 10:46:36 -0800
Message-ID: <20261130184641.84850-2-stephen.s.brennan@oracle.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261130184641.84850-1-stephen.s.brennan@oracle.com>
References: <20261130184641.84850-1-stephen.s.brennan@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH7P220CA0114.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:32d::8) To SN6PR10MB2557.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: a87bd39d-813e-401e-38dc-08df4f12498b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|56012099006|10067099003|261022105027099003|261102130727099003|261102123227099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	Bazc8FCEc/ta6Hmqks3ZwOAfip1KOxb9mWIjX/FEXH87l6OkR+mVekgKS4dSkA9a+pDhbNi0Nhm56Ct8KNGXweOR9IC4NrMKuBskBMaLKrTxo/1/Xkop1+b1QXRM1W/mGepAmKBxTboF+4XJQjn2PNdMgvU4fN0lnnzkCYip9n7xBWXeidOu2kpZOpiLQ9XNfCXf2YgKImg2nqSckwy8aSgxVQ7u8AdzzulQo71IZcM1tQ696qclsPR8Ewf7quOGIGyyYe06zItBY9kXPzxnmHhSGnEkx5aWBfnU2e8qOOGw31/6sqoy9HZ/OXyWALySAAgqTHs8RppQpdHcfNm1wsFPywjcsQWAGRtG6ehgl8QB4K/8ivB9r6UobFgdP+KPAGvQhN7Tjhdda8MovAztB9pEI1tot6uyI0KCZXGL9WbKZKGX0nuZ1lDa/RiCxRv1U13e5HvZr7f4kAM7zy7K5SPREIZytZ343MBsM2JRQHADSvaIBHGmKL7xIcklwdbAS4vWFW3aO8dDCuzj4zHnbfuE/K/6Cpp57JLt1XezXtPt8ikRBeG832DmriqYXNMSIJxmABawCuEBMlcVQf6DOybUWPQRSH+0IPlFTiFohCsYf42K8KcCcAE74N+WvhG5NjD3tDNDpqy4m3Ja4d2W+HJuSDrL7jNSX1pfLec/n6Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(56012099006)(10067099003)(261022105027099003)(261102130727099003)(261102123227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/X/fzueyIXGZ0ROR/d0jeF4hYN1gQA0Tp4GDxFvF3cGJaIvfv+Y9rn4ePltS?=
 =?us-ascii?Q?u3yBfg4cZWhsxSKUS7FQqA/rxClqXt8s45lRsSydtCqvuIAa5IPr4XXRi7Ft?=
 =?us-ascii?Q?OYimw+NP7CQ4iE3JtW08sbiKCz7tb2cgZG7Z5Er8xOFBYVGCMj2/+GrZzaNT?=
 =?us-ascii?Q?xf28tBizKV4krHZxBPu40f6HrPeuBLq6RWSJhH+g57l9zX200juTFWF+65hN?=
 =?us-ascii?Q?5Ov6eAX0jCZoTqxfXlhw9LdoDg4hvNqhSlSp31rZL5xrqIKKbCq0xgtFlpcZ?=
 =?us-ascii?Q?yDQnRcF+NoA8qcYa46AHiUok6sFY43w4vCfjjmJEwepzmbdwUI3uMrawLp+2?=
 =?us-ascii?Q?l/for17+hBGFw0gnvbNLLXzDzikGvJiH3htf+pHMNwWdAXUYje0hxBvzcfbG?=
 =?us-ascii?Q?d1E/wr5ye7CJ28//f5CueiRc4UZ09A+72Ti5Hm8OsbWucwmngjQWn3PunO8r?=
 =?us-ascii?Q?HhEcFWIGmnm9QOVahY2Iw8v/qCvCimiXilHkaebOHzW9RAez3d2nBJOnpKQl?=
 =?us-ascii?Q?nKzYupPj4ceeA9D9HwoodBmmAmExom84DjAutneCFJ3ncQTjad/0CorJoN9S?=
 =?us-ascii?Q?1OZDY7rI9vLMX2h+BxyhgRXUMLCaW007ndlVEA0+op8yWH/pQ7zkgMRnnfVZ?=
 =?us-ascii?Q?HvxngSNEhbZ/3LvFFMy5dVdtQf0+uTnUN1BU1A+53jvg6+TcxKHY2J3soVEg?=
 =?us-ascii?Q?p2MqkmD6T2EU5xWnBYqzGpjPF18zBONySLBY0H/nkpO2zDyY4GE+msc6Ji5D?=
 =?us-ascii?Q?GgdZttGS6X4Tb7V9l57k9N/OZ3FolQpNJs2dd0sfU8/BimaatX3RKxUiObW2?=
 =?us-ascii?Q?i17a+fZXWkcGyUOrd28bcFT817GIEpy+1D26R396WQ10O0gAhOUQvHM7sePY?=
 =?us-ascii?Q?cNK5U5CXeNUySkUP8Sx9c3yFV/SuwUxL6EH9h1p/fmBhRwfGfMcFCV+EDhb2?=
 =?us-ascii?Q?LOB1+KU6dOdhClwYxKW8G+HGI1tFGAkzkroz2mA78P+r7BiQ5NFEsmfe2q1Q?=
 =?us-ascii?Q?6f7JIuESo1/8AUVmgob7ihLx1uUpfH2oBBbRrGjb5iskTe4R02HwaknnIWPg?=
 =?us-ascii?Q?3zwXqN0g+wIpWI4fCmhU8KxGyZT4+0rhgBjzmVnzSVTluvySrL7PDi/mKHgr?=
 =?us-ascii?Q?g1aUkRljOJjj3DB3LPRpmW7mpJm33k3MBgRQO2AVCno8OZsGNMvSdMTR5UAb?=
 =?us-ascii?Q?0zMM3lcKIkDLSBc7yXuZeRnF+aWB8UVp0HmUJ6vuPtOKqrSN+1srDLX6QrbT?=
 =?us-ascii?Q?oP8UckxvwRNuog1yXfJbnmAk0kR+kowgARkfEDblFKTMbgRb9YbulWBZCDw+?=
 =?us-ascii?Q?HgWEHVlvRJjpnuQ9vWLuqR8mPOIK+MyOwmrYrnz9rv5jWXOy9IpvsgrSmMap?=
 =?us-ascii?Q?VypZKC44/NYlJBVkxL3VA10T7vCX3nz3XxQ0VZzfqrusxIG/qjY0jynew0iW?=
 =?us-ascii?Q?wQQK4OUgMd8irKMg15yfjj4fPSVNUo5VLuhc82Fhr6Y0j7xmVkmhlVoUifRk?=
 =?us-ascii?Q?RzzcgQ5TYal9M0/igS+DKY3dvs8iSWKQMXc1iNHPTgMKMxT94Papds39DySK?=
 =?us-ascii?Q?FHJxHY9YOnaYF5aEXIy7Bsdmp2BlTvN+CljopwtXIiOQFJ3QY3LvjSTo7aab?=
 =?us-ascii?Q?F94gl7JPm6eRJqwvIGAoADKjlE+dDHHjda+VTQrFoja3NbhVzEBcWJOzj80r?=
 =?us-ascii?Q?Ii9+9wWukFuLCLt9oG/us0GhnHammgIUmcihq0EuZBJBtppAB377NkAMoLWj?=
 =?us-ascii?Q?25MxaOJ/IvJO2AYxVyutOk/phoVxpN0=3D?=
X-Exchange-RoutingPolicyChecked:
	DpklxIjMOe3zRPNnb+XreBzzXKWCWsbVGozY6WDkKDWBlUgzFCp5C+ZqUBPLXdBOELsohLcML7nxRbY7obMXexNcRIFxr12RdQdWAvCiTqrfuRVenkdPrxXAP7T9+TXfBCpZlQosaFlCsCR0nY6jhz8PE2lA7j0P3QhQgKGOgu98IlpH6rAnb0iipM7UXjZrhz4GoD/GA4kp9oZ+ArLCTfJFxa7mwIItyCWP8A0PXekcZb59h+p8PdCWOJ8QfZKATnG9mbfnresdiSgvy57PDckdzZVrXamzx+YMGo0PdkXnbZyExkED7zOSg23TmOkJN9iGK21O35miWhlnTjRy3g==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	poUZqEk629FCRT0qiRYhaeYZBdG+zsv2cvX5zz/cMOnGYqDVwquoYjvF3oT2yZjq/as09XwckjYTSwROK55spjEUIxvCTI+7H1QHW610Lrcr199EljtEMe2IREOqjPHBYnuQU0aana4TtYU6ex6BjI2WghuaFmm9XoEjpT2jN3u+2jSKFRxhoXr5TCyZwoVpJJhMIbG1u+PIfmze7su5Bu8naqOwjHhYKHOOtSYaozYg/U+6GWWBUO9DDtFRjVbSs4PmWHzIiO1K21kE05wtLoXOikS/Mp/3rbs5IbcVdUrD2d8bE1DT4PygnlFdiU22CGd2QJjtmt9jdrWTXelHckkxJfEjgYxSkZ8HxfobGOL+rk/jU9bC/vp83Fo26FqCT8ONwiF/AZJC6mBCP8sDpqlvLm21ppoGf9UhNzPW3l85j04QMWIU3MqGDpAjLc8dIGs3n5OYBfITtwTUUZfSQ8VtqYkesiSvNotdPbEVkQbueFfFK7A6otRqWQEyrfnFKssvTmKIeC4ezhasy5RcNzy0gJUFF1cONUKzTtDr1T15oy62NTABjLRPOcWEIyKvr/prk6lTjk8u0ybi9Q3NzOUmbV1+iPTnRwUgeYuDHjA=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a87bd39d-813e-401e-38dc-08df4f12498b
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 18:46:47.3908
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0bgIJB5N/BzF1BCxbYvRHCUqhSFuEewBeHRHAFVR33hHQ1TTnUgXSdF4Igv3HJzmBMfCoJpbMW+1hIjHi0GLZ/ov53PKw2Gk7tf2JUE2BGA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB8102
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 mlxlogscore=999
 spamscore=0 phishscore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2611040001 definitions=main-2611300074
X-Proofpoint-GUID: fD0KhRCRZ7by1pjzlOG3K_902HeAGoBL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3NCBTYWx0ZWRfX+9atQ7husnCT
 GOfBFjL/KDATtGuB9+rA2p3eqtz7r3IeQGTHhzD2Wfb384F1hzzUhTtpb9BH8krkyLY/ZADsty+
 h+FdEoHJrlWPSPlqXWwHFOWh5ACRjFI7UhbX9c3kximt+k7oZd1c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3NCBTYWx0ZWRfX7KN5MROVy2qU
 u6xGe0HhWRntn2CjlAmLHKmyHPcuN7eD/YBwm8LbbC5622+AtCybje3nJ7WWi8vkx9Pn5ZeDq1b
 rm0XohAY4Y61Y87ZtD+EG/qkauI2kgEwmhhTl/auvkmUYVAQ4gfX1hpI6VHoTtPDmOmATmSEiFW
 igc6RSmsHDPsMBDlDzki/x9UZD6gBMm9fIWzgDrBytQUeRlufwcTB6ezjiyFaJZWHkanmwHCzKe
 TJcqzQDYLeicolVUZJ9YBOco2OWp7BF5bRSg86Qf2kR59NBNKdKtCJM/tIDwb8+UY3QJFy20e0k
 LtUa/oKb3Yvq+HSckolG7Q0SsytWFCddctEYHOjb69UY9FpOraStMWgEgD/O6k/LNh8KKBIeWm2
 pUZtIhsgvGAqTc+5SPNp9HXF8ib0qO11wRzT6bfOSdHrDG7PCHKYiXKJyutzz/wTAjv+cNOGefm
 3s27Nn6Bqu6Bp0D/lkZQbDmXmc4F689Qmre/XMOY=
X-Authority-Analysis: v=2.4 cv=RZ0FmFtv c=1 sm=1 tr=0 ts=6b0dc49d b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=zJRp6_cAMcgA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=RD47p0oAkeU5bO7t-o6f:22 a=yPCof4ZbAAAA:8 a=u_f4Ek3x0INR4CqL5uIA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12101
X-Proofpoint-ORIG-GUID: fD0KhRCRZ7by1pjzlOG3K_902HeAGoBL

The script uses $VISUAL and only falls back to $EDITOR. Systems with
$VISUAL set will open the editor during tests, which is not what we
want.

Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
---
 tests/prep_release.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/prep_release.sh b/tests/prep_release.sh
index f8b86ff..62728ec 100755
--- a/tests/prep_release.sh
+++ b/tests/prep_release.sh
@@ -642,7 +642,7 @@ esac
 exit 0
 EOF
 chmod +x "$outdir/mark-editor"
-export EDITOR="sh $outdir/mark-editor"
+export VISUAL="sh $outdir/mark-editor"
 if ! bash "$script" --yes --no-commit --no-tarball \
 		--no-build-check --no-tag > "$outdir/run.log" 2>&1; then
 	error_log "FAIL: prep-release.sh exited with an error:"
-- 
2.52.0

