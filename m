Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152136;
	b=yoSwZHpMe0r88/azSZF4amjAyyLpLynhRiFjp8tgM8AMVLQWG556V/pns7gNgxf0qz5r
	 5txvZ34JNtl0/PS2qGTQWZSlEqkqIihk0kmB+F7X9wXjuLr4oE3SoQ3UuWeJYXqQvz70j
	 /WJcFN5gHBNrVIqrYiWKyzEpTSSD4kAcm9LACkleMWhjLcnQOWzZSj586YK6z144Al72d
	 m+Q8GK1QMx1Wg8MINMRN8GSs3waAq6JkTYj9iAw5FEH81QWl0noQMu3r0TotQ8BKmt7tA
	 J1JlnyfNavhtmZeXyfLxBRgOwO8sUV7YJFJRPsPQ4khFPh+nGdjfWTE4sWb3bVj8dTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152136;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info;
	bh=tZayhlC0JUyDY6L4jcGBTOn2Q86VjkN9glt7ZoKZy0Q=;
	b=bzl8uWvNTB8jPhujRxTBqbi4guJs7nJ7ds6+dYQ53+n0IrkuFtfM/N8Tzg8p3evZT/VP
	 2Xd1czZy2CWtG8K65xJkspHywW3rl6l5IxhDhq/eQVi2Yk0Xaed1QK1rk6o/eOvzLi083
	 yX5OOoMgVQqkjojJeK+6ygCKuvXPbgjbLPgJblFFqAxtgRCdKZ6KcVB1dbR07FvA3tKmU
	 qyFZ48f+vnsY3PtLKdz6BunNWpXTzk1JT4LkSUuHBQllChZ13a0l90Lj2ew/UXLPWeuWT
	 EQtuMA8P5SziY3/VmKU6C1gexjSE5cpSCuD8YzDj3EkRmtoC1cq/EAJsLOWM31xhraw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=bXi0Ut6p;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=t5L9doH+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CDA2606A31A;
	Tue,  1 Dec 2026 19:08:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CDA2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=bXi0Ut6p;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=t5L9doH+
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1BKORq3876539;
	Tue, 1 Dec 2026 19:08:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=tZayhlC0JUyDY6L4jcGBTOn2Q86VjkN9glt7ZoKZy0Q=; b=
	bXi0Ut6pBihKqnoUkfXCkkRWx+qAv/oFqsiYQBqPjYJawwl71ODYNBrT9hHNdqUO
	hF6BL+82b/WNEzA0IazKJ5W3y6LSClp2X6y0znP1GuhYigPYCmqbTf+VP/p9cOFC
	J+1jHDTnIqIM+fe3A1R/VEtdCabauvm9ssyjYKgkaVXAxAa36Wx4JoggADp0knF8
	8kM/JiBHpDS2g7kv47WF9pXmmC4P9f49KbNcY83uITEgT23u6cuYTS6cb/2O/YtD
	SnB9HqzOKzbAfj28A0RXEVGBWo0NVqm6Pj9lOoU4is0TemJ2rRbMzLkfWb1l3LY2
	508WJGHPCZrp12IkO87RLg==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4j7ncav84t-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Tue, 01 Dec 2026 19:08:47 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1Iww2p1850185;
	Tue, 1 Dec 2026 19:08:47 GMT
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013010.outbound.protection.outlook.com [40.107.201.10])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4ja3bpabta-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Tue, 01 Dec 2026 19:08:47 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CGGB7eOSIw2kYUEclzR5+kum95wLQr9zTxb93WMwsBXTcAVcoX0k4uTBYNOYinNywh6zZHCbV8Pz2kV3hQFkZfOFz9+/A9Jwsd1yH1uzt8bgTyqKTVcNfV4d8J7Jj+D/w1+bY3TyyFbin+TEqOvByCpwhDn/TcufjdHJRKuEN2/48RhR30RVLgGVoWtNmCduQBK461yl8qgZ6C0O9gB7lmqxFnIbiFiznf0ZU85zXf91X17HO+vjOuB68p+2qlb9LLsedaUR4zzuWN8zo2auaETzDbAn4MHuHHdQ25pb+3o84n6fGeU0wxrXWzZA3RVWf66rn0wwNlg2MrvX3N9abw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tZayhlC0JUyDY6L4jcGBTOn2Q86VjkN9glt7ZoKZy0Q=;
 b=MbWKemSNdmHV1tI4183/G5/0sKMUuC8D9jJqO9qxdAcU3y2uBgA/rA6KYOXEXbMotjqTaZbrrs3qa0Xs5bEqJB7skB+CTKOdN2NqerAZzCV3JvbmvDv5XbddJPV0hB/wGTfZcS0IXrNY8QtRR8cChaiLGYOH+/VwC8SZ4KOz/AAQyQJ2qJ8WKOWFx6YU54PJXrvOJ0jY7DHiC9r3dlDxek8YanurIr/yFqg12KfOrtmK8V6I0F4hsJKyBm9xpJ62bSHousWhXCppsgRS2o5XMYGln1L9hq6gCCmiw+0UJ6mIm4UBQvGhTYmbhHFsLXuDwxW9mkdr1kcwp5+3/qNJWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tZayhlC0JUyDY6L4jcGBTOn2Q86VjkN9glt7ZoKZy0Q=;
 b=t5L9doH+/Sd73DX2c07vN0vTvdXVbRLVSvwRqYmTz8fhLe81Qtx+c5KATOWzkJiz7gKWPtmCC2KviF7A4uRAkn80MdbUTBTXoNq/BcWdfE3wlgxhw3staSWcaPBUgpX3QSICHWsrMzCu2RcI6DGPV5QD0j6L011ZD7uDM/zz/T0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by DS4PPF80FDA9397.namprd10.prod.outlook.com (2603:10b6:f:fc00::d2f) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 19:08:44 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 19:08:41 +0000
Message-ID: <f821edba-a2fa-426d-8b5f-8cda288bf4ec@oracle.com>
Date: Tue, 1 Dec 2026 11:08:35 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 1/1] btf_encoder: Print the u32 overflow check offset
 as a u64
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
        Alan Maguire <alan.maguire@oracle.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Clark Williams <williams@redhat.com>,
        dwarves@vger.kernel.org, bpf@vger.kernel.org,
        Arnaldo Carvalho de Melo <acme@redhat.com>
References: <20261201183006.401544-1-acme@kernel.org>
Content-Language: en-US
From: Stephen Brennan <stephen.s.brennan@oracle.com>
In-Reply-To: <20261201183006.401544-1-acme@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: IA1P220CA0031.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:208:460::9) To SN6PR10MB2557.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|DS4PPF80FDA9397:EE_
X-MS-Office365-Filtering-Correlation-Id: e5d04351-9555-4bb3-5769-08df4fde82ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|10067099003|56012099006|261102123227099003|261021121427099003|261009223027099003|261021123027099003|261022075727099003|261022115727099003|261026121527099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	3bv5wFe7/BOQp9P+3RGOihgTiohfW1rtuy4whX/P7Ts4EG5nHbVO0E3b4hmDCf3Y+Slof1qewzsU1+PiTWw31S6UxFMGvlEZ6D08oGz9/tr5mmNAOVmNQSQPtzIiTwHMDRMLfeAqgx5v/83CXooLlQ44yRnmPeBidQh/QabyNghTrEX7IV0WezXNL3PvpwVIVIZk91nBNlxLDCW0fSyFRzcf5hNqvOsUU4MWnzM9ddgd6E0MRI+iwIeShI7xcpzXU93S2rxh8MzqA+VdxBdsUDMBy6PeWW8n19y0PhP+Koxzm64fRKdUs8znOYItKk0qiHIT7pLeCgSkRtkB8B7Ni5otrrFZTDkwo6k2Czb5hJvqQT5OCclhVg5EmhobetffIWFtEtSKeX3PlhaLKzO3e4Q/B8JS6Is7Av9HbxQrm38RbvfI0zZiRZk2yHgbi8Gvse9xwKqbsRcXHwmyf5aYspSvY9YiwoqnRiQ1T810AKBPepu7JvABSV0ubIGuxkb2ObDc6bEvrF36M3tJUcqyI3XjKYrCNeqGDQcBfuVEjjcw+4dkhj4rlS+4KSfKMrbLgbHH0Q5bG19dpH/MvI+n4bFCfcI3jhfkRHzXoc93m/mQgS9LHcSNa6GXcwn+3L9LWqSiAdt5xZui/YixlfRyxMJv3kYBlOaFwYsJKx3VYqo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(261021123027099003)(261022075727099003)(261022115727099003)(261026121527099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZnQvMy84dDFycWQ4UTY3MndhdHYwbWFqRVZHMDBjTkZWc3IzS2JpRDREektO?=
 =?utf-8?B?Tnk2VHMyT01TU3ZMUjdsWFBwTjRCZE41UWZNZ3N0b3FGTFJhV3NvVjdFbWhw?=
 =?utf-8?B?YSttb3ZvNjBxQjNzT3BPbFdnZEQwTXBxRzJyalA3ZGxqRFU4bHI4UE04aElU?=
 =?utf-8?B?SE9XeHdIdUpSMCt6ak1CRXE4aUF4Wk5FdnF1SnZuRDNKR3dEKzNrQ2IzWFpY?=
 =?utf-8?B?Nlo3NEw2WnFmWmQ0R3h3TWZDbnMzNU8wRWVIdkpFRUVKUzRaRys5TTFXOXJm?=
 =?utf-8?B?QVovM0pubkFaNjd4eDJLWUFDUStZNUwrWEJzbC9LVEdQdXE3enBHTTlxeEt3?=
 =?utf-8?B?SU9ESFdNWVk4MTRLbnhxS3R2YmJqZlE2ZUhBUE5ZRmYvZzE4MlJRVFVoZEc0?=
 =?utf-8?B?dks0UGpwdjRDRHVsSklmODdLY3d3dzBWcFE2ZkFucEg2RVY0VytJRHR2Yitq?=
 =?utf-8?B?ZWxRUTB1ay9HWEJmQitURUZaaHB0cjV2WG1sTzJOUVFnSUNVaVRoQmhjVEdV?=
 =?utf-8?B?L2ZUQ2JqK0lJaGJIWUQrQzJ4T2tZemRrSithdis4RGZnTmErK1U2ZytZaDNY?=
 =?utf-8?B?QzEyYzg1WWtBNHlFZVU2dFNONURHbUhHak9meFNOWjFhTnAyVjFzb3grLzNi?=
 =?utf-8?B?K2NtWWlKdVBuTFk2OEFtOWdydnNsczAyTjdXMjNmOE0vNkFwVm53L01LVE1E?=
 =?utf-8?B?ZVpKczVFVmxPVGpPOG80cFEyRU5MMWVoMnJLbkZZZHFNZVNTaWxuVllmTmhR?=
 =?utf-8?B?dWo4NFQ5OWdvblBmLy9uUWs0L09iV053NG1ucU9uRGJEZUNxd1BuYnNZTWFr?=
 =?utf-8?B?eGdpdW5JdExIN3BGYWN2Tk45NVpkMnB1aGgzYld4SmdzYXRrWTVrNGY0TnFv?=
 =?utf-8?B?M05XR2xBMmswOEZzSnhETThPTlpURXdlQ3cxcFZtZW01Q1RtTTR6UTFPbktQ?=
 =?utf-8?B?OUoxOFRpZHdtUUhlMlZla05Pc2pRaDNjVVJ0dlRWQkoxV3F4NjBnbmVRK0ZV?=
 =?utf-8?B?TmNiS0xVcTRPTXBqd2hLZW9sZXFKNDNQaUNHK3VSVVhjT0JSQ2lxalVlTGRV?=
 =?utf-8?B?WmFPa2tIUkc0TkJCVXhqU2VjVXRLR1hRaGMzQ1J3T3psVmFUaTRGR3NNek92?=
 =?utf-8?B?R2FqZHVlS3JjQmR2SnczWkJuRGhJN0ZwUWVIbXVnR1VURkV5bHBST0lCazhM?=
 =?utf-8?B?ZklXWHNlT2hxeWQ1NEFiRUkrdjJSSVZhbE9QS2plTkg4MG95SmVOZHBkV2sv?=
 =?utf-8?B?dHBpVnR1dE5sejlzUW0rUkFkT1hxWEFJanoxbllzLy9IaWJkak04NDZtVEhY?=
 =?utf-8?B?eGRPVHo1OS9zdmI2L0xPL2RXLy9Uc3pMUnV1Qml5QkxyMFVXdlZPZ3FQNHlC?=
 =?utf-8?B?QTcwcFVkYXNsak9hVGlRcEdaZTdGcGdxemt2bHBxTDZ3YWdRTCtXVFZFYnpJ?=
 =?utf-8?B?K0dKMHVPWDFNR3RmVnJjT3pKUHpheklTTTR0UmxBeVFULzY3NkJqUzlZeGdU?=
 =?utf-8?B?T0JTNzdzMzZ6djdoVFlneXJ5blNaVFA5bkN4WU1KNzVHcVdMSHRaRXVDSGZx?=
 =?utf-8?B?c1BFYUt0NDllMy9GalNXa1VZT2FxcklzUlRIOVVlWkhwbTV5cEQ3OXlHS2Zj?=
 =?utf-8?B?ZEhvcjUzS0N3SnRzT245V3VIN2hlVzhRSnRxdE1Ic3VmdEdXNWRuRDhObkZs?=
 =?utf-8?B?QVBDY01tWnJTZUxVVkpwTjl2RTl6T1lQWU8zWkw1b1lUK3NDcUNZZURuMGpR?=
 =?utf-8?B?ZG9XejRzNE01bTdBb052K3lwZEZ4MUdKN09KYThDNHpxNzdObEZyMnRieUJZ?=
 =?utf-8?B?Vis3UlA0alZJaUNINFdBVVk5OHdWTXIyOVgvWmtpNW5jMDdJemlRNWI3SzlR?=
 =?utf-8?B?c1F3a2VPaFBiblNQMlY1a08zZU5oa042dEJnQW52UTgzQlRUOEtCRUMrYUUv?=
 =?utf-8?B?Q1k0Njk4V0x6My9kZ2V3T2xnWlRhbVR1dWQ3VGpjZEV3UkIvOVVBWVRVWDdY?=
 =?utf-8?B?SFB2WHNKWk84YW5qYkNaYit2VU5YWjBqTGtHRlJIWGN6NXd5ZHdFRlEyMDZT?=
 =?utf-8?B?Z1dZZTI4dlNTMUd5Y2YxdXp0WlFtanJXakdIcFhFNjl3eEZuK3dmOWZDVlFX?=
 =?utf-8?B?WjFvcEJnVjk0TkEwNHFIS0xEQldUaHhvY01MMncwWGpocDMrbnRQMTV6YWF5?=
 =?utf-8?B?dnJWdXhlUkxGR1lDbnJqU21RaG9kZ3lnby83ZlZpWjN3OVk0cEpaNThJY0RN?=
 =?utf-8?B?SXhBbGltRnk2TnZKaFJpbVBhaGRINEhENkdEeEl4VUM5TzNYQ1E5dC9TM2lM?=
 =?utf-8?B?cDQ3N0V5aVRQKy92Z1pXMXhLbmNOVHd0YTA2RUY1RWVsMmNIZXAzRDlRdTdn?=
 =?utf-8?Q?QS5Hg9ZUwgDraBDw=3D?=
X-Exchange-RoutingPolicyChecked:
	ABBSfzUhcXW9VGGkr28jQiLjFxnWoLQIrHeKtXinxCFcMbpcspGljsChjA9YX930S7yEIM6iG5C6Qxryr9MWj/8IIAEYEAfDFIEUK2pDiz2x4NGPFIPTwSYIEXF+7LlHoHqo4jEv+LJPcc1x0a6ZMxhRFSgoZmYDm9aYLOW2LckUmuA+t7fJ+IucSvVAtu05ODzuqroBHBpxSdO7vl8KZ1gyZyyCqHelwW10xvDvDaHDPJNgsIj9hcUuTqVelHhkR+opVvGtKqX4mRPDdy073XIpUHQIQFv643tkTUgG7S/ZRyqQ8zh6woIxRguAXlyJJ8AdfT2Ja9VzlC7Oq5DBfw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	gTxi6GRWmrk3bELzgPPbkjVh72hK6oJEJ+8QJKfPYaXdY4JqlL+Eb2Y5eFXCaJvZRGoqHU/ILoe9dIC+1Odn0P0hyKBvP2f6zvCfMsRW9UxXwizP2bSk+zpFjKA2YoCGhf3YOPbkpbh8Tqtr1OLwsabQ0xgtIcmF1YXSUVcYtmRdZ/NJ1BjiGAmfhg6OLWoVI3WvaEdJEanO7GLUPf20s8ZZ7LuMfEHif0702S25d5qJc32hfPcmjDLK9sfyVNV8p87N2BTNKFEsPamaMAoP9f66fwJgkVPicaN9aGKhMnMpQWo4kL6EFos3m6EgeZeIMccCUgVO34IyXcRYV7zla91/5I/g1Z3Gjm6E76z1YbuE1CQgnXxIPUYJO2NRUtvC3gEYxeu8YPgaKf/ltl31mQe7z6CHNuo/2fQeeq+p1dVAxJQWYMkliqn2nGBV4gb1UoL/K1V/ngchSrHuznFvnas+0qzydkcmqgMrpRdC3yG12e9GW9r3Q4UxZqwFHaB/T9lAv7ACK3LLPvxK2C113eGrPT0UENjRKusNDILVyReOXoVAoz/YecjT69YhMooejX1hSnzssGtUGYvgliHAmu1PZmVSAU+0gQrE6lJnc5I=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e5d04351-9555-4bb3-5769-08df4fde82ee
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 19:08:41.1712
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6dAIBm8U9MrJPcTuSq4/dRU2l7VBO0EGwK+my8efHXByLRQcpp8cWN7rZcnGkN3T7YRQ06GQkTb1nZ/g/0YgZqd0J52XIEP1GoiySrD56fo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPF80FDA9397
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 mlxscore=0 malwarescore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 suspectscore=0 phishscore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2611040001 definitions=main-2612010076
X-Proofpoint-ORIG-GUID: GKNTDocCoYQTHlFlAKb2uZLjlhBuosc3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3NiBTYWx0ZWRfX95HFXq8GId4l
 dXo/2lpNZaeVTOFjIpU6GRPjFDoyuKJdbHxlwCFDLak+9QExbtVsGvmtqShpY3boBTL+3A4i/yJ
 xYTy1JuGBN2Nz9Pgn78PjED8gp6MPh9+aWUicNgEu7TNmrI6YNLrK7Bt7/lFQcKr8vHDjDh3pnf
 bILiajHIwooRMO3QwqcYt98ZrJ9IOrnqxU3x1iJfGANHJxPb5HsCNZI1YOJdAnCALZsAmT5ekfC
 5rpnS+nHUScGKldjAoKMp8GQxrngFUN4AyW1p83S42T/KpoWAVw+gCIC5WZL9AdTinDHmFZ+SNe
 Yhv7pvHjhuEWCUicJWnRXAigK4MNla7SiZUNBEX9OMK4G/Vc2AOoDEoKtedK4Y4donf5pQtxNMy
 aZ2E1jtrkNJyJ6wq+w/Ao8mgGr/K3iUj9UpezCLTEMuWY9ZQHgAuMibEcI+cvxzUucsyt7MXWwL
 yHlSG573yBjkfltGl+4JcD/ck+z/wD0VOlGfCEdo=
X-Proofpoint-GUID: GKNTDocCoYQTHlFlAKb2uZLjlhBuosc3
X-Authority-Analysis: v=2.4 cv=PfBqFShd c=1 sm=1 tr=0 ts=6b0f1b3f b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=x4eqshVgHu-cdnggieHk:22 a=20KFwNOVAAAA:8
 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8 a=lEQ_WbnT6UJLHq8miM4A:9 a=QEXdDO2ut3YA:10
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12101
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3NiBTYWx0ZWRfX9OzF6PD2f0DE
 mfw3YRcfYVtMoseGMlojkZH/32age+aLbcX7+qxoy+7+ZIbKTIHc2RbkY9wTVK4LK+ploht76Sz
 q0NecMizW4JAZ5/c6mBxuMBBvz2FuN+g5+vEV4LNAh/H+yVHqiHN

On 12/1/26 10:30 AM, Arnaldo Carvalho de Melo wrote:
> From: Arnaldo Carvalho de Melo <acme@redhat.com>
> 
> The offset ignored in btf_encoder__encode_cu_variables() is a uint64_t,
> printed with %zu.  That matches on 64-bit, where size_t is also 64-bit,
> but on 32-bit x86 uint64_t is unsigned long long and gcc rejects it:
> 
>   btf_encoder.c:2893:88: error: format '%zu' expects argument of type
>   'size_t', but argument 4 has type 'uint64_t' [-Werror=format=]
> 
> which breaks a Debug (-Werror) build on i386 since that check was added.
> Use PRIu64, inttypes.h is already included.
> 
> Fixes: 5b5238c0aaff1dfd ("btf_encoder: Explicitly check addr/size for u32 overflow")
> Cc: Alan Maguire <alan.maguire@oracle.com>
> Cc: Stephen Brennan <stephen.s.brennan@oracle.com>
> Cc: Jiri Olsa <jolsa@kernel.org>
> Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>

There's some irony that this print happens in the 32-bit overflow case,
so I should have thought about what happens when size_t is 32-bit.
Thanks for fixing this.

Reviewed-by: Stephen Brennan <stephen.s.brennan@oracle.com>

> ---
>  btf_encoder.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/btf_encoder.c b/btf_encoder.c
> index 85376281da076cb2..ca102eb194b80f8d 100644
> --- a/btf_encoder.c
> +++ b/btf_encoder.c
> @@ -2890,7 +2890,7 @@ static int btf_encoder__encode_cu_variables(struct btf_encoder *encoder)
>  		}
>  		if (addr > UINT32_MAX) {
>  			if (encoder->verbose)
> -				fprintf(stderr, "Ignoring variable '%s' - its offset %zu doesn't fit in a u32\n",
> +				fprintf(stderr, "Ignoring variable '%s' - its offset %" PRIu64 " doesn't fit in a u32\n",
>  					name, addr);
>  			continue;
>  		}

