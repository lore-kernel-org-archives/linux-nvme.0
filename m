Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7820C606A322
	for <linux-nvme@archiver.kernel.org>; Fri, 25 Dec 2026 11:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=awfkPiCA;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=VglOnuEn;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=JDb47Kcq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FGHWeUukdAvg1rXlci7TMQjsvUblsRz24kN/n8dBs2A=; b=awfkPiCA8AjyBoTfyTNj+JSNdi
	/2MhTgKieZaBWnE2c7FAwbYC06Bp1/CARahgYO0iaPdCC8a04SzMY59f8Tieyuit89PvSZV9Vrng4
	73i8eO4VzHVk7jLgVtYhdlzHVSWOnk3KFeHHhC2CIYY5dZBHa7PFi5BKJH5eanXrOUw4BzkMqpoQi
	e6JSV0n0lXPHaFajVqoebsNZwPSZwg5+R9YME9yTPlA7pmqy1kcPxr+tnSzOob1oNuDbgqyzxNWZX
	T8ediqoiG8oUTfNtYhVUi+NgdHSfvYJh2Pij6b0mQMPV7+vHfnH6Z8Nsq84YO+VSBrezTrh0guCZC
	H1iotxTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3KZ-0000000GHuz-1Vdv;
	Fri, 25 Dec 2026 11:19:27 +0000
Received: from esa1.hgst.iphmx.com ([68.232.141.245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3KW-0000000GHuW-39l2
	for linux-nvme@lists.infradead.org;
	Fri, 25 Dec 2026 11:19:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1798197564; x=1829733564;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=asZnyjbfHnUBzLjf27Q1MvHKgZ3Vuj/c7zYgZYkh++g=;
  b=VglOnuEnbFyo7vxc23j00akku9i2oJiwPCZpir+ipAgaEvhCcCmCJUnD
   FjLk7qKDgAiCsuj2TzlfVFmYRqSjOPMmW561Saig0Q/e/aXIVetrlmX1S
   A338h3Um4LG7APQus2XA5o+IUJN96IYExXhqHQLFUSNXMWZzg1b6DK5fb
   ien/0Xd3AANETT9vfE5kebRgtXQ2IlPiXGD2FxOlZYvL4DSuZVNPw7rBd
   /dtg4rB+o8cqOV6v5LJWwPxovRl/h7ybL0qnGElE7Aa0i7O0HC1Op3YEa
   7lz+BIuFsPGpuTg1PVqeROmUpeho9Aknu+6B/JxcpTmvNEzyAHd+naGtF
   w==;
X-CSE-ConnectionGUID: +/49dtIuSxqH5Dph2cQEIw==
X-CSE-MsgGUID: 6MyP6BpKQuyLIQuWH16SbA==
X-IronPort-AV: E=Sophos;i="6.29,126,1794844800"; 
   d="scan'208";a="164244859"
Received: from mail-westus3azon11010049.outbound.protection.outlook.com (HELO PH7PR06CU001.outbound.protection.outlook.com) ([52.101.201.49])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 25 Dec 2026 19:19:23 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ODpqyZl3V30HX+k4tcYouNjKno+ZoEeBQ6J2zdJXsRcKlZONnawjHsoxWCAKdO02Dm2R4IA3G28yGdAkcdPCEHn3RGYngXxmhShJDgDdKEwXy2pQpNxCp8G2OsWsYZP1/w2L7zvdeArtxC/fTBRKCY+xg7junbIYDtlnwinERm66GtLl1dzf9YfU+bnLiF6kuw4s5g6puC8DlPWgT8M26iF/ZAGp0dO1PH6vnB0LcpLClAMdPqCXzcS5bq/8LIj76RK3aiQ0aYXsU2BzDvcSghUkTNT6od5pLrTWdHDtJrwQplFGBHRo0PyqCe/SnWXRc6X84PbLMhzkuuQUE9FtIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FGHWeUukdAvg1rXlci7TMQjsvUblsRz24kN/n8dBs2A=;
 b=jMTLoGA/sktjkh9xuDb9SL6qIUrNHuqIq8GyQ79UR6GN1IdS/bsDXixQSZhC288CmpxWtUa/q/12kbbVMC1L75ApxtSEz4d6DPnRH+0rZG3RFvS84sqdq19N5akgkq8F2+yG3DvpDFdI35yoWIrt7j6BnY98qq3zjaYFSWlR4GUiKE5Big+O+FCY5DAqMm/JTKU6qZvwf2BXp0I38azDK7PskFiDOMeGxTfi+i1xMIvG4bqPnPwtLAjp+AeHTZwZERB5efF1Qn1B1xvqOW6Hr6yrX1QLNFNdEIalNtt7lC31MlpI03IzgFoe8h7+km62/T1qAEaie8kW+zPuoXXwlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FGHWeUukdAvg1rXlci7TMQjsvUblsRz24kN/n8dBs2A=;
 b=JDb47KcqtkufBNIZsZkqjFgmlo5QA1M7M6fCxRgoCUG0x4TCZkty952Zesa8NxXJesnyi5DgBmMe6RAaa8SguoGnOSQK6sUjFlpwgLQIIADrjbQCuszQeBfLyrGQKZxV4rXRsDakGP71qPZ0i9P1/1pmwtwvqi9THT2ZNkzjTMg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by SA1PR04MB9802.namprd04.prod.outlook.com
 (2603:10b6:806:4a7::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Fri, 25 Dec
 2026 11:19:21 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0731.011; Fri, 25 Dec 2026
 11:19:21 +0000
Date: Fri, 25 Dec 2026 20:19:13 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: "Surabhi Gogte (she/her)" <sgogte@purestorage.com>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, linux-nvme@lists.infradead.org, 
	linux-kernel@vger.kernel.org, mkhalfella@purestorage.com, randyj@purestorage.com, 
	adailey@purestorage.com, Hannes Reinecke <hare@kernel.org>, dwagner@suse.de
Subject: Re: [PATCH v4 3/3] nvme-tcp: parallelize I/O queue allocation and
 startup
Message-ID: <ay5PrYQXN95qTVIA@shinmob>
References: <20260922200718.3941465-1-sgogte@purestorage.com>
 <20260922200718.3941465-4-sgogte@purestorage.com>
 <atSzF3URmcpP2_i2@shinmob>
 <CAMof9cVxoNxM70uJa=N+a88YBMmh+EKfXrrckXz=N45U0EKQcg@mail.gmail.com>
 <avmUgnb87CHqIDOL@shinmob>
 <CAMof9cX9TNaXdL1ugdnCwxVG1Us8V-=c=Uk+YVKsMwFEYR7Vvg@mail.gmail.com>
 <avwxyzFIASk10lMI@shinmob>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <avwxyzFIASk10lMI@shinmob>
X-ClientProxiedBy: TY6PR01CA0016.jpnprd01.prod.outlook.com
 (2603:1096:405:3bb::7) To SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|SA1PR04MB9802:EE_
X-MS-Office365-Filtering-Correlation-Id: f346c47b-08f4-4067-8ab8-08df6278ec5d
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|261223233116899003|376014|366016|1800799024|7416014|19092799006|11063799006|4143699003|56012099006|18002099003|22082099003|10067099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261009223027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: 02BC2n4WyXt3fw6CZH91w5/sV5hSUVGHvoGwIPRFFC3JTXSOyrc9iICZqFnJBhycj0bIUC/3UKqT+f+j5mnij6PwUrLhWldCpAFiK/hJ+y0i2gSU+mrR7Gm/UScLWd3PY+V2WQMG5Dkuz5+YXuIlKPc5GhfrfAoYfLkJZh9IdZIw3/z9V0H6yxWJIuAX2u+ZSzKEu3S6FQ/0co2sP3yW1sCHX45qnvEhCqGCO7XERZd56nEcy5HO2eriD/utaZPoIkblGfCCvPHF5XW4aGZTv3NhOSYKfcs3JNLLIDNAeGUrpFBO0uxY0jQkRvsb4opydgc36vZuoXRWruP1vcaKZHtUC/R5OuxLuJaOJ30Rv0vaZZCtNcHNyjkqpwGWpCcJSze3OQQt71qgsvtvrZ8MblyPV75mRtd2L+zRsdF5HHvZxDJpVTBi4QpTs0DEK8BDhG0KU/MLnim/mHGmQKd13eEJZMKxJiMZdTRagayDTVuItnU4fzsaiSlAho32soKP3QB8avlG92cOjpX0WAyzagq5tXOIaCK7BpaJ7b9e6D9na4HMbR0g7njWPXveFHjnX9IBKjlZjJ8KdQrSLoBs8Ol4W15UQliLK/uzOnJmiSK5rj3w4LVrykDglhM+1hUN
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(261223233116899003)(376014)(366016)(1800799024)(7416014)(19092799006)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003)(10067099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261009223027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4Mh8+Rl0BKShc1tFacGyQwh7vlHEj5si44cSn0d/s08ISxK5+xR3WrpxX/7l?=
 =?us-ascii?Q?XopyQdw+S8oR+yw6zEpDnLIeg/dwb4bdDdNoUitinINT8lPhCNtoIFAgFVJt?=
 =?us-ascii?Q?f0M0rap0Zr5wIu+dk5e3dgY1xGgOiEDryYAhAE6EZPjRjXBs5IaVMA5qWlaI?=
 =?us-ascii?Q?yuBgUnfxon1jVYYm097r8J4zbret0to/AkYI55VYJ01KosXL8MS4hS7OwzSb?=
 =?us-ascii?Q?6th5YXz3n+mVD66pEtccXj9BctkWeUT8K+iDin3ZQxhIuDGEd0Z/Vkw4Ggkt?=
 =?us-ascii?Q?k1LyhTkk+WH7+PXzmrUEVUkgmA+iOHsx+KgIF7fExAhSmfCUh5mpnv2NyD7J?=
 =?us-ascii?Q?cXFvSSQsmNAja83GIjla7pLrLJbWT5NKAmTUdqpC4yQA5n5j1WGrZUS1DrNt?=
 =?us-ascii?Q?9nji4iuNrIOVHvOm3iGVfBmfBLBN9lmljm62eLy/l7OTFKYcZQ67qnhjJA7y?=
 =?us-ascii?Q?/6g1mgsJoOwYTtA8SEF29mxx+BOsujhaMphqqjPKakjSFdTu7OJ9HvArUv2W?=
 =?us-ascii?Q?hLafptU42A5yJmJFzRIRenTicQ8RK/73t4RqHovh2lovsHv1uoXvUGs7j7S7?=
 =?us-ascii?Q?H7ReuqH8yUgUsSbOfbx0vwfTm08R0Ig3+A3BMnDI9+E0OJ49J2Nmq92idZee?=
 =?us-ascii?Q?6EAvq9zniyc2lXu4HZOG1DERjxwh4r0cu7byX2V2Psf9hy+q0LU+EuBVQJSs?=
 =?us-ascii?Q?Vdla0KifevK8Zbwh2vQ+2uTSsWJauhhg7Vkv9e8WAkgOeIgGzaEiVxYXSnG1?=
 =?us-ascii?Q?c/VrY3VkwbNBC1TfK7vrO0tbDwGs9AqmJvFT6fMQsCz3kgvrpXg1mgc83TNT?=
 =?us-ascii?Q?ZH45aJqr42HSlns1GEJp82NCZ1EFFoCwUwiw9uqezklp3xjqItYwqV2ZOWzV?=
 =?us-ascii?Q?fosEf6uYRquDu/66NaQQkfucTwfaFCMxHQlk2EEQB+Kl7MdUwdN/cjxZCG73?=
 =?us-ascii?Q?QhxKWY3tzuCthnagT7/jcjQo9I8lO2uYLbP7vp9Rb0pjld2pd116H6DBilGt?=
 =?us-ascii?Q?hcbD0aQDaLDIu+SLNxhn+/pUjL5CqFt7FgeDIMqWgQGaVoyRxsy6DHm/R1el?=
 =?us-ascii?Q?9isqM8BW2sweBQBruGBwOIEXbF2uaoO2ucNXyTxp/wr+n9YGPeDxH+tg8Yia?=
 =?us-ascii?Q?G2eKl98HGFxbaMtTmjHa1/o2vahTSzl2foPNo1mLRgHexb+pujpbUtSGcgqR?=
 =?us-ascii?Q?xe4urLjlWwIJczEFBKvOMbSYVAcyOLpru3+1czHeEYBw8BVVIP66RSwH1lgI?=
 =?us-ascii?Q?PKh44++/A/x//QF35HaRZUdtDgw/u6SVCGgd5BS7nvRkd73Y0CciDe4wrVZu?=
 =?us-ascii?Q?7WPyv7QIdigIfmW1GhP/BqhtIvZpyZ6WzWw5m0Us3/HVF+1hj6awztp5sdC7?=
 =?us-ascii?Q?QdImU9BGAwU2taxi4W90IkHxqNyFffbMTtA677MtIk5sY/oVjw6HLmt42b+z?=
 =?us-ascii?Q?sNnEuVU7MC/HQR2GfsnkKfZW4fQ/XcGSVt9F0fTyuovm88Wk7hk3XAODdk43?=
 =?us-ascii?Q?4lDsR7A+PPwdIYgasF0MPH049lsyH3s34wlnJRXV2zEzvgPvp/WgCMVosrSa?=
 =?us-ascii?Q?bxNB/mwig9DH5DQzNlJpcKZE4TBCkFeYiuXqOyKY+PccqsEgg2MQAoVCVR9g?=
 =?us-ascii?Q?CKN61Eco2gn/+cg1emeHaz4ojK5pJznqLho5FhPuTvz1fqaIf9grB0Fb63+K?=
 =?us-ascii?Q?KZkerJNAxbLIiNqfvQ+mMfr7fuzGSwgbE1FPAxSGvIwwAaaPBmqMsizn48qu?=
 =?us-ascii?Q?Lg9FVdKORB6E8husRr3LeG9+QtBWOUU=3D?=
X-Exchange-RoutingPolicyChecked: jqlSyI93rui9ZnsdnngG4y1nqmi3aW0cKhkICilRwq9as2OwcWXs5Lgu27KDB7H5xQvJtSGF9mVTZweSQyUCZ3RkTwVYbyQ5jXvJwJaLsp8h6zPXv96ou0vpFJUMN/JqBguKRduHRrX62KR9DsrnSWo66wX3fXKXiqhgOxFcvIdIS1Snb2ubENpRV6H2fqGZqyzNy+OfggqXy4p2QKzn/tsS5dAnPQ0VelqqAtP5eqWD3Tb5/B6b6YmIE7eTVjuBqlG0WO/Dr0P79TxQE0JCgfpnd0iltIotSL63rlUzSoZsCHy+2ZV4967UH2IuMUlkdSA39e98eS5GT81eWQ+mLQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 2XponzB9dGdQH2HdyA1FGxHfmSTxvsCohbIYM1EvxG6fJOcUYvqIU/wqZTq+8qvfmmyQSVIvSt0nY+oCCBM8fWUd+MrzKXxARD+odbvWDiL1svDg/rUNNlm0mYGNVSyN4xTzVUT9r+jlXfZOER2Xwv2wviIS7Ek51Nc0eCzRk3eQgTXkmIHtXUHCpSC0EJ3LHslwZQ/EX2IvFxFKKMbaLr22kXUJs26WIKl1biU48YsrIVyGRTmWg6XVVIvTrg0+hBGm06/OICa8SwdCt7RJXmtUhQsPHX2OTkeX0NMPNJwFLuRqGkirLJa5I52mE4yw/o4C5n5PB6ZErI1sAPZD5CXbw3frtChoo5A0OBho2Yu5jqZKn4+pquCUbsbG2GBDcvT28r83Bdlo8ketCHwYcfk9Mx8AGsYbBAtElOUUKlfsFbt43RvaTNfa98u5gNWkqkkqDJJXhs7rBES7EPwd88c3w1u9Mxs4q4RAoxLu5rSHeIDncBijQbjyElqUH+KCWtzQ7Pqz7RUlB2fhmp5HBAv05J0tScDsRdBX5NMK7SIc6cVH+RIJZPSJCE0MMBVzeOFOCjMoaoWDT0oZP6A8puq+RtBFmaOUIbakoE/h5D549LyXqcz+jhFFhNbi4IaW
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f346c47b-08f4-4067-8ab8-08df6278ec5d
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 11:19:21.2001
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mavaUkYEq2TkMb3K8sPT7wjZ3Uz9gcgycEwgqyBoN6TpSFpaoW/zBkgEf2TiQlfv7lfFyAwre9A+aVoq/YWGUW6Cd0O9Cig9349/hT138ac=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR04MB9802
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_031924_844790_5FC33FCE 
X-CRM114-Status: GOOD (  19.70  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Nov 17, 2026 / 20:11, Shin'ichiro Kawasaki wrote:
> On Nov 16, 2026 / 08:59, Surabhi Gogte (she/her) wrote:
> [...]
> > Hi Shin'ichiro, I ran bltkests with ktls 1.5.0. It contains the tlshd
> > commit 3a6658e
> > ("tlshd: Link the NFS keyrings per handshake instead of at startup")
> > which fixes the keyring race during the handshake. Both tests 62 and
> > 63 pass with it.
> > Can you retest with that version to see if the issue persists? Can you
> > also share the kernel logs of the failure.
> > 
> > Ref: https://lore.kernel.org/linux-nvme/CAMof9cU5s0ck20fcSAYSvK-xpcP5_Hv2BmN20Bh3btpLum7THg@mail.gmail.com/
> 
> Hi Surabhi, thanks for the response. Ah, the nvme/062 and 063 failures were
> already reported, so I should have tried ktls-utils 1.5.0.
> 
> I uninstalled the Fedora ktls-utils package 1.4.0, and compiled ktls-utils 1.5.0
> from source code [a]. With this, I tsill observe the failures [b]. I also share
> dmesg for your reference [c].

Surabhi, please ignore my report above. I once reported that the test case
nvme/062 and 063 failed for tcp transport even with ktls-utils v1.5.0, but it
was a false-alert. Today, I tried to recreate the failure and rebuilt ktls-
utils v1.5.0, And observed the test cases pass. Sorry for the noise.

  When I observed the failures, I specified the configure option
  "--prefix=/usr/local" for ktls-utils build. Today, I did not specify the
  option. I'm guessing it might caused tlshd service trouble.

