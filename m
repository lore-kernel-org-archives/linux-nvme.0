Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A57606A337
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 14:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4eUkjKiG;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sIGTs0V7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NMZ1cAM6bXRDhUT2tJ8krVo1loATBZME2LvW+bevhoE=; b=4eUkjKiG7ZMPLdueZ2XOF5DeKF
	/3EBYDg21jqtB2rUmZxMlaJDlATs6igU9UuhRdbI9d1s5chfFfYp2epm9aeqBTYyFDiSfp3e38rLc
	o45cnBbZVoQP0NK8tvIla2g9gtJxaCvR6rgWKrDNPKb9lCFFOVWgz1joF1SgiUxG2MA4gI3ZZ7k3K
	vS0VnI9pMZpc8B2/ooLaGAuZVInIg0/kMnErunD9h7AAFofDUpxPmYDXQ2fLw65B/nUnz8hQgnbSl
	v2ulPcvEFfv/CT0H6g+TsD3YyAuG2sYB7Sej4sLQQv3XVCOMHZIP1eynt0RYinteGaOsQ8SUEEDWy
	FHQ4gLUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2OK-00000004u1m-2zB4;
	Mon, 30 Nov 2026 14:30:04 +0000
Received: from mail-westusazlp170120002.outbound.protection.outlook.com ([2a01:111:f403:c001::2] helo=SJ2PR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2OG-00000004u0H-3EDk
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 14:30:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C0t+wONv7DoT3rZVxZJI4fOIUp7sfj2XDLFGvy47Q7JcmbXH3Zb7M9KQlJDsufMgRD1VZrCJqYzSwy6C47rYr12Yicw0fIjB1XWvaDWXWixp3lBvR464BVxzJSWZ3zh1iANKeBJyml0M5E/uneJHauh5QZ3jX5JYAlbcZrJeuuq9Xdf8XxwvOGjxWnI3PdGcCcpgooLN5y9EaaB4TqqKmXupTnXqvuxitJpJ5NM8Ul0CioKlWfVWyjuf8vwRU7zfySANFdB3tSmcLyFB2xeQM+TSZISaH6FEXlITDY3xS+fHieNdd/4DPFnzSSizNhzcEEijkkD/I3muxqhtA1QMsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NMZ1cAM6bXRDhUT2tJ8krVo1loATBZME2LvW+bevhoE=;
 b=V4qy9dWQ7XOHxZoVe/es5gk9hrrC5HQm8dbJWKDIQEV4JHbaNKhh0MxhZTK73Cn7CgC3AI5Q/piCMzipmu4Xmr5kFi46K36EYaryXi6OtO3RviOtrWv3dY+53BUKOjpeOJ3qNkfCSSNx//vj6oYP/cDfGvupMAFRTgtJUy3H4uAb+uAkyUj9WkmjsP3bbVOQ6H4dSj6m7vT7mk+Rv4WgGyTGpAD1cVGXU+Tmydbc63d6BSJBKRGtTCFO45v75T7ZuhFOLo5elp/619rVdhcb6OijpfDp5HiLrOLvHf6eobSotumh2ruHVBcsFJtq6GgqxApvP0sI7bxGCYRhEq2CvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NMZ1cAM6bXRDhUT2tJ8krVo1loATBZME2LvW+bevhoE=;
 b=sIGTs0V7q28FGdo8IS1WONfKGAWic7iBmma8eJ9wShmzSr40RQfM63bgMVBaPwGYjuwklJNGRH4BJtIC8CcVx9ud4g6a9/dTmXADRmlbi8ZCTZhGT0RE2gXoInwOmSFxGrsx6Cwdq/bVzNMEa4eCGMQzg7UROfd/qbWHTQ9gU+0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB9174.namprd12.prod.outlook.com (2603:10b6:510:2ed::9)
 by SA1PR12MB6773.namprd12.prod.outlook.com (2603:10b6:806:258::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 14:29:50 +0000
Received: from PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc]) by PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc%7]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 14:29:49 +0000
Message-ID: <5a9fa09a-47b5-4891-8f4a-9b9a1a9027ce@amd.com>
Date: Mon, 30 Nov 2026 08:29:45 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] nvme-pci: Ignore StorageD3Enable on Dell XPS 13 7390
Content-Language: en-US
To: moncef.mechri@gmail.com, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-pci@vger.kernel.org
References: <20261130-nvme-xps13-7390-quirk-v2-1-fe966855ee42@gmail.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261130-nvme-xps13-7390-quirk-v2-1-fe966855ee42@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH2PR17CA0020.namprd17.prod.outlook.com
 (2603:10b6:610:53::30) To PH7PR12MB9174.namprd12.prod.outlook.com
 (2603:10b6:510:2ed::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB9174:EE_|SA1PR12MB6773:EE_
X-MS-Office365-Filtering-Correlation-Id: b87561cd-dd9e-407d-95e4-08df4eee6385
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|11063799006|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261102123227099003|22082099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 9rJKiCOOPsOOLAR9LUkyI7cVTpFJVojNEN5zuNOiqRr0d5blfyhLqMUDjntIGBfMRcKG4wjpS77jn1KqMb/UpTZrJTLE5Tp00/KZO+91zmoF+3YgJNXCgg3BqnQREIuBt13Jt/mAYuJgkgH6Q6HA2WZ/zz9Ff3Z1BeuReqCjzf9Ip44AhOxvtBp8o2zb1P34RN2jVTeUWLwRCHDsyN5Nj1P4ZDXIm/xBuODWb/0UHlo/olSLuL6senWGW0RW645Ls3uCj1iCYISjK1IOjBpKgX2EZUgy0zkRAxk5wyvXLNlFpkoVDWixq//ITkMdf7ghGgLYO1OuofaKseUjr9HlgLUxyjG+jFKRL4s2GggFNrgQLYS+Gf339uIhE2TZD+abj0x3ubpq55PpBQ5sHJs4Z4GKH/Bfnr/B+Q3AoVHIEfFFzxvF9UzviTVmkbsfEkCG9a1ewiP60SBqdtuhw+EJPwWx5mY6wkhX361uQKqbsI6sY63UDtyPHfeFAHhxWL+UcF4jvl/QUgLsQimHfLI9er8eDXuk1l0OocIG81lt+w6z76RGXnPRzN6XNdvEel1Wx1FqJdpzcmRL2X3jtlMdALCpg0b0nE9FELqCa4rzyFBCzvth6Muio/jFuStTS9Wh
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB9174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?K0E2SklpZWV2VkpDOENHVVVhbExzTHdWN2Jhd2NTZmZzMzgxWGo1bGxhcnJJ?=
 =?utf-8?B?YnZ4dERYSnBqYUlDbGtxM2R4T0FoeG5ySElCUUZzemxUNk8zN1BQRHhOTUJE?=
 =?utf-8?B?cXNta2xiZ0dhQjlLYW50dEtpaFBWU1hWa2hCSTROSFpsSjJRVDBlQTFXSE5w?=
 =?utf-8?B?ZmErTGJvV011NkVlYnFkS1I2UlNmR2lMaVhHZDlvQVd0K2l2NlVKRTNZQmh5?=
 =?utf-8?B?NEN1NTRha1hyc2I2MFN2dGJINjBjd1gxQ0xOMUtWWDdpTlZ0OTE2dFlmeGFH?=
 =?utf-8?B?L2RsdkprckFSTkY1YktabTZUWG9LaG9yR3JZLy9FbGxmNEVpd2plSklEQ0J1?=
 =?utf-8?B?YlY2QjN6bGJRejFDdzBuNXEvQTdxMFpuM2U0OG5ucWdGeGgvNTBLV05hT1gx?=
 =?utf-8?B?MjlsRHNCbVVqdmlYS0tVMHhMV2JTK0ZtSmtDelYyK2JGc2MvNGdFWXFXdnFo?=
 =?utf-8?B?QzlpVmd1dGJNRVluNnRWU2hTM2FrSDluVUhUQTlRSFh0WVlzQ0hWTWZPbXZI?=
 =?utf-8?B?RXd6eHEyQ3NOMnpOYjh0NXdVRlFlU0lnWE5yUy8wd1B1bHJ6QXl2NE9OR1Nv?=
 =?utf-8?B?YjNCdmlzZ1ZNTGl4Q1BBMXVFSFBkQklpTnVNTUtzQkVSRE1kR3NEV0o2ZUNC?=
 =?utf-8?B?bTNUWlg1UytmYldCM0pPTHpGNFVuUFRVMUhxRGt5MlAxSU1vZ0lUQVN0Y0Yx?=
 =?utf-8?B?VUMwMlg2c0tQRXBCWnBubEJ5N0VtNTlLZjNKUit4M083OXVzdFJsWldEZmF0?=
 =?utf-8?B?SnBqYytzbDJjbjNiclZNamd6d2svS3dvenF1RVd2Q2xXMXZkOXUzS2RxYjBo?=
 =?utf-8?B?SmswSXdmT05ncGR4M3hkK3NzcDdRc3ZVdEtQV1hSNHBxUjloNDhFODFwVzdt?=
 =?utf-8?B?eDJpNWtVQTYzSGhaNTdKUThiN2loMlBGZVkyUHQzbTZFVDJRODBUa1BaaDA5?=
 =?utf-8?B?SFFrcTErcEhGYnlKdHh6a2theWpxVVlGNGRoZlB5ZEVRekIyQ25hYmdSZ2wx?=
 =?utf-8?B?Sjdxa0g2OXkyYVFFOTBnUTlkK0lBRmp1ZEtsLzJxUnM2Smg3R1RQTXpTelRO?=
 =?utf-8?B?emJMYzNiT2JzU2kwY3I5YW1PdUhkUFlUK045VVV1bVQ5OVcvcEEvUmFFQ0Yz?=
 =?utf-8?B?VmRKWDg2ZXozQlh6blpjM2RJQlhpN1d2NWZqWEZNVlppbGcwRHBQZ3pVcGJV?=
 =?utf-8?B?Z3gzc3lFa0ttTVdLb1ZRYUR6NnhNRldENStKbHM4b3BUUVYrZWhjT2VRSUtl?=
 =?utf-8?B?eTk2TUtGYWR1aDA0N1gvMmFnQ2dkVy9vQ1NVMFZQUTlpVjMxTGpHcmsxN01k?=
 =?utf-8?B?d1F1Qmc5bUZqd0lkMVR1THJoT1pDVE1xOHU5ZE5WTDhDRUsycW5zU2kzRW85?=
 =?utf-8?B?clo4eUNyWWE2emltZFNlRXY3eGJQWFJVeHR2cllGQ05KcGFkVzFvR3FyQzhn?=
 =?utf-8?B?U2dlNlNxWDY1MTA5b1pydXBxRVlOL0kzZndCTTVEUmh1RlBPQ01nZ3JSRXJy?=
 =?utf-8?B?U2FMUG1pK0RBSlBwNFpDZFdiNUhxamoxZmp3WE5vNW9zTnZFQ0R1eWIwVFVG?=
 =?utf-8?B?VVM0QjBLczJtWEgrYi9uVVhreGFKTnRHbFcyU3A0dW1sek5EYU1XeXVxTUJo?=
 =?utf-8?B?Z1A0NGxTZElmZHpRV1l6OUZ5RDVydFZKZXZBUWJDMFk5YmNIVEVJQzhON2hw?=
 =?utf-8?B?L1RPUVo5SWdDaFkySTNQVWhSeXNIVG43TTlPUFFmclRnaE0xYnhMN0ZkR2gz?=
 =?utf-8?B?a0UvYVhBR3RqV1lEWXViWnZQbWFZb29WUFVZSldEU0JmZmF4WktwNENUWlpz?=
 =?utf-8?B?alk4d0pLUUQwczRGcW5wRTlmemp4djhvTU83T1FReHFWbFVNZDdaTkgwcmxT?=
 =?utf-8?B?ejRGQllYYTNkYXJQdzBTZ0lTMnIxU1RxeG5TVW94OFlNbzA0YnRvMzJFMTVr?=
 =?utf-8?B?YzFXZi8vSFkzQ25DTXAxenFGajd2U1g1Um16bFliZXdpanJxTGhlek5jTC9x?=
 =?utf-8?B?TnM1dmw3SUpweUkxb1FsVjlnankxY3FyQ0x2cG5JSnJ2anZ5WVhSQ3NnbmlN?=
 =?utf-8?B?aWhjZUpyZjFlYXI0TGZadkJ5ZTNSZmd3ZjVFVnZKYzJLb1VMTnRJendwb0c0?=
 =?utf-8?B?d09QZW5lN3ZpRnBNUGNYQmVIQmhxVUM1U0dCWWkvVnhlSzRXbHVzYUYwditT?=
 =?utf-8?B?OWVPdDl0N3YwenU3R0k2dWY3YmVYV0ozSSt4eU1ZRDQzUkI4ZnJsZHdjWnJq?=
 =?utf-8?B?VzMxUDVoV1EweHgzMFJpcnUxU1JLZ1ZPNDVGUVNwdXJ5a3lmZzZ2KzNNb3A3?=
 =?utf-8?Q?aEp1TLYZxCLNc8F/WF?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b87561cd-dd9e-407d-95e4-08df4eee6385
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB9174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 14:29:49.6865
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fRjCW325I55NZtot9rbcOvY8D7uq5c/7A5SznJeWrbOpr1BzAWJm8SGnBSMuTL8maxiX1zmwrdsr2XuJT8vGqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6773
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_063000_816924_8FB8E996 
X-CRM114-Status: GOOD (  27.34  )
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



On 11/30/26 08:21, Moncef Mechri via B4 Relay wrote:
> From: Moncef Mechri <moncef.mechri@gmail.com>
> 
> The Dell XPS 13 7390 firmware sets StorageD3Enable for the internal
> NVMe slot. With an Intel 760p in that slot, honoring the hint selects
> simple suspend and puts the controller in D3hot during s2idle. The
> CPU package reaches C10, but the PCH SLP_S0 residency counter does
> not move. The laptop draws roughly 0.8 W in this state.
> 
> Booting with nvme.noacpi=1 restores 556.8 s of S0ix residency over a
> 596.7 s suspend. An Intel 760p-specific override measured 556.5 s of
> S0ix over a 596.5 s suspend and roughly 0.2 W over a 5.8 h suspend.
> These measurements are from a 7390 with BIOS 1.29.0 and an Intel
> SSDPEMKF512G8 (firmware 7002) on Linux 7.3.6.
> 
> The firmware exposes the same StorageD3Enable value for the internal
> NVMe endpoint regardless of which SSD is installed. Set
> NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND based on the exact Dell system vendor
> and product name. This reuses the existing probe check that skips the
> ACPI hint.
> 
> With this change, the same laptop resumed successfully on Linux 7.3.6.
> The PCH spent 556.6 s in S0ix during 596.6 s of timekeeping suspension.
> 
> Fixes: df4f9bc4fb9c ("nvme-pci: add support for ACPI StorageD3Enable property")
> Suggested-by: Christoph Hellwig <hch@lst.de>
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Assisted-by: Codex:gpt-6.2-sol
> Signed-off-by: Moncef Mechri <moncef.mechri@gmail.com>
> ---
> Changes in v2:
> - Match the Dell XPS 13 7390 by DMI, regardless of SSD PCI ID.
> - Reuse NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND to skip the firmware hint.
> - Add Mario Limonciello and linux-pci to the recipients.
> - Link to v1: https://lore.kernel.org/r/20261130-nvme-xps13-7390-quirk-v1-1-b065e0a1033d@gmail.com
> ---
>   drivers/nvme/host/pci.c | 8 ++++++++
>   1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
> index 076603df0..3c1fc555f 100644
> --- a/drivers/nvme/host/pci.c
> +++ b/drivers/nvme/host/pci.c
> @@ -3876,6 +3876,14 @@ static unsigned long check_vendor_combination_bug(struct pci_dev *pdev)
>   			return NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND;
>   	}
>   
> +	/*
> +	 * The Dell XPS 13 7390 advertises StorageD3Enable for its internal
> +	 * NVMe slot. Following the hint can prevent S0ix during s2idle.
> +	 */
> +	if (dmi_match(DMI_SYS_VENDOR, "Dell Inc.") &&
> +	    dmi_match(DMI_PRODUCT_NAME, "XPS 13 7390"))
> +		return NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND;
> +

Is this really going to be tied to that specific OEM's DMI data?  Or is 
it really better to be tied to the SOC+PCH?

>   	/*
>   	 * NVMe SSD drops off the PCIe bus after system idle
>   	 * for 10 hours on a Lenovo N60z board.
> 
> ---
> base-commit: 4f069ab1ec243e6b60dc438772905855c60774e8
> change-id: 20261129-nvme-xps13-7390-quirk-50f9e84fbcf1
> 
> Best regards,


