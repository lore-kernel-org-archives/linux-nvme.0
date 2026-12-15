Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B99A606A31F
	for <linux-nvme@archiver.kernel.org>; Tue, 15 Dec 2026 04:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cwT8Dr+b;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=RY5ixiP5;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=suVUAVDE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xppUYp79di0aXusaxMVc3gL9YzuyKSEb8OxJ0SyQN/A=; b=cwT8Dr+b2X2WqGVfEhUVBcB1Tv
	tJ2Ihh1U7r6L+ExBrNJmffgUXARAVkgUUFzGgGhwmr6J4GJY0E6/NXj3B+xH2DHVOQkvelLF2lTDt
	hDWL80okkSc9Ef2a1ufIkR39n3hXA2M+ZrYPcc6OSnJ3egFUcXpOTNiPjSSqpXb+vLyYUyajiMcCA
	qEXuPV8oLlnV1iDIlNMeWUA8FZPj31c7mEG2q9v9Ac3uQ5Q8+7ZOyK+EIXr8e5mz1sTXROwDPoHL+
	2NsUx6gU310MgzDaTJw86zNLLNBbWygQqlwyqmKld0xvMng7JuIC0jGxd1gAto5HJbF2q/so1tjxY
	ZxvSOeVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdK2X-00000009aW3-1f2D;
	Tue, 15 Dec 2026 04:21:25 +0000
Received: from esa5.hgst.iphmx.com ([216.71.153.144])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdK2U-00000009aVh-2wwh
	for linux-nvme@lists.infradead.org;
	Tue, 15 Dec 2026 04:21:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797308482; x=1828844482;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=xppUYp79di0aXusaxMVc3gL9YzuyKSEb8OxJ0SyQN/A=;
  b=RY5ixiP5kv2wpikdxTbdLZ5fK9Giz4gFfbDcbx6wTQZ5JoVf71tHPtFk
   ki9wzcYHDdZ2mXTni+tGvhL1ZbONyx3ryeSMZUsQxKxN+5Uq6veahAu48
   +AIFA2fQlWH9x7xB3nqgEU/q/glaVdqDzWD1b0n4HG7T7O29DKfjo5/iV
   6nTrn9QUTeWBBXbk6n4In5tPj/5wpz4m3tdIifFp/KmJHefFGK+wCcg4P
   X+RI8gQW+UKHKOIO6uK4ZSLd47KY6HGHNat8HIVivW3rCZMvDlTN7bYww
   AYow9DPlZ3Yynu1+FdVVOeARZd0xqWT7tEusBpSP0fj5YGuyPckJOCBjy
   A==;
X-CSE-ConnectionGUID: DJxsebTcQWeB0T39K5jJkQ==
X-CSE-MsgGUID: Vxyu9QaYTOyaLDZc8ln2Bw==
X-IronPort-AV: E=Sophos;i="6.29,102,1794844800"; 
   d="scan'208";a="162359704"
Received: from mail-westus3azon11012029.outbound.protection.outlook.com (HELO PH8PR06CU001.outbound.protection.outlook.com) ([40.107.209.29])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 12:21:21 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SEFLLUFT+YMoN7n3NzRAy8p/wmIcCeaTyem7r2NlgjHDhyY+dyqbeqycHV89d/idDBYISuXyoaGYOkkHE1rnmNrnitX3zP53juajzPCIIi8Cc9rRT05Z+9u0TtTO0m2Jy2/3Yy+LAjdyeX/GRquG0UE09yr0vBRMw8Yw03IsxAHdkj2V/Bc4UUvOOxNM9EoF99Mi9c2WXxU2YVPO5e8/7SsbO016O8XIh6GKWY/a+ejgwuTjat4WZna7DVKPWDfNkfZT2pM6AaTu0jZYIs2czrTcNrf0ezkKqsj2JG331YJtLzYP/lj5JTPMlUknEPFLSIPc0zJoIvrhFu3OZrFUbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xppUYp79di0aXusaxMVc3gL9YzuyKSEb8OxJ0SyQN/A=;
 b=iUtu1D8oUQ1Fz+hsmUai87CWdxZl62iXLMMj9kqC/VVjK9kEVgOGPsFWGkQIZQyimjplfeabcsgLnZ2SMcVpgi/e6gLr+AuuLNeb/MoKh4G9CLsPrOurSD1pcF3myDrbqYYehARhWaiSZo4/v4Amp1hdNPceBVTm5FhwcoF1fph02Bo2HEa3tkN+FmJDp4wfSY4Ngnt9FT5/xCGhP198lAd/Rp0B58TWMgWgyrjYmvIlbMU0E59Snqi3Kcud9bjzSXCpYBRa8FsAKnbjXFa/5dh1RklYFzgPmPyf93MYedlF3uZQDj0sW1xmYKXAG40TYQEtQ9OHqVeZYFx1Uz7vig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xppUYp79di0aXusaxMVc3gL9YzuyKSEb8OxJ0SyQN/A=;
 b=suVUAVDEvv0QluFz3bxJGZid6SLXDS/CiNz0n/TOi7eHOtdeUTiocopy1e61avtnvQmNlzwRbxPKlQawow+B7QXcdlSvum2BoxWiTyJnLYjdeNypTM372+M7cAHRp3ABkiTWIMbMuIdP7kmBygXOh+GB/xE7DUVKy+YEryqfiAQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by SN7PR04MB8673.namprd04.prod.outlook.com
 (2603:10b6:806:2ee::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 04:21:19 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 04:21:19 +0000
Date: Tue, 15 Dec 2026 13:21:12 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: Christoph Hellwig <hch@infradead.org>
Cc: linux-nvme@lists.infradead.org, Keith Busch <kbusch@kernel.org>, 
	Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>, 
	Surabhi Gogte <sgogte@purestorage.com>
Subject: Re: [PATCH v3 2/4] nvmet-rdma: repost SRQ receive buffers of dropped
 commands
Message-ID: <ayC_h8BMa6tUc33s@shinmob>
References: <20261213105846.1389508-1-shinichiro.kawasaki@wdc.com>
 <20261213105846.1389508-3-shinichiro.kawasaki@wdc.com>
 <ax-bqNxUF5HPS_oB@infradead.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ax-bqNxUF5HPS_oB@infradead.org>
X-ClientProxiedBy: TY4P286CA0028.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:2b0::10) To SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|SN7PR04MB8673:EE_
X-MS-Office365-Filtering-Correlation-Id: 4a63468f-2e97-4b67-49b9-08df5a62de41
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|19092799006|366016|1800799024|376014|11063799006|56012099006|4143699003|18002099003|22082099003|10067099003;
X-Microsoft-Antispam-Message-Info: ppGKxzPiKoci53qVitlR9o6ar1ekzclW3cZd/zFuLQtSAi97Xg/ze7e2Wkamb8zDykK3STIBI/VU2QWRswvrRilTXlZcyISOd+iNb/P//YeIIA7D/FU79G1tA3tMASwWmfokv0cknnfGVyLAke4qFkXLnJAm/RQAC+uSN3Ww6mMyBWBs+d5qSxREap2ivBx1L0mSMb2dgCARHBBlgRDN4vTIMfe8YnZsF3QK8bHJTMetmM/TX+bXqZ8H+JyVdebvnfwnu0cKElufkGIUQD29QxWP+nbwr/mvH5WQkiMQBX9SS3fEGv0PE1ueJg18xBJG8eZhX9y0iOI+92ZuNncZ6DtAJ94B5ZMjA23M7fJuQxkUJZDAO6oTQEWARTDvgNnPq99KxzXMVSIA6IJ1lAICZfdeJQti1V2opnpNw60gDZw4yJedDkHzeRlQRd/K8Y9NwtKm2pPTCY9Z+kXA5JtyI4D16LDIne4KBKBVq4kRNo0EaCW2qxUXhzltLhAO/vOpDbYUb9hfKiplttLdus/XmbqzxhRsPXEiSTy6wR/K8QSirfegkNVjeR/TqPpNoLre3dQ6gyq6R1OFCanl4DL7lHyG7vAi8rwNd5BrTanw4HGW5fifzClomc1A4d3T3LqiD2SdlIbuXmaLN2nokQY2JyzC7cFCGeny0DESN+M889M=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(1800799024)(376014)(11063799006)(56012099006)(4143699003)(18002099003)(22082099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?OocTdCQ8EyO+TFGHoqG0mvN/uUb1ZvExl1voRe05YLiAixQ1dxoE6MVx5umA?=
 =?us-ascii?Q?74G3jZqaJw+rI9ZeZTBL+ZQ0L7U3Cbu0dcuTx+zJMAKr6Lp1pu86Wp4//fbU?=
 =?us-ascii?Q?vZsiCIcbq9O6/ICi7Mn2u8qbnBXRsw69bbRlqKyk47xdkzR/9td1RWTfFtF1?=
 =?us-ascii?Q?oTRSrr+uvYF0EfMwkuiEZ1FB/nYEeBdGnnnEsIsEr6kUJwZGnYQhveM5yDMQ?=
 =?us-ascii?Q?gbg2OjLP6iunjE6BDkMJv6qBznHb/2su4l2l+i0/u8906qBfX3S+pPIhvWw8?=
 =?us-ascii?Q?4aBZByrScyg6Y9FFMRTrbio/Im0mERWa13lx5xFLJ2TXkhfqGxbyjGupCiiP?=
 =?us-ascii?Q?a8knu9M/1BKIJE5Q/5AFFsmZCK56EJWCLhXVnovaHZ5pG/Xod1Wzz1raIIBc?=
 =?us-ascii?Q?XkwEuROJBbSo2AVRKMpkrdCDIq8RHVp+TI5wmVuNhcLljZs1CH1BgQ63b1nr?=
 =?us-ascii?Q?Onsqwr3VhNCSLaOMHCotFfukNaBlKn3oLMrbQTTCeHLdSTUFkOmZOnyoS4Ye?=
 =?us-ascii?Q?PU7AcELQ7gX6ua2SM9AH3CTtI1R8gc92WsZLjZOzGz/B6oV/UEuVQOxaB0Pi?=
 =?us-ascii?Q?w41CyD/FPh5iIkwQO7mEOz/6sPA9SO1oTU/c8djGnckHjSES22Y97XoK1VZI?=
 =?us-ascii?Q?y7Jw1Rg4PDvRp2flW8+qHATdurAWGE3CMCcpYaPiXACsp451AVSsHRYrjs9z?=
 =?us-ascii?Q?ve2TKhuDqjVQPcSejKUNGFAp2/7nvzov0U83/oTP3sec9TqjmtRVIWsIZrOO?=
 =?us-ascii?Q?jqV2rFBtFNj551f8TEoz4fy8JVuYfym1koyiIUJHMvRWRrGKFAZOHRVl51+a?=
 =?us-ascii?Q?VVMClngmj1ew9Ygf1Jg5vbBHVywu42J2YJHquvbVAmmRELKakp7u3NPfRfwI?=
 =?us-ascii?Q?nDqYyMamIfXiAeS7Xy0jQ+QgL/tI5AVRzJGV6dCBgi1gOwjFrVp4pL7LmGPS?=
 =?us-ascii?Q?360ZpBA3OVmVCnN+fntzpWnx/fCGtjyJRsKIY0jRCjrnW3/bp6z3cfRe7K/A?=
 =?us-ascii?Q?iWecOMoPhwJGFIH5VymVzkj+jRSnxlkeHxWtIwAw1jYA4q1wC0ClakcobIn+?=
 =?us-ascii?Q?yQvajAGGmzQqA/iiAXultHqXB4uYKATzLF0H+YoEHap4xsnpRhmVAHYEvAsU?=
 =?us-ascii?Q?E7cmGfBn12YQM5MpAIsTU3PwTMFAxi+VTOwKgJ5CVPPm7Nvp/Cdw6lY6umCm?=
 =?us-ascii?Q?nctDVCTYFfQEzp7saBWAiTuLKmrZxNrkBSau7adXZvQonOhxZNfrsSxBde9e?=
 =?us-ascii?Q?F6HzpKYu36wUZi1sgX3Hr1sLUBuC/0HeoTcd3GQyw1AukPDTDmBsJ3MEm426?=
 =?us-ascii?Q?Ib73pzXSWa/FcCir/vnfKY+iFxLS5CQR1uIcC52dwYttid/Kpet19D5TOisZ?=
 =?us-ascii?Q?u2xqYJIllZFhSBoPB9aOg7sLS7+nqzHKDGu18Nw3nd39UKXPmMRTfowmZVol?=
 =?us-ascii?Q?qDchMv795ujVFD9nc+Ryf9ikIh4MLZVNJZ/ijX9zwVvpbm9x8cDygd9LZydO?=
 =?us-ascii?Q?8O5egPwIjRhamvOguPqRIqOKz6/T/n77DycGEtdDYFMKsmx1Wl+tyvTf+atm?=
 =?us-ascii?Q?uxYqRIrt/xnJSGAiDG6V0E7UDjuqf1uSjwgXTwZQiCxhSGXlZU0IuixItKaa?=
 =?us-ascii?Q?DQiF95ZqQPXa7X7UFLeNgEQ3rDggvZ9ToQwdGFQdFD3nUe8WPq+RYVltRCgf?=
 =?us-ascii?Q?UZecjrbNjcL+AN2PeWDd9olafOd32pqSo60ulelGst4jA5eXnXLPddxWGHBm?=
 =?us-ascii?Q?5w0oz3d5ZTX+smJH0XSQolevUqzqcDQ=3D?=
X-Exchange-RoutingPolicyChecked: NDSNDhPOF5skC2bLQPPAeblXiyNxB+lBqwh91ER4mMhOj+dpRHMxOgLMaLZTOl19VTY5sSIpLFGXrBADwL9qyXFy43ujOffauHBKXGv3QnHvxZDmSuJa7ThOqXlHGbsTv7cAnoRBMd47PMSQ9Pcbu9Q0NrucPzMRSb3IasYhLlLuPcb0WUtKUtTvKuXwV2HzeAW9vvOAzE+NZ9j7Jd1loTKtlj6EkrDQXc3srIelTiEIKXVmRxzLDnaLmwswjEw2YEBFM0KoOkj6Ush8Df40YGqTnQ9aen9pdNPKcK0MAR5fviUjyog+n9R+PhJhIo8jhDzDeza3Q9XwZn15oRrxvg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: u/NPGT1LlDDuKkQAiw6APb+8d5dsvXji7U62Zj0LRNd9bXwdUhB7XrCRiU45meAYJc94nJbZZGnvqqHVvY5qQ2I25Zh63JMWOA1O/98WimniTjPMlVtDYTSnJtDGn6j0lhEJmLiSHL7ZvN0E4DQzEnIbVtoZg4aUjSmRI7jmTmq5g/QR+Sm0Tfjxl/X+oi6Kfx4esHjhRSDEl2a6PC7pHS7vuN3YqLFRZfo6y6537zT1/GHHdDkkG36LhGTkr8WKIZfnVCyvv5sjHyRqxZxNqm6oa5cJE0XhfE3J7HpjKbjE4Ztytl74OPurniIae6zi//bPszL+J6j+bTjrJg3ZQvozbvf7yLLaMDO080WnWr46KYZbX76vDduQCvqBcT/l+EQNmwtB18CXbrAqwEbGB/amrFt6ufOfM8VePFvUbHNUUi8RAp3kBXg9lkuFzTGd6hX9BJ20xZicEQUekfbVuvmgYzaoIcla2aZkc9OyzFGqUyQ9SvrKnbj/DhiR89WA9OFkJUJADoNgt2PPYdVIhAygSNm8CLrcv/ILzLWDDJ1YTP3VgDtAZjx/F3fGK8L6R+K4x202zv5X7lw8My7VK9BUGHyHQ0qffJ5ADpG4HfB4PPH82i4W+SraIHaA0G3W
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a63468f-2e97-4b67-49b9-08df5a62de41
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 04:21:19.3313
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e5T9OQGBsUsJooGIgHjBnwSg/7tIFw+zaRcBFwavRFuJRxMlsRDpOsNr3SAZqjg24fXeW1WX8RoicqUsOT8Bf1TuebSIi33r9KU7bSgJMTM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR04MB8673
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_202122_782709_F9EB5A8B 
X-CRM114-Status: GOOD (  10.57  )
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

On Dec 13, 2026 / 23:32, Christoph Hellwig wrote:
> I think the Sashiko finding about nvmet_rdma_drop_rsp is spot on,
> and the suggested fix also sounds reasonable.

Agreed with the Sashiko comment. nvmet_rdma_drop_rsp() calls
nvmet_rdmap_post_recv(), and it takes too long time to be in spinlock
critical sections. In the next version, I will move the
nvmet_rdma_drop_rsp() calls out of the critical sections.

