Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796063264;
	b=PqYqCCNDRrj3n501J/EbAR7Yz3NmuCwYI/+8B9VbLTbE2wCyPH+KoiAjgWbjF+k9iJyS
	 Y1Lov5gxwYwI1wFUPOdsNJ0tfT40cy6tWjx1UUl+vDbMNHmz6uNMKhNM4vedwoaMNQ3is
	 /Zk5Q1YFUMv8dI1MAB7GlgIOzbfcU5vJGnCTvIYrZkdFnpeJEyInZ6iZvDrOQjiRO+B1+
	 4bLfh2x4PUoOPMnOuLRV06uRMjjbJl8mjEppq8dakC4+BfGeFCvn6+epkEp6zObWGanIm
	 OfbNIL9tlB4bVNjLFBdQm6Ay6FNOa2vtLXjhEMoortRAIKR08U/PP2QqeUrBnsVBVmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063264;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:Content-Type:X-ClientProxiedBy:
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
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc;
	bh=LnWnYhAQXDowlAG4QgD8pWLI3Ah1ikCXKPQRMtD41L4=;
	b=kqQz+TUiQzGi/Y5s1JF//jNHzg65cocl1jIY8CYNqJyzKiE3PCJP2ndUOCHMD9cirmyn
	 H1tHrIp/Nst3d2fhCaVyaB1QE7iBnxwQINrBSJFyckbHWLmUI4EzPpNHQWK1sI7tYHwnm
	 wsrXV49BYmareUSjHGLpFlYwLkNJjuWtoVWLuuJgYXCotcDhMOdIxpysr++6gAvMjH78w
	 kkEoeHVEUViXGG0PaNEeBHC5kvQmwcK322Tc0cOX9Md+685m67gR7vWttaevw9+6orlRG
	 0B/zDy0O23yLS+RV6lNeP+WFk7Az9f/vyj06yxpkCHzDOND4Fig76NFWuw+uhXb6Gag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=BDsf9xQw;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=DOKV7G9I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B74606A31C;
	Mon, 30 Nov 2026 18:27:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75B74606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=BDsf9xQw;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=DOKV7G9I
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUBkaLa3182622;
	Mon, 30 Nov 2026 18:27:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=corp-2026-11-19; bh=LnWnYhAQXDowlAG4Qg
	D8pWLI3Ah1ikCXKPQRMtD41L4=; b=BDsf9xQw4IAxkeAXnAhRX8mDNGuDBX8jDI
	fxIOXarvxtOgQhw/mGsOUq+ncFzhBW2hKdCBj13tvQTH/rHq+higjD1d/p4SMHGb
	h5YrNW5EQz7dG7Tx2iz4cvldK3crhaInZJGncRdklrXj1KQu0dlrDtwU2upSSPkk
	AMJzbzl+Z6hniG8rpj0qyxV1ziyy8KzGXZwAjAR5uQ7016KTVTa/t2d6WP44iP/X
	NccHxfID7xRW4o4tNaXFYAhQHusofMqgCfNFd21E6660XI8SQmCsWjrE+kdQJZQ4
	NtFwnGAcUZ/IzZcIzyyomLTyX6ZdY9btANg4Xo0LuGxEF4vuTbaw==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4j7pu728cx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 18:27:25 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUHmpSN3721613;
	Mon, 30 Nov 2026 18:27:24 GMT
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013027.outbound.protection.outlook.com [40.93.201.27])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4j9crhvdhu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 18:27:24 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s+T/KN69ClAy0fPsi7OBPpz8fDw61zWmrOeZxWQQ+vuSnOx6B0XxjtVMjGXMWU2q6Wm6vJRNsDXtoIsX/51I/4Wb2Nd5i+uKXMV/k3ZgJUMt8tvppZJvLFT5Dj1F11WzE46ehjARF+i0r5L0RdJk9YENjlCYMR0o4GAOAWcZyJkszFatHEgWM6MJY0/56iztngFkDHl7UvB0qxKDszh92SXwq9tgaLjpd2flS25ZLFeSUCm64ETx6oGEqMiMquhSaS1c+fY3zXKcIFTSbag8Mf0ULjyjCGvALbJWGhdkBcTCwnDH6kixdE+hXXmMWTaSVupAawITg9GuGnMs1MFZ/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LnWnYhAQXDowlAG4QgD8pWLI3Ah1ikCXKPQRMtD41L4=;
 b=NbNLEtzDwLEU6VOwQ9nBLdfS0ORMzRGkyld1UMz1for/62bRg4RvHZqqdHZKjj4osubKAI6rXFTRNkqx+ORdu8yfMusjDXlyRzqqPCM/YmM3nrDpc2PLGLUrdHnTIHIXk++vAVaifrXVHRM99z5HxsmHHbQq4OR4ztDJxwnF6bVyV3dYT8BkNPINVQ6DevXsMw0/qrzJJiRWoKAVsN8Gf9rHlRLooYiXU2jGgkM9FptHuE4p3/C4l6jTZ3/ayHupJWhfulTDdZpFZ0bz5X0jSPsQ98VsDpW6ROMXO01ehwc0aJ9fI0LoMAST6nCXwBYxGL7pFMSm412OorU9kJm4+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LnWnYhAQXDowlAG4QgD8pWLI3Ah1ikCXKPQRMtD41L4=;
 b=DOKV7G9InIErijFeIvBYl65aBSVAp1R/xEY1vdpa1D7OgCo1QUboYWEdRg7/WKbes/LD0On+xig7/XCTi6xy2XvhE2WC0ZEbc8zoWZJ62YmtN/jIS0CFhNzYu9D+ve/LypQVbwANqq3m8hzBf5ZhXSmzqFWniROU+Rpfw7qecr4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by CY5PR10MB5961.namprd10.prod.outlook.com (2603:10b6:930:2e::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 18:27:19 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 18:27:18 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: Alan Maguire <almagui@kernel.org>,
        Arnaldo Carvalho de Melo
 <acme@kernel.org>
Cc: dwarves@vger.kernel.org, linux-debuggers@vger.kernel.org,
        Alan Maguire
 <alan.maguire@oracle.com>
Subject: Re: [PATCH dwarves 2/2] btf_encoder: fix DATASEC assignment for
 ET_REL files
In-Reply-To: <7b0e61e9-5b8f-49b8-afc0-a56be82ed0ee@kernel.org>
References: <20261119185236.4113166-1-stephen.s.brennan@oracle.com>
 <20261119185236.4113166-3-stephen.s.brennan@oracle.com>
 <7b0e61e9-5b8f-49b8-afc0-a56be82ed0ee@kernel.org>
Date: Mon, 30 Nov 2026 10:27:15 -0800
Message-ID: <87jylu2n0c.fsf@oracle.com>
Content-Type: text/plain
X-ClientProxiedBy: PH7P221CA0006.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:32a::19) To SN6PR10MB2557.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|CY5PR10MB5961:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b5004cb-1b33-4e31-4192-08df4f0f9071
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|4143699003|6133799003|261009223027099003|18002099003|22082099003|3023799007|10067099003|56012099006|261021121427099003|261102123227099003|261022105027099003|261022115727099003|261028144727099003|261026121527099003|261021123027099003|261026140227099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	MdeVBiVF281hYmu/XiRhRQ7UYwV5o8/MvUNBMN02Bp0MF7ISRPlQqwwRbKNEDRpbuRr+JEp/E9PJ0m/8YK2q6cx5Gf3/rEpLJn1BEwDk1GEvzJruPRDs2WsnrbndAyktOR12EYMMLLkg6x6AAvwpqKHnrxOY73JwBpYr+6zYZ2GSaUU39I6xc3Ns/k3OrLU1UKIhDM3qMTdKWyfYxi7Y8Ruhgu2oWQ6gIehJahjnRxcYoMK78Gd9iRaikm2rCZr0CvabyRSjMP+GDr6wgVCaXnJNjxaffhHigPZUcoE5l6h9jOleGE205nKD7qjpZyMBuAuZj2PI2f2Kkuqtn1aC6kPEPymVDJdPZjJwSZeVLstrJb1etM0MFBWwF1N7vsj3JGwA5oL7VAaSl8dUmJsggxKUCDdDswRHcFBGMzKJGcnlRMQ83oCy1oYEP0ogaa/2u7EsI6V6fHwCMf4kC7iCcE8th0o/an55cu2g/wy/A9rP9NUyh49Sk8sM8bBYNBDzPCU8qYJFRXJ+I0Upfl3SkZNbv9lazzjqw9o0X5Uq1HiFkxLlvVYg9/CALN5N36vwefVpBvNn9fFp08Y6q5Jf30EBfxffqy6BMlNN9W+FefrRx0+z/ULvIMdXfS9TiyTk
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261022105027099003)(261022115727099003)(261028144727099003)(261026121527099003)(261021123027099003)(261026140227099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?K2LXYlZaEtfDE4huTHjOaN4FwXIQRgO1hzkN0IKgRjJt0AKzgvenwjUPOPVn?=
 =?us-ascii?Q?N2s3QQ+ALcL6Uaa6o6MTR8e2GWc1Zx0KEwe9K0sLzg75B6Tn+dNrEU6E+mTW?=
 =?us-ascii?Q?UCNiI15z6p4vBIierWxJiHFjyIKiRwRgOe4Tmbkx4M52MedNd4ET17j/FDSI?=
 =?us-ascii?Q?32YTOO9jzR+aWK09zWwvn2hTm+HxOObL9W32xCeGbRkljoVFUv9v/fdw6WZm?=
 =?us-ascii?Q?SVuNKO7uwA5LQCCl1wdLQQNqqsHolUELWaxFmrAMbWMnO592+DNwnaSB5OGD?=
 =?us-ascii?Q?qOwBn9sUwSyrTA965MTMu+JsGCBxwcVzUM0di/gPBLYRyZB3BoQobWZXXSGV?=
 =?us-ascii?Q?aeBPsng4e/9+B4IW6Sht/cryHx4l82zUuZGyx7y55Dq+d4pkZ261BldS5S30?=
 =?us-ascii?Q?d423/EMhAgXDTDermp7X3y+KLZ4+eHeKLBTUnS+7IT6ukgGK7OKUlyUojfOf?=
 =?us-ascii?Q?tH5E0OkYeaULStCUL2iGZZ8oZtnJ//4dHPDXZBL1e5IR2PJ7qMQzXUu4syK6?=
 =?us-ascii?Q?JcEIkvzM0LjogPDMR/M4WmVBRopb/IQMiOeikSHgbLjmqLZQPazkgDRHJ9EU?=
 =?us-ascii?Q?pRrA5fjfha8rDZPiOhsgK6CykPyvh6uwqaBf6JrFE9WUpT3NcmJVDkMR7+IO?=
 =?us-ascii?Q?u0Sys3oBjf2OuKS5QqV6O0CeytbeJgd8MoHobqOlB0xt3N0D8q9NquuQG+yf?=
 =?us-ascii?Q?35r4kZS4YbRRqdsMUvo7xBesbjeh4by+M8W0juthh7B7NqxarFhQeaoop32Z?=
 =?us-ascii?Q?gy854CZzILN0ZXiQFtoz8paO4vBHeuzdYHO2tfttizSdo8rExi8vwPAzULfH?=
 =?us-ascii?Q?D7UcGcHQEJM9QYItFaAEQoN9aCIVXQaZ/HfbiZRkFDyzz41QGeyixmvlTc3P?=
 =?us-ascii?Q?zio0xZcoxmmY/Xcgmwsj3PPCvKOizFGPocYBitoPc+zjIrR5E7q1F9fnkfeM?=
 =?us-ascii?Q?C9mwsnEJqJQI3Bd3bj+04XuLJ22MEMQy+r6PIzAle01DCqffw1MGxgKq2PQK?=
 =?us-ascii?Q?DUoEP41qfWJUFhQUAmjkRqbvaHotIvJBM3YNmAQX7k9H7RVaN0po1DfmdIrg?=
 =?us-ascii?Q?8W8wgYFTb1itIlHu9imx9MlzI1AGzKk+Ztd1KW4Sxy6Ki5wMOCfcXJIlFHzA?=
 =?us-ascii?Q?l185L3FUEEJjliD+jcRbx/7AsceMwXOU00KXVklJSlOteTCiJ/eQdlZBirOO?=
 =?us-ascii?Q?7HXoHAaaACYRGs9uevezbMs44s5ZxdZ6lwgmx4EVD7BZ/+Btcjd899XHe9+9?=
 =?us-ascii?Q?/BcIwoHKAxTlRo82w6DkI/bXW7D1HZtxPGJ9d7FmuKYg4JxbjUf5lYQfSO/c?=
 =?us-ascii?Q?6TdIkF6iZAgsOwdKVw9SX8IY6+RnfH01VBlKKOw85NhnXpx334p6tQBqEZAe?=
 =?us-ascii?Q?V0UDbfkjgSBnP55nnjPE7Z98EUXLwWEK3s19BDhx2x67j9KK35xyKZKurhh9?=
 =?us-ascii?Q?MXju0TE/B+PQFx8v3w+p2fdbL5dRuPN5HltVnd991SRfkdTJ2ZF3wMkXy/ni?=
 =?us-ascii?Q?apXPXlvx6D4GQlm/aQK82qgoNlgctD8d3xkhtyg/9xtsTaVZV/DbpgR41oSF?=
 =?us-ascii?Q?v45G6XcY/5FLUQ7G2i8WtvcQuoeklekrkieWCNBPeTxX3x1vZtKPhAd/BeDY?=
 =?us-ascii?Q?hYzdsZpY6YRYLgaUTeroGq/efamaYELUAb4lKHg4Wwf7OQltN7QoMIV4hzeY?=
 =?us-ascii?Q?pX3Witm/cGxKClM6NXmKlBetS6pSXNVErPwGhfCJKJIvSnIRO+T4jMXCGhjb?=
 =?us-ascii?Q?MM3Fv6OG+xJ83JKemFKK39+vYz3gwjI=3D?=
X-Exchange-RoutingPolicyChecked:
	ehcrqWGPS4BBBOZVvN+TKW19UHLCM6dvTQZlGTSKGAYKplBVf/NRkygQcfzrF1yQab+Nw1kSX0cRpOYR1Zmg69knifNLkrDcDm3vAif9FpWiP56WHPHaiVVuv48LbsJNq0BUVVgxeett+3Zr9by5kIgkiq/TfiVhH3xBW8qEI67zSUF6dI0uSDNcnVxCgyaHoZdF5AJWRa6c95YMss2G/U7Mci31haZY9fcRjclr+XcQ2xWK/Ubatq6Aufw3xBDpOjYvZJfQyMrS7yNgJaGTRteyxvhi7cc+BP9kHHOR9BRgCiLaTWHGa80HbZIIhVeV6DdNfgnCT375jm8fkw2VqA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Bi1OtBSEvOJF1xiCZtcI794RizHVmFO1w5LhuEtQ2EEf/QG6WmQNbSXRySWvhe3UvuJECIdY7HBTCPdKG6wi2HqUt9bZEsM4vcGlmpqq95JQWK0VtoqdaYCw1rLSvSKWEYoVczABR+ATP8cujSJms8HpeYwZt/D5aMpg6PAJSDFNRXdHLgpKMJU2h1zS0kJXivDvZhJr7ndUk5eUv9DYLeC8p881i/1U4J/BvFR01bUqxEw07kAvVqA25PvnPpypb3iAeGdTTaVZ8KB2ASxKHtgPmew6Wr/Z8oCPcToMRo/q9uFpROTWm6dJS4ue9bcIRbruXVqYrGfspUjmDQyExwxg06pwzNGlMc6iK2v7VKADiqqbd0B8z5suohrfTTAe2AmYRriyqTW96/rvQkXBYgfyrTwEfVBT4iBfQdh3b0/ph9+eDy7mpINTQWtM+iRxrdpPnJEnBhED/7gW8DdEFfCtSXVCteh7mUZ7l2EOb4uFSnscuSMOrGktzB1FICxGr/cSm4zPswQNQYBOo9eOb3sbPwhs5hWbQPlkzoHCwCAlwkPUfeaC236eePEKnovtvwWEFh8YllBDm7LoUxrLzBYa6LGn4mEj/5Uce26yg4k=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b5004cb-1b33-4e31-4192-08df4f0f9071
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 18:27:18.8685
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kSzUlkJYaPZiUWi+viqsG+Wzq/051Cj5dsR83qrCCCtHjY/N5bY6/n/wBa3Fb8YFHb8WElcxfI18JAfbuj6rQ0163YbR8jZk0puCjBHamAA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB5961
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 suspectscore=0 mlxlogscore=999 lowpriorityscore=0 malwarescore=0 spamscore=0
 mlxscore=0 bulkscore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2611040001 definitions=main-2611300073
X-Proofpoint-GUID: 37bbNNrgq9sR7F0voQh49OS5dURbp2ZJ
X-Proofpoint-ORIG-GUID: 37bbNNrgq9sR7F0voQh49OS5dURbp2ZJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MyBTYWx0ZWRfX4hDIcZOFnvNo
 P4UgU4NZkdV1K82jpireQfx2i2gGPk9rZiYrpXFH9dLh8AnG1/Dgoy34OR6S8we/qH2sVODFxot
 DrhWsoSEUkfYM9rbPtkO9Ncq+7rWA3Dd5aXq1RQN/1bpXn6UfbJ+
X-Authority-Analysis: v=2.4 cv=QpDLTlyd c=1 sm=1 tr=0 ts=6b0dc00d cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=zJRp6_cAMcgA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=EIcjfB9IiI4px24ztqRk:22 a=VwQbUJbxAAAA:8 a=yPCof4ZbAAAA:8 a=NEAV23lmAAAA:8
 a=CrHOxqJPm2N0fwo03DgA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MyBTYWx0ZWRfX0vrSR8P1So2N
 Azy3deZX+i6YeJajOo18yoZ5/w3Bvva/buMlma1p34pMBI6RKPmkv3wv1heVE13G1aQZR8KwHRb
 7qw56tUmr9oOFV+PT7vmCtEjmE/rcGWVxCObxfGyxkeL5xWdmCLf/yrLTDqP4z3ggzO8HGsHtmI
 k5NGGtvm8FZtUwMbLAirwR4F52h7yVXi8rDZ58+4MrS6nds6QwgzCG7U3Zs3fwMDoDOZDmyYwqI
 Cgm5pDAX+DbZTREwL2jojFIvRL/vk6Lyx68afEIERK8Utw09yT6A+oFXDQpg/QtS/8DoFgaxOSU
 Tl+a73JyJKOuxK208hlfaxOKRIsMb2k0lBull4JLpcfA1LdXQm1P2sPCjydvMPEhWj+kiIUHJBn
 CzFIxXn1UO0Gp4rEdWUVzF/6d9fqUEOC91dqaPJuSKfuoFx6jWuauV9C7IDl3rLFqJ85XLrbv6B
 DVkyEyOVPbnJDSOjOwg==

Alan Maguire <almagui@kernel.org> writes:
> On 11/19/26 6:52 PM, Stephen Brennan wrote:
>> When building a kernel with the global_var feature, I encountered some
>> kernel modules whose BTF encoded a DATASEC named ".debug_info" and
>> assigned some variables, such as "__this_module" to this section.
>> 
>> For ET_REL files, libdwfl assigns a synthetic address to allocated
>> sections, starting at around 0x10000. Non-allocated sections, like
>> .debug_info, start at address 0. If large enough, a non-allocated
>> section's address range can extend past 0x10000, into the synthetic
>> address range of an allocated section. This can happen with Linux kernel
>> modules, resulting in the above behavior.
>> 
>> Pahole iterates the sections in order, so if a variable's address falls
>> into the overlapping range, and the non-allocated section appears first,
>> pahole assigns it to the non-allocated section.
>> 
>> Currently, get_elf_section() has logic to filter which sections are
>> actually considered for variables. It uses a cached value of sh_type,
>> but we have no cached sh_flags. Rather than cache more data, we can just
>> filter out ineligible sections when we initialize the secinfo array,
>> allowing us to remove cached sh_type altogether. This keeps the
>> eligibility logic in one place, and removes the need to cache a field.
>> 
>> Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
>
> hi Stephen, this one needs a respin I think as the context in
> btf_encoder.c has changed; did you build on top of github.com/acmel/dwarves
> perhaps? Latest is always at https://git.kernel.org/pub/scm/devel/pahole/pahole.git/

Hi Alan,

Yep, I built on acmel/dwarves. Looks like substantial changes, including
a newly cached "sh_flags" as mentioned in my commit message. So I'll
just use that for a simpler fix. Also I've set "upstream" in my local
checkout to point to the proper location, hopefully to avoid this in the
future :D

Thanks,
Stephen

> Arnaldo, would you mind syncing next, master with pahole.git? Thanks!
>
> Alan
>
>> ---
>>  btf_encoder.c        | 13 +++++-----
>>  tests/btf_datasec.sh | 56 +++++++++++++++++++++++++++++++++++++++++++-
>>  2 files changed, 61 insertions(+), 8 deletions(-)
>> 
>> diff --git a/btf_encoder.c b/btf_encoder.c
>> index d6b9be6..8907b25 100644
>> --- a/btf_encoder.c
>> +++ b/btf_encoder.c
>> @@ -116,7 +116,6 @@ struct elf_secinfo {
>>  	uint64_t    addr;
>>  	const char *name;
>>  	uint64_t    sz;
>> -	uint32_t    type;
>>  	bool        include;
>>  	struct gobuffer secinfo;
>>  };
>> @@ -2658,11 +2657,6 @@ static size_t get_elf_section(struct btf_encoder *encoder, uint64_t addr)
>>  {
>>  	/* Start at index 1 to ignore initial SHT_NULL section */
>>  	for (size_t i = 1; i < encoder->seccnt; i++) {
>> -		/* Variables are only present in PROGBITS or NOBITS (.bss) */
>> -		if (!(encoder->secinfo[i].type == SHT_PROGBITS ||
>> -		     encoder->secinfo[i].type == SHT_NOBITS))
>> -			continue;
>> -
>>  		if (encoder->secinfo[i].addr <= addr &&
>>  		    (addr - encoder->secinfo[i].addr) < encoder->secinfo[i].sz)
>>  			return i;
>> @@ -2977,10 +2971,15 @@ struct btf_encoder *btf_encoder__new(struct cu *cu, const char *detached_filenam
>>  			Elf_Scn *sec = elf_section_by_idx(cu->elf, &shdr, shndx, &secname);
>>  			if (!sec)
>>  				goto out_delete;
>> +			/* Variables are only present in PROGBITS or NOBITS (.bss) */
>> +			if (!(shdr.sh_type == SHT_PROGBITS || shdr.sh_type == SHT_NOBITS))
>> +				continue;
>> +			/* Variables are only present in runtime allocated sections. */
>> +			if (!(shdr.sh_flags & SHF_ALLOC))
>> +				continue;
>>  			encoder->secinfo[shndx].addr = shdr.sh_addr;
>>  			encoder->secinfo[shndx].sz = shdr.sh_size;
>>  			encoder->secinfo[shndx].name = secname;
>> -			encoder->secinfo[shndx].type = shdr.sh_type;
>>  
>>  			if (encoder->encode_vars & BTF_VAR_GLOBAL)
>>  				encoder->secinfo[shndx].include = true;
>> diff --git a/tests/btf_datasec.sh b/tests/btf_datasec.sh
>> index 470c7f2..31d590f 100755
>> --- a/tests/btf_datasec.sh
>> +++ b/tests/btf_datasec.sh
>> @@ -4,7 +4,8 @@
>>  #
>>  # Test BTF VAR and DATASEC encoding for global variables via
>>  # btf_encoder__add_var() and btf_encoder__add_datasec() in btf_encoder.c,
>> -# exercised through --btf_features=global_var on a small linked binary.
>> +# exercised through --btf_features=global_var on a small linked binary
>> +# and a relocatable object with overlapping non-allocated sections.
>>  #
>>  # External globals and statics must each produce a BTF_KIND_VAR entry with
>>  # the correct linkage, and their ELF section must appear as a
>> @@ -119,4 +120,57 @@ else
>>  	info_log "DATASEC VAR references: skipped (old bpftool format)"
>>  fi
>>  
>> +# For ET_REL files, libdwfl assigns synthetic addresses starting at 0x10000
>> +# to allocated sections. Non-allocated sections retain address zero, so a
>> +# sufficiently large one appears to overlap the variables' addresses.
>> +# Put one before .late_data to catch lookups that ignore SHF_ALLOC.
>> +cat > "$src" << 'EOF'
>> +asm(".pushsection .debug_padding, \"\"\n"
>> +    ".zero 0x20000\n"
>> +    ".popsection\n");
>> +int late_first __attribute__((section(".late_data"))) = 1;
>> +int late_second __attribute__((section(".late_data"))) = 2;
>> +EOF
>> +
>> +obj="$outdir/btf_datasec.o"
>> +btf="$outdir/btf_datasec_rel.btf"
>> +if ! $CC -g -O0 -c -o "$obj" "$src" 2>/dev/null; then
>> +	error_log "FAIL: relocatable object compilation failed"
>> +	test_fail
>> +fi
>> +
>> +if ! pahole --btf_features=global_var --btf_encode_detached="$btf" "$obj" 2>/dev/null; then
>> +	error_log "FAIL: relocatable object BTF encoding failed"
>> +	test_fail
>> +fi
>> +
>> +dump=$(bpftool btf dump file "$btf" 2>/dev/null)
>> +if ! echo "$dump" | grep -q "DATASEC '\.late_data' size=8 vlen=2"; then
>> +	error_log "FAIL: expected two variables in .late_data DATASEC"
>> +	test_fail
>> +fi
>> +if echo "$dump" | grep -q "DATASEC '\.debug_padding'"; then
>> +	error_log "FAIL: non-allocated .debug_padding encoded as a DATASEC"
>> +	test_fail
>> +fi
>> +
>> +for var in late_first late_second; do
>> +	if ! echo "$dump" | grep -q "VAR '$var'"; then
>> +		error_log "FAIL: BTF_KIND_VAR '$var' not found"
>> +		test_fail
>> +	fi
>> +done
>> +
>> +if echo "$dump" | grep -q "(VAR '"; then
>> +	for var in late_first late_second; do
>> +		if ! echo "$dump" | grep -q "(VAR '$var')"; then
>> +			error_log "FAIL: no DATASEC references VAR '$var'"
>> +			test_fail
>> +		fi
>> +	done
>> +else
>> +	info_log "DATASEC VAR references: skipped (old bpftool format)"
>> +fi
>> +info_log "Relocatable object ignores non-allocated sections: ok"
>> +
>>  test_pass
