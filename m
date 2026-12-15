Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA2F606A31D
	for <linux-nvme@archiver.kernel.org>; Tue, 15 Dec 2026 04:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LFDdrkKu;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=MUoZ90Uw;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=IIkR96U6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8nvixSM8xQ09Rn10jUmhunDPhP5bFbxB0GhkkDQH+zo=; b=LFDdrkKu9NZl6IDMwVzFaBD0jb
	6yUs7TaxmiHLDK+g03F7AP6DuuCJIkQZvnxRNMBMYRXHW4UsKvs+v44V2O/hD6xr8UBxqM4o+xDUC
	rlmI3LhMOKS2VGdq+wDq/FmcQFxC3YYecOnky/peKZBOdnYLFaIw9L8S33SD6TVX9cck8/2Dv1zu/
	xSh2sAqEOuC4fPus4NpHvzISJNRFs90YG0DbbUS+6zKXu6iCitdAObn4b3EGUeUkXL0sKsz+0gY5o
	aKCscisWZYsG2ujybUwUYaL2DzFeW+IUlYQIZ0Ao3ZkrWLzon2iQ/pzHWopsoRrIjALNb0ebfH1MO
	fgR42ObA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKIF-00000009bcf-2Pqr;
	Tue, 15 Dec 2026 04:37:39 +0000
Received: from esa3.hgst.iphmx.com ([216.71.153.141])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKID-00000009bcK-0kZ7
	for linux-nvme@lists.infradead.org;
	Tue, 15 Dec 2026 04:37:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797309457; x=1828845457;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=JQnCxna3svjkj+rDIDxBalbqoGry1ilaMK4itOp/EhU=;
  b=MUoZ90UwghIcXcRgFUpR3Rt9rC8gLFhvquSZL4MaGLgYhglqXtiuODZN
   TCV0dVvl5HuatJrLQ++nS26JOA7TKLq2NT5DWGeit6ZiJHw49kCe8YCMl
   UWtYgQS3Q2Y0z6u1W3wEzhDrhS5t+i5uYvphXlG92cL58wwFPyef8myno
   Myt1U+Eb7yJXOq4sWYST2HqZdAPvBnGlzFo3OhHtUJsB+Jfc4AyUdfrl6
   2bUK2d6G2n184pkeAWJcso40QZ19x7sD8TE11Cc/bBx5jW1YzW0Kqesga
   Y4gq4WzIX+MlcUHGJ8OR1Xwix+oDkLFjjbm+QX3U2+MXzJazeqSy16ARu
   g==;
X-CSE-ConnectionGUID: 653M68ugRiy+jBkce0JSPA==
X-CSE-MsgGUID: orYAZntmTUaHJ829fFvf6g==
X-IronPort-AV: E=Sophos;i="6.29,102,1794844800"; 
   d="scan'208";a="163341442"
Received: from mail-eastus2azon11010010.outbound.protection.outlook.com (HELO BN1PR04CU002.outbound.protection.outlook.com) ([52.101.56.10])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 12:37:36 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VAdD8Vm2QFLVyNdmEz0yDE2h2YJFgshQdVDKfo82QOkAL0L+f26t6iBKm+lJFu2IuMTaKOJ7HOV2P2a4+/2cfg7/ySZ6k3hSXjGwE742gT6C3tGk7n73qrojghDaRJoh9xtk7UAXDA3xIzog2bfFVDHflp19f7bDQ/vB9u3YgjJb2/kA1Zd2bnCeVd46330GxifYySMg1qqvMIFg+C3Veuhd8IEBovqIZ5bTjOFL+1WVo5+hh8Ym0w35M29Uqp0lUw6mFSAVMtzwISXfzagixFLi3RNguwU/avlzS2bDJHlipfp5FhfL/hu+SUYaNHmICKWqGVDZ6vYG8Db4nAocJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8nvixSM8xQ09Rn10jUmhunDPhP5bFbxB0GhkkDQH+zo=;
 b=ivIOSdbmC2ZXVfnjWMnuKsp5+4fM2PGYSVs+u3geAaDQla+YyrSQjjFi9eZAhGtJgg+FAlfCqgd+jZY6TDLTUvdLLgS/FVwSY94d4KISPXp3oI9a6J6HB4T2BPavpekVdF/K1DUuuxpf+QtgFcqYGfmmIz55s4vqdH4diuG8KCufaqHU7EISnvFX606xGGYcbAD4Q7zWo6rxmg64yai/nHwIqAtnurYzgJdpRrR1F08Ty6FB8uT2M9S2GLEf1lZ17IadQr11F9nd3I3puTx3QNOLW2WJRp7EAEkZy8y2/WR0ixFwETG+qSnzqThQGAZfJhLuSvNt00GLb5x/pEcajA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8nvixSM8xQ09Rn10jUmhunDPhP5bFbxB0GhkkDQH+zo=;
 b=IIkR96U6Ej4cgwLZacZouS5PXiyAMqF3VqWYivbY1qO9bSXW3EwdXdMnG7GeJGFkRFtJ23C8m6Fez4Gm7857TWoDMWSpxsgPTy1agcQAop+hhu0I7yArBB8WR6ROpewT9PFTto8C1RaUo1wTvngF36++iuc8d6RT0DdDxPtn3NA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by PH8PR04MB993658.namprd04.prod.outlook.com
 (2603:10b6:510:425::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 04:37:32 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 04:37:32 +0000
Date: Tue, 15 Dec 2026 13:37:25 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: Christoph Hellwig <hch@infradead.org>
Cc: linux-nvme@lists.infradead.org, Keith Busch <kbusch@kernel.org>, 
	Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>, 
	Surabhi Gogte <sgogte@purestorage.com>
Subject: Re: [PATCH v3 3/4] nvmet-rdma: track the ESTABLISHED event with a
 separate flag
Message-ID: <ayDCpn1fce0SrvIi@shinmob>
References: <20261213105846.1389508-1-shinichiro.kawasaki@wdc.com>
 <20261213105846.1389508-4-shinichiro.kawasaki@wdc.com>
 <ax-cAx7lLAK88B-I@infradead.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ax-cAx7lLAK88B-I@infradead.org>
X-ClientProxiedBy: TY0PR03CA0004.apcprd03.prod.outlook.com
 (2603:1096:400:97::19) To SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|PH8PR04MB993658:EE_
X-MS-Office365-Filtering-Correlation-Id: e6bc86d5-90a8-4980-cbd6-08df5a652246
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|376014|1800799024|366016|23010399003|11063799006|56012099006|4143699003|261009223027099003|22082099003|18002099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: IzsYFkcMRHGCoiMy4kh2gX24uA5ASdCV7sNzMFfYAC+ux9U8NXNfKn4qlUxAxm759Z1ttQfWG+X33AuNWRfS76a4ynt8HwjYudB2GW79JYkDhzssQLfLdxpJQunsGNuWCY3r0w/X2p+QX3eoaYO1/eeFVLor4mTV0IicQ51HVHchpTMD6YqQ2wyjukMC/BhjBY5g9W1VRb+4DBiej83GYIRJs7e8ZwDIQVpxrCjo1KSl6jab7fudVaRApMOs7zQkvl20ZbZ8qoAzFvv9ne0sD6qm8Zd5zyfCGHvp6onp4Yp61ykLVGcQzfrc47cq7uu/u9eruCaeyO5K2a+kaIgCLsFned43qRLX4cbfFXCt1I4bP/F1Nn8TJWAJFqVGCtqQw4crmlDY4NWv96qDqZYILO/hzjRAFrSIIL5+xKB1RWkImjTEX516NoIbaC75Mlc+xtW5MNAZCxhWVGPhgcOWS8c92Vx4Xrx59qn4ubLsb/j3N2GNKRDk6HSk+ID0RUulzQ/irOkiD673G96ycpPkxuWqIA7ijgO76SE6+TRI9MjpcgiClMEPldtiNdmujAM5kQBqCaNr7RpXYmKCyzZO4oKiVhoKQaMOgJNVTKo7QjO1T5uQZK0kJZJu3T5e+WfPp06PHYMojb/L/UiXk+xxJIRu+G2cicSjaMdPY/zkn1k=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(366016)(23010399003)(11063799006)(56012099006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ri/v7ZhBkt7wj5IitZB8blF1sZsNiLus5+szCut4hE7k4539GXRbsUm5rXww?=
 =?us-ascii?Q?7YbAJMIZePqFZpviNIRK8uJx3g/2Y0p5TNHnc5H2gY1qUYDQSEUXQR3Et4zr?=
 =?us-ascii?Q?8C6gi1RlZqmm0ge8wTYAj42X5kuon7jniGQpjKWcsQZZXrcCHMq42d4NPyeq?=
 =?us-ascii?Q?kCBXicIHRuGmFj6LXoNTwYG32eyPTKQPoDlHcHYofRd+8SoRS9XqvsSdx7n9?=
 =?us-ascii?Q?ehsbwMU+CEP826SZwC4qYPWZrIlvINzJ88pix7jNMKtVBoeV8VzierHLoduc?=
 =?us-ascii?Q?RzzRp+XqKOW4Y0IO4ml5EKZ/EC3027HoduyB6kP+5WwayKXg0pgmUMtFIQvL?=
 =?us-ascii?Q?yRrCTaWS/EgYUlIOVsukUTHLIOiOIMuHjTXD1BL7ri3HnKhp7Ef1wgPfYdKk?=
 =?us-ascii?Q?VzU0dmE2D9qW7zp42nQ2b9pHh86jZF7FoFwLBeFJjiIIr2H+044BdC8G5qrT?=
 =?us-ascii?Q?NYcbsFZt5MVjXD2QQ/rOWGh8U8L+7MueH8j44/fVMUZGVeDQg1y8sa2cj6up?=
 =?us-ascii?Q?GTwxdGwhMHtYxr9S/ENh14bTFeDLZzA0pJovp0N/j3pKSLrdPAFQmvwLqlIr?=
 =?us-ascii?Q?GISW3Iy3PdPBjPnygmLxBBLo1nzYHDnJ3tKeYgLb9tQ2zx7f2eRS/S7L4+Ai?=
 =?us-ascii?Q?nhM7//hG3Nivo9ybV8kk+IOL2P2dx5fsDG/LRvYtEWhkwondhivGJS4hVO9+?=
 =?us-ascii?Q?oTsVxTPn/YUEUPqesLnl4au0l2/Us4QKpw6o0GAZjCW6uDQL/5IH+tSkj3Vj?=
 =?us-ascii?Q?JTiTgBYYY93ecTFJe8Kbd47n7U+p7gLihgpqadaXmaSA7i43+lcLpNLVXOLU?=
 =?us-ascii?Q?k/sH3iTztbr6URTrA34itpBykry1rZQkS4BhwrAYNE9wkCdInX2KQsgDGr9F?=
 =?us-ascii?Q?rqSmwX7m5EyUGWtIgIQQZ/bydpVvG107WFkjZb8qqyGbxRlv8cc/6DHBn2uJ?=
 =?us-ascii?Q?+kHcRNHOo2CNYUqw/ueAxCRZZn3wuqNDKdWIP2Q2932WxInAGQI0W8W9tivO?=
 =?us-ascii?Q?fJ074nfKJPWaaUoFjY3h11G3N9xWZ5nCp0oUe4/HCIIcqa4r01YpyPH+H7S7?=
 =?us-ascii?Q?xnBpMBTbh/X3bs6GatxELdO8ZfktHLKt+qNxoi5iqDeG24bjeC1IsIF2N1VM?=
 =?us-ascii?Q?ORJZBQymDgP7z1ZtNieAwvjbyK9NNto4QfNd9RlyPM4K+cCdLsZ98p5mrNp0?=
 =?us-ascii?Q?V/6mndxdMUkNkGFca4vncQvJYCoLTdHysu8T+0A5N/0iI5trUchRdpU9T2xG?=
 =?us-ascii?Q?VPLnIVduJSknOpjnpkcMl9iV2gryzQ8vnjkf9jOPHUokh8qEJSlVpeZV4IA2?=
 =?us-ascii?Q?t1dhItjtBXD6CbYH1yjoUOTVs6N+HbC22/8EnNTzPzEKLpqPfklzhhluktpu?=
 =?us-ascii?Q?Hd1cnUognfHm24oYg7mkGsYjmISePY75VzfmukqA0dDreXSlo2uhGELfrtQc?=
 =?us-ascii?Q?bMlI6WeeT3BmJQsBaMJffgZOBZ7+au9SSUHhnNAEMqkzgssRUV1yXZbSuQqZ?=
 =?us-ascii?Q?F5XYS2ahsDTyaabqLyL4qi/n4tJwIucTD6xwreUoOVx/5Fsg9h6t36GmcXQu?=
 =?us-ascii?Q?oURfY7i5COq82vyy+QUqa71JC8wOVzM8hYxWxiXaYSJkBFaWMsixdUN5wRGk?=
 =?us-ascii?Q?zPI+cCQc+YTLTsgQGY6iI2iNuTGhlGZmbshx55fAwS1o29dIJq0eDkEF4Y9Q?=
 =?us-ascii?Q?g1GA/BKvWvUrF1B9mVil1ZB5R2gWdR7XBG6zU3fyKFgBhFHUKtqQz+8WPH9T?=
 =?us-ascii?Q?OmervDweEFZwKmkfubBzwYYTCiGkh+o=3D?=
X-Exchange-RoutingPolicyChecked: IofFhl3a90b8fLsWdD5S7RoxigzIC8l+Wgdrp8+UZuwDuPhr5JoTcWvsb8y1W0nSVpMSe5RKLvsywgMxYKpE7ldLmnyYeQkmfMurvdkRwxBYzkks+vuJpsHx/NKtVwSzbKXx7YJ/HQrGbwV9iQv1O7KzpJxp/KKp7FJBy1Um/Gedeg0yFHMUYsx2JbFF6/8ZY7B4ZzIa84vmh+u6gsMOS/PORUc0yBvD/0ZodSSf4Bt3wXm8HmV3MTOkTxY5pP66Xj++l0AZQxp+p+1vjD8Dkc7bWWdz71QOiEEk21EAfl0bH9g/12SU+CJy/iIsLZE7jB8K4sGRBvM++4P7R2CgKw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: LvVLpzHRIo3JWVGPDb0/MbFyu3BzYEV/DgitAiwLYaedV1hGPPKitRU/xLGpdnzLJqRuBtNZuxBzIIHxSjM7oetSNNDNNbj5kvr14zhp3RpamHnqYyLEP7HGj0kQyZ2dLaR8auYnhqbX9o2sYlg6eQnNE/zCttTfLH1VMr1Tx6eEt8qhWfKH+FUHeaYcAH6pI1KxfrPAW/+HeXZaPbMdTpQYNcERHKesMXszcO/Qr/Iz4il4Gr5py89/eo64j+eB4C3Z1RiGrcB1dFKTFI3+yqQ0KsnLS5X3ES+rSXuUCAHs+ydP8xFTvdvRkEOHaQUdmRhcbfCOY8dTMcCXfyDEv2giqkcXCBgP6i3QZLgumX0JzqNEYG1Jt7ZOl6x0yETbAjnl52E1sw0GQAfWmYodnsTZUrdjaDopdvU2die8g87dEcw2Y+aYr7x4XyVJGUFR6gX7dmV39pDspLAHlN1i4/TCxYZTEn2mqouRdmoPc/ucEj0qeicWbCY3LpFOOCO9nxxz7ZRkQzZzcSnwyLFJ59sfWDydZovzG8RTz2dlTy5pu3xY9/UDE9KeEbP+t52vaYO7yPd2esaxpi0ILC/VxVHKdFuItryDQ3OENai2NWt19qHcvm/xoAkDg/jZOBSa
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e6bc86d5-90a8-4980-cbd6-08df5a652246
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 04:37:32.4206
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: s8zOhtb8zyM/Zl0P5Dpqm+NQAYtmdRVYeMVoRLXILXf7fiWB8H7ZwEszT49rqdKE26s304To1ABhrQY4kQZv+8/GVXfsMlzQ09C0YljzfR8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR04MB993658
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_203737_247497_F2AF6F5E 
X-CRM114-Status: GOOD (  24.61  )
X-Spam-Score: -4.4 (----)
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

On Dec 13, 2026 / 23:34, Christoph Hellwig wrote:
> On Sun, Dec 13, 2026 at 07:58:45PM +0900, Shin'ichiro Kawasaki wrote:
> > Since the commit 000a9f4492ab ("nvmet-rdma: disconnect only established
> > queues"), __nvmet_rdma_queue_disconnect() calls rdma_disconnect() only
> > for a queue in the LIVE state. The LIVE state tells that the rdma_cm
> > ESTABLISHED event was handled, because nvmet_rdma_queue_established()
> > moves the queue to LIVE.
> > 
> > However, the following patch is going to defer the transition to the
> > LIVE state to a work item. So the LIVE state will no longer tell whether
> > the event was handled. If the queue is disconnected after the
> > ESTABLISHED event but before the work moves it to LIVE,
> > rdma_disconnect() would be skipped, and the established connection would
> > be torn down without being disconnected.
> > 
> > To prepare for deferring the transition to the LIVE state, add the flag
> > 'established'. Set the flag in nvmet_rdma_queue_established(), and check
> > it instead of the LIVE state. No functional change yet.
> 
> Can we fit this into the state machine using another state instead of
> a separate flag, or am I missing something that would make this
> hard/impossible?

Thanks for pointing it out. As you say, the separated flag should be replaced
with another state, like NVMET_RDMA_Q_ESTABLISHED. I will do so in the next
version. When I worked on v2, I thought that the separated flag was reasonable,
but that reasoning is no longer valid for this v3 series.

