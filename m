Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6FEA606A329
	for <linux-nvme@archiver.kernel.org>; Sun, 13 Dec 2026 08:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y+GQ+n39;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=AH3YAs9x;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=o1gNnEKo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YVqQnNnETAlQ7UTt5pfKEduGzEodZYe1f9JjxLiOKCI=; b=y+GQ+n39kcAMCkrrIUoZNaZFoJ
	JwQ1EdfpDd5q8sfckhKcm8rPBPX9EQqNVdr/H00B9ZLdyenTWWp5fe4eLNEBV0/3I6FTJokt/3khm
	xUH+mjP7sCZlnRJRX3gqTo4h/9HOwryQrc6Ioq28EuwuCRf7ExmUR3MoZOsig74v+u38DpLyPbnD8
	yeUJpjki9Sf52C9H6JOnr1RcmGNbYClB94BF/1zQm3NuJk3tUR88dTQXKqkuDkV420UJxzWvWvfyR
	nYnYmfh5Kc6px1GgwH6Gzg2S/aiJpbX7U0adrx7jiZ+GnQX32iNR8kqxlUosdzZT6kvMNMQZkTIfd
	08Y1jlVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xceVG-000000046cu-29LA;
	Sun, 13 Dec 2026 08:00:18 +0000
Received: from esa1.hgst.iphmx.com ([68.232.141.245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xceVD-000000046bM-07uE
	for linux-nvme@lists.infradead.org;
	Sun, 13 Dec 2026 08:00:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797148814; x=1828684814;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=4T2hH8KNJRZycMVYcjiboirP1qmOqqaV668B0WRbCeU=;
  b=AH3YAs9xITcX2KF4bPzcO6UCmPfYslZQA4wk9ADCwSjl2i1tJ+oyRZPa
   6JwfDxiLCbByH2ENsXrSA95Vj9AXLBjbcaxsqxGk4A4+YcuOr7KkULgyC
   u2hTZnJ+3T6vAT0EAZ8SLkDlC2l+FEBocsRrOlzysGgbYATHR16IyAnTT
   PnmpY4uW9O4DKytiGfDD08qnapbSv8xr81z1rjCRGSTmBiAU9B2neWzu2
   LHLMoisGarDV3ghGx38yugXVlRvloQeEqQnONqMzjZntBJrdBFMsVi19z
   Zw5zh2gB0e/rT0NO0t57UXTJgLgjZypyCQUc8ZER0iZB6RMwqZbhgUuCH
   Q==;
X-CSE-ConnectionGUID: vh9QaPJwT9euktU1TvH74A==
X-CSE-MsgGUID: mqgN4fX3SMqqb4Ud4lUvtw==
X-IronPort-AV: E=Sophos;i="6.29,97,1794844800"; 
   d="scan'208";a="163173400"
Received: from mail-centralusazon11010055.outbound.protection.outlook.com (HELO DM1PR04CU001.outbound.protection.outlook.com) ([52.101.61.55])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 13 Dec 2026 16:00:13 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DMVCZ8p45bOqT4nODrXyyKQI1DZw5iCgf0C/3U/zkPGTWSULxRyJoCc3sfa6wpqgPchgQFAllwjvcSb7z/P9TfiRLJbYVbGZI0jIhzSngyc+BXOhMwLzK3awbZTXbuFgTIzFkQ7fiU+ufMBtJIT4akTKW5UR+rdngB4hdj//in+dr8ZLpFJ3qrqu+JDiCNMvpqfItGFfbZMPE2RCDrFKubY39JO+HwwAQo5OFcaHM0xBTGbXD1wSbt2rRZU6xQDsDz1Sc45d128Ed1Zmew9agHDotIgts7gQogqa8+RW9a2a5Wwui1YgEqV3Dx4fUht/tJwRvRJqZTMfocaFyL8TPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YVqQnNnETAlQ7UTt5pfKEduGzEodZYe1f9JjxLiOKCI=;
 b=jPJXYaVHkj9NljNjRUdUhbUy1c6GjFzPe8KJ2anoYHsvQfR70VAZk7k/k9SuILRCiMsHaZ0kJz6/FifkIcRtSzuY8ZUjRQnBvng1pc/7szTPH4WSK4oozedXsaKYB3fpRVagYfwcTwZTmwv90zN5h8lGiC21qVPjxmWpmgBRqgYZ4w+xVCicpc3Si3bZeTjhQcRQ8ESX+rqbev0XMEgi6+eS+Zu9c5PQbtKccBirj3U3KqN3PPGNDzE5Uv5/HTVPA+hQbfMjrVM93xSMoIFSHxchIQ0EncqL2jgSkD9SxdPzIhBmzIOUhBYZ/2J2ZiAemEg/apEpd26UNPaKGT7Fpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YVqQnNnETAlQ7UTt5pfKEduGzEodZYe1f9JjxLiOKCI=;
 b=o1gNnEKobEIOm1Rq0HK2KCzyOOGnH1bMxQtHoK+6xDDBQztRvffzZ0Jz9U5bVXJ61b4S6gvPV2U2Fkm7jRdMA91e9JJu8b0rYkHA6VVtR68eIEpUj//9PCexA2OZfuuKg5BISmYep0BLAx1XjEccO+j1lferZlWVU7pN4PQKtxI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by IA5PR04MB993663.namprd04.prod.outlook.com
 (2603:10b6:208:608::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 08:00:11 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0709.009; Sun, 13 Dec 2026
 08:00:11 +0000
Date: Sun, 13 Dec 2026 17:00:05 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v2 3/5] nvmet-rdma: drop waiting commands on connect
 failure
Message-ID: <ax5QBGRgf9mrmTXs@shinmob>
References: <20261212121201.1189846-1-shinichiro.kawasaki@wdc.com>
 <20261212121201.1189846-4-shinichiro.kawasaki@wdc.com>
 <sashiko-outbox-265529@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-265529@kernel.org>
X-ClientProxiedBy: TYCP286CA0244.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:456::19) To SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|IA5PR04MB993663:EE_
X-MS-Office365-Filtering-Correlation-Id: a0943893-77ed-479c-c178-08df58ef1c82
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|19092799006|366016|23010399003|18002099003|11062099010|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261021135927099003|261021121427099003|261022105027099003|261021123027099003|261026121527099003|261026140227099003|7136999003|6133799003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: G67XQlJlwQIcCaCXTqYNLdobyu4ImdWWvYsWbQNTEEIP0BlZAlVvPSt/iMo5pPIIF/DKVNZS+ru0KFQyNtjeXg3PO5vFosUFfNVhj3D+t1TvOPwAs76QgooOcxCTHQwOHZm3E2ARZSFaKdtswRs8OkPCE2D8u0Xw4oWWlaaqvjRq6InLzNby4mnqDi67tnVaFTEwLbpm0UH0ghgZa2cIG44EEXb9tEIRXiAq/iSX80HiKynOAbVszyoSsP9DRx61vxUCi3p0ppNzH5Brvjq/6FbCmCZdoXRX5QA5itduMVSN9idOLHO9uLU2eWffP6n3fIJGh93pCwnvpafHWO6MlICZgzcygb1lNv6L098PZ8j3Ju0rJA7FNiFmc/G1romlNOZXXRGjDzv/HB7h6B4qFmjZ4BjujV+lHo7+KVJawY86roctOsbcS6HGGBOaa6JowiZ1/TDGzKbYQkcNS1v2w0vhcDhIBJ1eJ8aQMf93XdK0AsVOh798wuSV4IE/a+55u1nYGi8c6cNFlnFgik0e4C6V/HTrLtkZ3IFnaZkAY716uiWrPEbhpKNKGS7+c+uuTssQ6oJEEghthgXQucpCL54ayMJTRJ7JMS/nyxhoHUeadpjjRtl+/PqeXfazwCAy0YJuGEsvZ/NYOQoKrCQlYWkOCtYONVTKdahmK6/qc0c=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(19092799006)(366016)(23010399003)(18002099003)(11062099010)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261021135927099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026121527099003)(261026140227099003)(7136999003)(6133799003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Vuv674lPnTDMrRB31TEX6/BtzDJSd1DayG4xauB6mBSX1uDdq20iRmKjKOGR?=
 =?us-ascii?Q?J5AgvYWr6+3lYoVSec56xER8ojwNjn/pPQvMbwFPLLfq/lJfiCVtm3fxHGAU?=
 =?us-ascii?Q?hTl13mZhRMFgfujygVWK0np/0fOmI3zzczg1qN0NZqnyE+O+zp+LsPAOG6d8?=
 =?us-ascii?Q?i1ndoVFM7ByzMCy4A3cCo0xLhKrCoZbOQVS6+2/V4Rz1zGqZpu+tKgzMcFIG?=
 =?us-ascii?Q?vV5jrV27KWsBYLcmn2R4E3Ja/RnMQTOVrWgXFj2NaQTJ9NZms4a9vZuvi3ZF?=
 =?us-ascii?Q?3pbiadY+G/bY6B4GfaMrMT735zoCoKHCNJM0HhyXFHFfh9d21WZIFAPeC7C/?=
 =?us-ascii?Q?evLvQ9Tqd32sGvRA5Ovn+17pgO1bEZtK2cqqK1+FyF3ZTRLqdBcpI4zOWw5O?=
 =?us-ascii?Q?D3Fs51Yen6dPhj04IazPIK52rR6ZyiagTHIjOXONycQ8zsr4CS47j5JgBLhm?=
 =?us-ascii?Q?ycVE88CszMt+pYPg9AGlm1y5VRnFtyPmlIXRDf+CTF6YRj79ALu8HSErvLF2?=
 =?us-ascii?Q?2/+vfWeChslyvZZgQZPr61SWEn46xEPbpGkdsG46WhSvyURUVeotrR+3KqDd?=
 =?us-ascii?Q?A9ZCMcR4aR5h1Fug9ANU4vlJbyV6xw8EuQVxu46wv+RowiN2WjxeAJ3QPAo7?=
 =?us-ascii?Q?KcbTNNQRs0BZyAcZLAtAc2utM4TIqpuFi8ZzEyrqThIw5O3atISkcRBBSOB3?=
 =?us-ascii?Q?Mpx0Drz6ue56NGL//rAnkCQPScFuQpAQDs9Y3vo7HNwq+kV0OFhtSTLsY02v?=
 =?us-ascii?Q?TyY4A8mezjPhxJzRQCmj+YC4WYaPj1ozOh5lFiqKSfOZ94yH3sSIPbz7kwqS?=
 =?us-ascii?Q?K61nh64h7OLPNUnz0uqNPF71Hrn6krh0M5mV2/2so/cour4l3JiHvzVozNyK?=
 =?us-ascii?Q?+cf6LLdNAJe0nhvY/HqEzIKyZhfzIDYlbL5da+rkYZTNl2FJXshEWFhk6xqW?=
 =?us-ascii?Q?WXIylRTxcDw0+CBM3+Ve98RKqkWIzanVH/lj15fICJtx3b7dtDxIMLnnz5rM?=
 =?us-ascii?Q?CowmdYoDDQQSW4xwNR3mfrXjkkBNap4IhXY68G2HPKZcFpILXN2UIz8uhql0?=
 =?us-ascii?Q?YT1k5V0gq9QlMvngWgz1byKGpNc2TDmj/PZnrxb657AlB/j9Tk/XxTpZgsDS?=
 =?us-ascii?Q?rW5CTTZySlO9Z8ALPTIqhhrIkb9TIVgv2Cg9tm0acDdq4kvOENGwLPkRMCZw?=
 =?us-ascii?Q?assXOSLLbLhzhS3BzrhMIS3/7kQkQQF7uixLJIPi0aFNAvLTGpB/PZymnt7Y?=
 =?us-ascii?Q?TOucdqY+exl3cCwJUYMmDNBLBDfVT1dh7WTWdcQTZI5aAjxDox9uFdME/7Ea?=
 =?us-ascii?Q?v5mWMzidK1T9TQEdUuaq4Mjzzjx1vGHrk1uDVknrNj+oMz7K+kV29A6iyECF?=
 =?us-ascii?Q?bYGA2ijhH+DOa+QK7Xx2y34ZYREMwBaPP4ekQFC5pJztshbLMQT1vEC0BC/V?=
 =?us-ascii?Q?mPTzsHDiunCnmowz6euJgx3e93tu0LzZnKht7aOWHChywCWHvF47ETRGzAeH?=
 =?us-ascii?Q?eEI6Ramnosh9i19foGCYk0RKAz0FUznuRrmqLlHVS42B7zmTIoMrVHj0Mzfb?=
 =?us-ascii?Q?iehOixk21gKNEOHDuLUXmogR1I0CIJBp2Zgt3zJF1AGJY7Y0iGoR3h2XHp0Q?=
 =?us-ascii?Q?x8o7WYMnevOpoY+9LtlvbnupT0tKDML0EydXGRFJLjfpebSNzNe+/JILqUXU?=
 =?us-ascii?Q?lRYZzy2xTHi0a59BMEMIXsXe4LDm+R2MZOZF8iMTZ6E6RB1jLF/QQhFNXQkN?=
 =?us-ascii?Q?6ZaJoyplBliuiHD14My1Aw32b9H0V68=3D?=
X-Exchange-RoutingPolicyChecked: pP940nxFwSttdb3J99750nrImC4I1rpsWZDQNq9FI32SpAMpjCK6VvGfmSjr8MD9EkGJ5AvNtegyO68+HGejIPZJ1OfrzYg6Aft4yQLDcgxO3luiZ3S7tKbrkUv/TT6DdrbHc1k8anBD8PSrzIwQ6Kc7cKqRt5P5mZEUOJ4a4wWhSlHfBi6AgkyvzAvGYMHM1HkmRdFqS45MNPvphE98zGvFMGw+2hC8N2YpBk5b6eVsYb0pgyOBKGuj8LZJozueqTXbsnX0W40m4XkIc5g4V1A3K0Zg9foEMumdSVdyJhuAUUo+eFTTs4pyM1LBM2Q4Nfk5PL7O2NzUN5FV5QC9Sw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: n7/BWUOwRMIUAJtJmJUGZvQ/37ZuTZEmEI2eBgX0lDB28+jr+wL61FhzMI66j6I/Wv4DCx+NUc6Po/i/wUg7XlxrAFeHpbf1patAm9jtvG2668d5KnIkwa2WhPx7SueRYBeWLEsPAaZmxbZ456UZvOkWEGeSoKe5Ik1+DCGNPEU5KlL09VQpqw0RBi29NAKsYG+lfjNDgAIzAMF/S3lQ0W2O0RPi8hUAA2PrLboQjC8FPiORZqr+ErMh7C46hVX3KLZL4pNOWWqrdUlzuPbPJBqJSi3qclifRw8dFlJlW1Dn1Ftarj1qCzESB5Jog6UAHtSQ1V4/qPpUXS+BdK5NMdJT0gJuXtUIbPYOAoyBEPSmPiEWVHLXvGm+NLLROZrs/b2/fQuqTSvsK5sT3qcGVdnAwdaGsRiEIL76q79Totnb5Aw2lDkUbawdQRvptUuF192k+Jd4uL2qNNZAO1SfLR3AhvmJudZS4II1c13kGeconSdQzHp+TK9naaEc7QZBNoMrKGYN+h36+JZ7yQCb2K4JKxH+GHTO5WP3qLcMlEyIIYqEVOYbvsndBQ9XDgmF8y4zeksMVLy/bgHWAU+TzFMCgy1zRTboptYCMOLSw7VXD1FMASZai7Ht6+P7VoEI
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a0943893-77ed-479c-c178-08df58ef1c82
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 08:00:11.1193
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PcA5c+tp3Ap4lMYEHymp7uoEQ8he2b0ySzheN9eGKiPUR+d6l1uRMKCcx36W/YekFn0mVVGhvEoIoW7Xm2N7nMIC/0OjSYW5prJcVagXH7I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA5PR04MB993663
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_000015_116690_481CE956 
X-CRM114-Status: GOOD (  25.24  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Dec 12, 2026 / 12:25, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] nvmet-rdma: premature DISCONNECTING state in
>   nvmet_rdma_queue_connect_fail()
> --
> 
> commit d1be445a1a7c53b184984422e43e21061a4c7b87
> Author: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
> 
> nvmet-rdma: drop waiting commands on connect failure
> 
> This commit factors out dropping waiting commands from
> __nvmet_rdma_queue_disconnect() into nvmet_rdma_drop_wait_cmds(), and
> updates nvmet_rdma_queue_connect_fail() to drop those commands and move
> the queue to NVMET_RDMA_Q_DISCONNECTING.
> 
> > diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
> > index 9fd0ed43fc01e..b8a1c70edb28d 100644
> > --- a/drivers/nvme/target/rdma.c
> > +++ b/drivers/nvme/target/rdma.c
> 
> [ ... ]
> 
> > @@ -1774,8 +1783,20 @@ static void nvmet_rdma_queue_disconnect(struct nvmet_rdma_queue *queue)
> >  static void nvmet_rdma_queue_connect_fail(struct rdma_cm_id *cm_id,
> >  		struct nvmet_rdma_queue *queue)
> >  {
> > +	unsigned long flags;
> > +
> >  	WARN_ON_ONCE(queue->state != NVMET_RDMA_Q_CONNECTING);
> >  
> > +	/*
> > +	 * Drop the commands kept on rsp_wait_list, and move the queue to
> > +	 * DISCONNECTING so that no command of the failed connection is
> > +	 * executed.
> > +	 */
> > +	spin_lock_irqsave(&queue->state_lock, flags);
> > +	nvmet_rdma_drop_wait_cmds(queue);
> > +	queue->state = NVMET_RDMA_Q_DISCONNECTING;
> > +	spin_unlock_irqrestore(&queue->state_lock, flags);
> > +
> >  	mutex_lock(&nvmet_rdma_queue_mutex);
> >  	if (!list_empty(&queue->queue_list))
> >  		list_del_init(&queue->queue_list);
> 
> [Severity: High]
> Can setting queue->state to NVMET_RDMA_Q_DISCONNECTING before taking
> nvmet_rdma_queue_mutex race with nvmet_rdma_remove_one() and cause a
> use-after-free of ib_device resources?
> 
> Commit 80095787f776 ("nvmet-rdma: queue the release work under the mutex")
> relies on every queue that still holds device resources either being on
> nvmet_rdma_queue_list in a non-disconnecting state or already having
> release_work queued before nvmet_rdma_queue_mutex is dropped:
> 
> CPU0                                  CPU1
> nvmet_rdma_queue_connect_fail()       nvmet_rdma_remove_one()
>   queue->state =
>     NVMET_RDMA_Q_DISCONNECTING
>                                         mutex_lock(&nvmet_rdma_queue_mutex)
>                                         list_del_init(&queue->queue_list)
>                                         __nvmet_rdma_queue_disconnect(queue)
>                                           /* skips queue_work() */
>                                         mutex_unlock(&nvmet_rdma_queue_mutex)
>                                         flush_workqueue(nvmet_wq)
>                                         /* returns before queue teardown */
>   mutex_lock(&nvmet_rdma_queue_mutex)
>   mutex_unlock(&nvmet_rdma_queue_mutex)
>   queue_work(nvmet_wq,
>              &queue->release_work)    <-- use-after-free on ib_device

I walked through the code and agree that this scenario can happen.

> 
> Because queue->state is already NVMET_RDMA_Q_DISCONNECTING when
> nvmet_rdma_remove_one() calls __nvmet_rdma_queue_disconnect(), it skips
> queuing release_work and flush_workqueue(nvmet_wq) returns early.
> 
> When release_work later runs, nvmet_rdma_destroy_queue_ib() calls
> rdma_destroy_id() before freeing the QP, CQ pool entry, DMA mappings, and
> dev->ref, so cma_remove_one() unblocks and IB core teardown can race with
> the remaining cleanup.
> 
> Calling nvmet_rdma_queue_disconnect(queue) instead would unlink the queue,
> drop rsp_wait_list, update queue->state, and queue release_work together
> under nvmet_rdma_queue_mutex, closing both this regression and the existing
> window after mutex_unlock().

This sounds the better solution. I will drop this patch, and will add another
patch to the next version based on the idea above.

