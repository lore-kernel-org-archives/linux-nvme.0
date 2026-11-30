Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38144606A325
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 16:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wRG6aUF1;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YXIFJeax
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YVNQQ9bOF8fpXBvxgk4seuu+O6wzOMc2VOQdu9iczAI=; b=wRG6aUF1eNnfe5lvSZ/4Lrthgn
	Tc/Jiml4QCY1Ix2jYgyb4E0a/4hCWbBHP0Q6iAhif8qXb2kabjS4foJiNBss4Yd7qNAQYsKzBVMlF
	WciA4sWscluwqMZw+8wRw9oyV1m+V2s4H1f2bLv2/Z2nTvrY/qPE7f0VXHnOZWo+8brRpifsjeO+t
	TjJEITNBvycjOWaH2MBJAnoAICJUuJPUl+FJp+5KHQF0GJjLIes+ViIUNuPsK1OgCKsEKTGl6tb1E
	Rhks8zGdueS3h7cubOxuKj4QQEgKIHa/Q/8LUwgtn3o6+y2Alo0SwfqXXbB+k75jFMIes2NT1hG9H
	rUn3Tegw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3yi-00000005EPY-2uC2;
	Mon, 30 Nov 2026 16:11:44 +0000
Received: from mail-southcentralusazlp170120001.outbound.protection.outlook.com ([2a01:111:f403:c10d::1] helo=SN4PR2101CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3ya-00000005ELO-2iGF
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 16:11:43 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y3Mf4TSGb29UV18EU1uepKSSlWpd6HaZjfC4MbfHN9sQO7r3zAuGPS8tdwhxCzep6FXUyNK4ievaKccIAH59MYRihCnKixxKNLSkkPXtrQV2CZln0n+0gEj3AyIugpIkFywF0jyToGdAqBB/PWrLCCVEUmOxCpPpFBmIoEXC5vVbHM2erd84NA+guCDE8GvRIU3OamVm5leDLqidwP7NM5sI4nSeJHt27eVNkGAzbYCJ+TwNWnBzRntaOoQFTYLK0G7nUsxoyh1XMDlTw3tBTf7c2HX9rpiYzCui12mFQms7wiRl/XhJhqIt5umRuQB/bMzPF6SO8PU96mJBxcTv4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YVNQQ9bOF8fpXBvxgk4seuu+O6wzOMc2VOQdu9iczAI=;
 b=JHZYux3VI4DbeZEkNKOGPAlQtL/c61Vdvo+4isf6yCLvU3nQYDSEK7YqeZa/ocMkUGwG0vwyTAKPs8cVYcrnd0xPSfCTo2ZRSJLU8X6jr1e7OGu/OTA8jcbA29KB6haYz21slHb3GBYMEEWYM34ir3gXzGEdj5g5MfHRBorAaa4MPmFL6iVttlIWIolMH2icTpMaAi6DiWd4Sc9vj+Q4RaYuTgd+5zYst9bOndwnsXvc4+mgjqxdCsOCpz5STZw6hGrzGnZJTIlLOiKacUexFgax2/zR7IOQb7hM8kZE3doh+y8a5UvXoQY+3ObaQ4qVgfP/V3+ZGKNXnrGwYod8Tw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YVNQQ9bOF8fpXBvxgk4seuu+O6wzOMc2VOQdu9iczAI=;
 b=YXIFJeaxKSWFejJ/vFMvjuBV+/5Kev99ymcJj0ftMucJox2YvP+lisqhXX1IgtLrsyMSVr7fVulq9JhvZ0Fohar0SOSkGgU1wxHV58ssDFnrejmJc1I2TIvayboTpUj8E6OXBLcqy0OqQTorznQglNX6eHu/UJwOlak8CLR2Q8o=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB9174.namprd12.prod.outlook.com (2603:10b6:510:2ed::9)
 by DM4PR12MB5770.namprd12.prod.outlook.com (2603:10b6:8:61::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 16:11:24 +0000
Received: from PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc]) by PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc%7]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 16:11:24 +0000
Message-ID: <1fb3be35-376a-4485-aee8-30c8d481c081@amd.com>
Date: Mon, 30 Nov 2026 10:11:21 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] nvme-pci: Ignore StorageD3Enable on Dell XPS 13 7390
Content-Language: en-US
To: Moncef Mechri <moncef.mechri@gmail.com>, irenic.rajneesh@gmail.com,
 xi.pardee@linux.intel.com
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-pci@vger.kernel.org
References: <20261130-nvme-xps13-7390-quirk-v2-1-fe966855ee42@gmail.com>
 <5a9fa09a-47b5-4891-8f4a-9b9a1a9027ce@amd.com>
 <CAJAFLDG+yVw-mEotMH6SLx0Ca4+oheXVg4N2qqNWTWF1JGhbOA@mail.gmail.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <CAJAFLDG+yVw-mEotMH6SLx0Ca4+oheXVg4N2qqNWTWF1JGhbOA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SN7PR04CA0031.namprd04.prod.outlook.com
 (2603:10b6:806:120::6) To PH7PR12MB9174.namprd12.prod.outlook.com
 (2603:10b6:510:2ed::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB9174:EE_|DM4PR12MB5770:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ab73c3c-2005-4862-80cc-08df4efc943b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 4lXV/LWF/CbxCRJn1Aven51IK4ptbYWLwA5ySjsTLTCjUVK9DC/GbEvgQLAVldr6AZylIMxSoNNKNQfYwQJPXwCluygApjFbMzxYetgHv6wvDAadPpRKUao83XLOJA+TvSY2IYKxN47kX9DTQN1oVMl1Z2mmyEnqzXT2zvh2BdsocnKHMrc8X6dVSJMeJzFSPbhE6DKJAILt9uoesK7xLsKm/4n8YSbipPY1m+pjiQR4IJ/ckJ2EsB8fvKGfNecN+78jIt7eRSa7hr9l419b2YlesH6rxPiNyGxmwdjp0+8Soi9/EvsTGh4oq5PluLf7Au2FH5EHF0DNrTc2tS+0cwZtuj7V6R6s+0CaqbuWL23JwYMgIeMbPxnPvQIo0SnvG2s0mFuC4+lwK9cSj/m03mx5iSraQk7IZeisJVoj7LJC+zSzEN7I9ztYVG+s7fQijjXLYSV/0u9Ou5pUNNqfUi9vpfKICeWILrLAefhqcHidpN0v3JlYpp+cZcJO2Oq1lVKqY8dviIdRLZU/eAev1CtYWFoGWfHFggtPfs6XOOGUuWVXDIGRqFl4Ti/Z4B1fwzVDTnWzp6Qx7oMpNZgqUUjgezUfgCeStr3RHrMhoQM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB9174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?elJiOXFhVzBCOFF3NU1JelljaklGSi84TDRpQnhKYkRNQXZXL0F0b0VuVzU4?=
 =?utf-8?B?YnVPNkxnd1ZqT0Q0U1MyMHJ4K2M1c0RrNjJodVo2dmE0MmRoZHNHNHR4d0dW?=
 =?utf-8?B?RzRLMjNuUklEOTFSajE5MUtuYjZtbUFxOWY5Q1Yyc1lXLysxVDdaampBTENE?=
 =?utf-8?B?MlFlU1dzVDRTRCtzaVpPV1hUbi9GakZwK2V6a2RLWUhkTGVaTEdJL0VYNndC?=
 =?utf-8?B?ZHJMWlp5VmcwbUFzcWRBaEFBMnNUN2NZb2xjaWIwVG56WmV3WDE0dkhrekFH?=
 =?utf-8?B?aEpJdFp5NFFwN3UzeW9nRXlPSk5IMHpNV1lNVzFUbkZQeC9FRGJQOFlUSzRW?=
 =?utf-8?B?Q0sybGdtREFIeHUzT0JURlJuOVhmR1VuWjlEdEJneHFxS0U2dVNQTEpWdlZP?=
 =?utf-8?B?SDkvYTk0c0ZXTUlldVN0NHMxTk1PZVZPTk1qdmt3STN4aGRQQ0pJMzFMSm9D?=
 =?utf-8?B?N1F2aklvOGQ0NnBlcXhlR1ZsR1NLVGMvUG84eGlLYzBWUlpTWmFDRC9zallr?=
 =?utf-8?B?OWltNlh5eS9WblVRTWJwOXNKM05zbUdteTAraXE4Y05QbzZxV2pFd05aL3Ny?=
 =?utf-8?B?ZUx1RnFFYWZxNnJzUVdGRStHMi9NTkZ0L3hMWkpnR25NcnBMZDhqVzBmTDVR?=
 =?utf-8?B?dnpqb25oOFpUNlROMXpwU1M0UFZhSEJCYURLYkZtZ3IxUnAvT0h6UnZUVXZQ?=
 =?utf-8?B?RVJSQUx2eFh0Zm1XdGYyVnJzd3h1TVYvTkhXcitENy81QXVzVkMxYjc3VE9D?=
 =?utf-8?B?T1p4VnU5UzBzaUNwQmZIbjlYU0V3ZHNVL3BML0tZbUZQRmJyOXhJRDVTQm1U?=
 =?utf-8?B?Ty9vcldvNlNzSUpWTXVkK2EyYzZsSS9qK1IvZWV1NExwWG0xV1JPYjVNa1Iz?=
 =?utf-8?B?NVYrZ2hxTFQzVVRleWUxZFp4NFNwRGNZbXRKS3g5dlYwQUduaDBMelh6N3lk?=
 =?utf-8?B?Q1Z3RzdWY0FNZFAzb0EvWmpZTTk4ak9RQmtmTE9EK3JGY2ZtcVZKRStMN0Uy?=
 =?utf-8?B?ek9HZEJwQ2Y1ZUNHOFh1bktQTjJRR1VvR3NrTmVjNXo3a2VSSWJ3TVJ2Z2Qy?=
 =?utf-8?B?YmpHcjltWTlPejl0WXJGdk5POVdmQ3FvQ2l5NTErUkliTWhXeFErL2JXRE5F?=
 =?utf-8?B?TjZkeVVWY0pJUHF1WFdGYWhHc3k1RWRwYXUyQ0IrUHNIbmg3UUIvMWIwenZq?=
 =?utf-8?B?dXZVWFhTWDNYZE90OUJrdWhNNmRqVjBjcVdWdE5YZGx3L2tkTDZvZE13aXZD?=
 =?utf-8?B?NWVPcDNJNWJ0em01a2wyQWhBWXRSQ3F1YmtwbkRnUFZEakpIcDREVzU5Skcy?=
 =?utf-8?B?dmsyamdwT0RXNnlseW1HdWZhYzZ0NXhBdFVWMUxLTzQ2djhoU3NEM1ppb2J4?=
 =?utf-8?B?UGd0RDVvUHNTZXdIVnd6SW5qSVZvVHVzR0Y0K0hYRXZvcGxFalJPVUZNb1k3?=
 =?utf-8?B?eVVWcm5MeDlFUit3WkNHZVRva3BkVHFVQjh4V2ZhVndibTdFYkQ3SnBDaE9n?=
 =?utf-8?B?aXFuajVlN2N5LzNDc0xSR0svQ24veXRVeHJNaU90a21KRHBJNldzcEVsT0lP?=
 =?utf-8?B?cW51MEU0TElKY2tnby90RGVOcExkQ3dZS0VMeWltNGs2UTlTUFVud1V2Rnlt?=
 =?utf-8?B?TkVhK2JRSWJHeXczSm82NktOYWpkN2IxL3BUeVNiMStzVzMrc1Y4MTdRRkM3?=
 =?utf-8?B?aGNLa05RS1JadDZ3MWJJU3BUdmwvQXBGYzNUOHVQQ0lQUC9DcmxPUUd1K0FG?=
 =?utf-8?B?MUpaWkNKRzNFZGJqSmRwWTJXb2FncVkzbUtFaWtqclhOZUZVZ1c2SjMvVDNS?=
 =?utf-8?B?NUc2U2JwVDFnREVVL1ZQVlJSRVliSWE4aTFiT3RXaUgveTlSeE1JVi8wK3dO?=
 =?utf-8?B?OXdmdDBLTGpySTVjQWxwNngrUi9kc1F6R0ptQ0FzS1BCeExEVnZjbkxmVTFu?=
 =?utf-8?B?UjJVR3NGa2FsSjg2c2d2N1pSdTMzRmNXeW01ZVlVMlE1aGhLRW50OVZ6SWdG?=
 =?utf-8?B?cnk4VjRaa2xtSFVSVHM0WmhoYmpnb3Q3OFMwQnNRbTZMbjdlMno5a0NVc1Bp?=
 =?utf-8?B?VjN2R3BrR2tyOE1oVFV2a2VKNFRYbzlPUmpJSm52eEJrVGdvMkRRUEowclcv?=
 =?utf-8?B?UURyZ2FKSmpPTU1BY1VkNXdsNk5Kb1ZLc0FwUmNSWUkvRStWNUxLc3FTV2tM?=
 =?utf-8?B?Nm5uV1AvOTIxVWJpWHExbHBpaGtTWE1kUVdQY1NxL1JHMlV4WlBJc0M4SWRj?=
 =?utf-8?B?T2pvazRHSllnMVhVL096bDJ6UG1MamphK2RKV3FtTnVhTHU4bUl1NXBXSG1S?=
 =?utf-8?Q?U3BzRTJ8SAQlop+vdn?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ab73c3c-2005-4862-80cc-08df4efc943b
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB9174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:11:23.9542
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yi+r9As29NuCU6mA8YLL1vjJuRVmFn+R3YCzNWYrYhbELu8P16rsef16yo1cNsD3Ktxn48JZq15w9XnO19mrSQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5770
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_081136_708518_769C1C1C 
X-CRM114-Status: GOOD (  36.34  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/30/26 10:02, Moncef Mechri wrote:
> I only have access to the affected Dell system, so I cannot establish 
> whether this is a SoC/PCH-wide issue or specific to Dell’s platform 
> implementation.
> 
> Given that StorageD3Enable is a firmware-provided property, I would be 
> reluctant to override it on other platforms without evidence that they 
> are affected as well.
> 
> Is there a known SoC/PCH limitation that would suggest a broader match 
> is appropriate here?
> 
> 

I've looped in the guys on "INTEL PMC CORE DRIVER" from MAINTAINERS for 
comments.

> 
> On Mon 30 Nov 2026 at 11:29, Mario Limonciello 
> <mario.limonciello@amd.com <mailto:mario.limonciello@amd.com>> wrote:
> 
> 
> 
>     On 11/30/26 08:21, Moncef Mechri via B4 Relay wrote:
>      > From: Moncef Mechri <moncef.mechri@gmail.com
>     <mailto:moncef.mechri@gmail.com>>
>      >
>      > The Dell XPS 13 7390 firmware sets StorageD3Enable for the internal
>      > NVMe slot. With an Intel 760p in that slot, honoring the hint selects
>      > simple suspend and puts the controller in D3hot during s2idle. The
>      > CPU package reaches C10, but the PCH SLP_S0 residency counter does
>      > not move. The laptop draws roughly 0.8 W in this state.
>      >
>      > Booting with nvme.noacpi=1 restores 556.8 s of S0ix residency over a
>      > 596.7 s suspend. An Intel 760p-specific override measured 556.5 s of
>      > S0ix over a 596.5 s suspend and roughly 0.2 W over a 5.8 h suspend.
>      > These measurements are from a 7390 with BIOS 1.29.0 and an Intel
>      > SSDPEMKF512G8 (firmware 7002) on Linux 7.3.6.
>      >
>      > The firmware exposes the same StorageD3Enable value for the internal
>      > NVMe endpoint regardless of which SSD is installed. Set
>      > NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND based on the exact Dell system
>     vendor
>      > and product name. This reuses the existing probe check that skips the
>      > ACPI hint.
>      >
>      > With this change, the same laptop resumed successfully on Linux
>     7.3.6.
>      > The PCH spent 556.6 s in S0ix during 596.6 s of timekeeping
>     suspension.
>      >
>      > Fixes: df4f9bc4fb9c ("nvme-pci: add support for ACPI
>     StorageD3Enable property")
>      > Suggested-by: Christoph Hellwig <hch@lst.de <mailto:hch@lst.de>>
>      > Cc: stable@vger.kernel.org <mailto:stable@vger.kernel.org>
>      > Assisted-by: Claude:claude-opus-5-5
>      > Assisted-by: Codex:gpt-6.2-sol
>      > Signed-off-by: Moncef Mechri <moncef.mechri@gmail.com
>     <mailto:moncef.mechri@gmail.com>>
>      > ---
>      > Changes in v2:
>      > - Match the Dell XPS 13 7390 by DMI, regardless of SSD PCI ID.
>      > - Reuse NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND to skip the firmware hint.
>      > - Add Mario Limonciello and linux-pci to the recipients.
>      > - Link to v1: https://lore.kernel.org/r/20261130-nvme-xps13-7390-
>     quirk-v1-1-b065e0a1033d@gmail.com <https://lore.kernel.org/
>     r/20261130-nvme-xps13-7390-quirk-v1-1-b065e0a1033d@gmail.com>
>      > ---
>      >   drivers/nvme/host/pci.c | 8 ++++++++
>      >   1 file changed, 8 insertions(+)
>      >
>      > diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
>      > index 076603df0..3c1fc555f 100644
>      > --- a/drivers/nvme/host/pci.c
>      > +++ b/drivers/nvme/host/pci.c
>      > @@ -3876,6 +3876,14 @@ static unsigned long
>     check_vendor_combination_bug(struct pci_dev *pdev)
>      >                       return NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND;
>      >       }
>      >
>      > +     /*
>      > +      * The Dell XPS 13 7390 advertises StorageD3Enable for its
>     internal
>      > +      * NVMe slot. Following the hint can prevent S0ix during
>     s2idle.
>      > +      */
>      > +     if (dmi_match(DMI_SYS_VENDOR, "Dell Inc.") &&
>      > +         dmi_match(DMI_PRODUCT_NAME, "XPS 13 7390"))
>      > +             return NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND;
>      > +
> 
>     Is this really going to be tied to that specific OEM's DMI data?  Or is
>     it really better to be tied to the SOC+PCH?
> 
>      >       /*
>      >        * NVMe SSD drops off the PCIe bus after system idle
>      >        * for 10 hours on a Lenovo N60z board.
>      >
>      > ---
>      > base-commit: 4f069ab1ec243e6b60dc438772905855c60774e8
>      > change-id: 20261129-nvme-xps13-7390-quirk-50f9e84fbcf1
>      >
>      > Best regards,
> 


