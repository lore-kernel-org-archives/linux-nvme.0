Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7210606A320
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 16:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t1o7fkTh;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=SEp7oH8P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=r1qOZ0fYI3GwF8z2xqmx/X6MdnLDG9znelsF0aULnic=; b=t1o7fkThkQFMXe2spSdh3iAqpg
	TCnfkXahYSNzRDRVyFBfQVyhpJufAipLy1HNP1arsxafA33ejkSBDXbD2kdSYiL2noZs5Lt67QZzm
	d3VkahRoxFdz3al1cPxOtvNknKb08/zA+Nv+z3OK/nwD5PsVnaZ3R65lVrBo04pUZwiIwjCxu6c8Y
	FgTTrD80Vu26UDs4QmltsvDwEQzWnj2UowCHx44p/CUmxaci2XWQxBxgdqWh9OPwl/9NHJlzrE3v8
	abX/Xo/RlkH11ANnN86bdKGjKWORyNpCrs06nCbYnYaRFToUbT5OfbN7pVPcWCHSmO6/s0Gisod55
	sR7r5ioA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4e0-00000005L58-41dQ;
	Mon, 30 Nov 2026 16:54:24 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4dz-00000005L4Q-0CzZ
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 16:54:24 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q5FHvMy0UFyhUxawq+7/kIaE2AAB2MdhR0hzwzomNMaj0O/jiSws4xqgWnJrZglJtncdo1DyG+gQte7P9yjX1ddetl0npq4gf1Gu71o7ARFPi9L11QkP7MDsrOEw5Far4W7Ram5H2FWJrjP3l8rqF55/mb/QItXNnwvr1WdWsm2Nc4HAzgxpRYPgjQ6ugkl0XrfrZGIlYVN77VUGqIbCwvEJRMxoJcfoUhi3YD6jAbLRez0HtmsoELcM++7DSkVMe9G11N19wAEhDe0VEJFniw8zp7Lc4pIPVkvh1OuryebvHgMfJVwP7jV/B9G6x8NzP22sEdlFDMHvjCZA9/SZ1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r1qOZ0fYI3GwF8z2xqmx/X6MdnLDG9znelsF0aULnic=;
 b=O/+43K2XyV5XU6YCECsY0hhC7v1iVXXgFvGqBPYOHKWkuR3haVGJrNyT4DOYo1Iue39r0oB4BPJxl1EYH72W0klj/nRc5Q3OWk6n+p8ce1e3n+hh8azkOePSf7qbIKcectAYW59inE1/k5ySx50waOME66gQfnw02i531pTUnGi0bxDDsE6wO81L2NTu0bzWx+665XDg2FnTOnhlTxQ2i44t0RaOzBKmdoPMhzzA69L2CYKHRWh30MURyJpTkV1ZOXf4G7bYXbFA4JjBLEvsJ2OyZgDTe0p6WK0m+MXRpnENyGKR5B4WpgHOkdCrG1DyduvyRS5Z3d0NGhG5vqY6qA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r1qOZ0fYI3GwF8z2xqmx/X6MdnLDG9znelsF0aULnic=;
 b=SEp7oH8PzpGgoxSD6OnnWze0zn05/NjhvuF3B8kcx8Otkw+KrTggnBpJMAq/2JZEPsa54Ud2Ns128mtKkRgX/azQMOUbBTu9VEZuhTcl1oSTkdKmPkpqmvlO+AwlqlnA91LPsHjREkAdHNSNRnvBjEkflZWBzhF3eTbsv48M1rWcbnikWu7/Mt61waBHXY5ydAxANyozmn3Otq5r6jk21M8hOatYfqHRU7A7pEiAWuQDDl+jC+J03T/INfBJnFeQlfGplhFQCBJhg12wqaCsGmIPcsf37gcSfLeOtUqbm1t2W6BeqBw0gjhoKqrYhuWw2v9E16EzfazSNFIt5/UDHQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AMBPR04MB12445.eurprd04.prod.outlook.com
 (2603:10a6:20b:75e::21) by AS8PR04MB8577.eurprd04.prod.outlook.com with HTTP
 via P2P; Mon, 30 Nov 2026 16:54:17 +0000
Received: from AMBPR04MB12445.eurprd04.prod.outlook.com
 ([fe80::ba23:1fa4:ce58:ff06]) by AMBPR04MB12445.eurprd04.prod.outlook.com
 ([fe80::ba23:1fa4:ce58:ff06%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 16:54:16 +0000
From: Frank.Li@oss.nxp.com
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	linux-nvme@lists.infradead.org (open list:NVM EXPRESS TARGET DRIVER)
Cc: imx@lists.linux.dev,
	cassel@kernel.org,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v2 1/1] nvmet: replace chan->device->dev with dmaengine_get_provider_device()
Date: Mon, 30 Nov 2026 11:54:01 -0500
Message-ID: <20261130165401.1970311-1-Frank.Li@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8PR07CA0041.namprd07.prod.outlook.com
 (2603:10b6:510:2cf::29) To AMBPR04MB12445.eurprd04.prod.outlook.com
 (2603:10a6:20b:75e::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMBPR04MB12445:EE_|AS8PR04MB8577:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9249df26-2bc7-4a31-a158-2c2e71a0069a
request-id: 5704619e-aef5-4f50-cd59-08df4f0291f0
X-MS-Office365-Filtering-Correlation-Id: 5704619e-aef5-4f50-cd59-08df4f0291f0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|366016|376014|23010399003|1800799024|11063799006|261009223027099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: saByIxGISrx4ccpuL3l0xUT/NcOoraIMfyU94xuIav3exkXvy+yuo71D8/qpenveyQzWX/8EItLOTrg+vu4wMYwX9Mbaa2vs3+3Y/Grj0AmqHCsl2M3ZtNQ02e8bUb/M3iiwqwcSJW9wnYTNNP1T0khytL6iQkbXMHvSm1hSGJna3Tn/KZj/c/z2vGL8p+ecI9a1Qk1Cn+EJ2KR01mvYCbvnluJ9clVqazx/YkITpCzFfAT8ivVr+H8Mp24PO4ALGYa8kcV+HMixjnbD2lMf6+yejKDVcz5190QPVSOo3iRg1icEWHSXETQXqGUEr2M3f9HzGxdPNM2AG38VyoKcvxgeuGr8sY6FH+Fu9VLelKnwhQYkSWIdQEcIB04Yi0JKRb1Qd9h9MwmbY9qGtoxG/jjAMpbN7xvvJ6iscxFqH3PUe0Ephm5yvh+XVnR6T8cPHFXr/zaO/f6jAVKX7PGmqirkyYjzT9AnD5nbhi7zuMRCkmVjjTCrsSU/k98jaOB3FWgRqDDmDsOi3JzqE+VucxHtNW9jzHaqTRISfSJgMsmeXfUcnBz6JFPIliKfAGETJ3yLIc+ipZpmgqo5v6peYHrL54xi8e52ExbPC8aNisRcQV8vkYN76rZqg+7btt8rKB+2E4H3ctAdtqPykoiXatEsFzDlvGwdiQeML0sdwwY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(376014)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261021123027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ettVtYv8yhoGo2jHCnft4lQNbnhMqnHqO3KLlnjOaHSO8fRNvjDQjbFFX1FG?=
 =?us-ascii?Q?18Wa2P/ZW5AQEJS2IevW94Rh9lwBQ8X/gv9GxFau7iRdRXg2aFxf9O0QfHIz?=
 =?us-ascii?Q?JpCTPcEeTh95o1PCp51INuimVkN74tmaHe36MPD49/ibg7RRzz64M1VCV84O?=
 =?us-ascii?Q?Tcq5ffNRJMRrs2O6T/oW2dAzgH+V2TYC9kodUItj+a2tjYItX9Hp/qcG5EIU?=
 =?us-ascii?Q?txN1GuRI7rUVX2csbrcNPo8dXOwxC49yyhj6ic4ohxg2PkdtxP1Z10Jvmekp?=
 =?us-ascii?Q?FyskVjmoyEskwtHGUj6DsZc5oR/CE8+DzJ/4MCl76VkACuFVRE+h1wXZY6/M?=
 =?us-ascii?Q?EFHnxn5reOfmWJEZKBLEMnAcHudHIP7o5hBpMerA5qW0S77ftk8sC7YVVYCY?=
 =?us-ascii?Q?mDagFADdGsHd2zLYkCxMZR86w7Xz2rvSGqI30ThFNGwa+CR/WR8bljzUF+gH?=
 =?us-ascii?Q?yRpY5ZjPk2NR10CKTdcBny9wPXerhZAU+ajXwbYxfNKgxFltS6dBzLldY3A0?=
 =?us-ascii?Q?CVga9+fGARfYQy+JVySXCMPZHQK8BI7Mb8TxYAKZKiLpIIlmn+r3+VoGm/Vh?=
 =?us-ascii?Q?mshJnVTrhvxlTp8d6y19J3SnT0KCz6JT++8TU/ZN7RQpnidAh3GzeJdUwPgf?=
 =?us-ascii?Q?mCY6afCrBk6SI4K1dhxK6RsgP2rFTGqn5nMizqkIKIxfXjKz/S6zA1KPVKPy?=
 =?us-ascii?Q?TUZuMfJHIVnVLyLbgQa17n5dZ9OQxMlqA8foD4+hMYJqChpSgRNMn9Zfxoyp?=
 =?us-ascii?Q?0zM6W9lFdYM32Qyox+SlIzLip4AU8P9tH465mjykfaA9i7cbq0I3gpXrFpFB?=
 =?us-ascii?Q?6qXGXGvDa/nWJp8Luf9rvLN7UeOQmPEtTJ5eRZDBXOx3vKPGPgYgZ+A6JsqS?=
 =?us-ascii?Q?TL3EQVDLE00Q1miYqgWaMQfWkHwGA0Vr3eNx22eVXMJpwxnJAo/WyhOSjYQ6?=
 =?us-ascii?Q?8mrB10DWu3j7zoH4229PrhJ5Hz9o3dG+L6exp5/ZaCzseTjf8iANoaHYwCE8?=
 =?us-ascii?Q?RmLRaZSCpQ0KEEJiX7gMBOwobn5MRBs6dZqYfSWw9gaW95bsF/r3JTifFqTJ?=
 =?us-ascii?Q?5nKEEe803mbi7/YcemwbWgmQkjSaGuosGX4wlBc8JYiWZDCZNuZdEwOLXF+c?=
 =?us-ascii?Q?cJmbr20OpdC+wZa3SM2muOheGURjDWnUiRCLSJbgZ/zkJOJkGiekQ0JAC05n?=
 =?us-ascii?Q?37jpq9r2wkivNp6hApAO5C+j2HHV2DVPwxiXuZNVuESHNtadch46xlIf9tlH?=
 =?us-ascii?Q?qogcF+Drb6n6T+mlVG+VtHLqKdV085z88QD15yNs0TrTGUgpsVQcOKZbXWPE?=
 =?us-ascii?Q?1yM7kRjXVm1nOsGhh5kLXY+iqIU4r40HVkngneJpEGFVM/IPbliKFHBgd+vU?=
 =?us-ascii?Q?Gfohff/N3LD2x3r2uZEt/JFsE+x7zmmt/WfuyBJW89g+n5wsTVtNjzTgRm+L?=
 =?us-ascii?Q?jNK6PXVaNPRK0Q3T7d6wQwOmGVLDLjGAzpQxsPPTcFKHpFnsJ3pObnYCh6mh?=
 =?us-ascii?Q?96Gb8RwJ5vBSo1cX9WFwMaANS+s/853J/pk28DoEU++kuq1pwaK06aVntGjq?=
 =?us-ascii?Q?xmRqYuWGvEGJ5ajkOaZh2Uy+bOFxij9qY/T8uVaGKLE0og/zPEedpT2C+1+q?=
 =?us-ascii?Q?zWf0O8NxHAY9drqXJ7/oftMfgPq9yWBWXcp9ZE1h5IkIENJu1MR6ReNHzrr2?=
 =?us-ascii?Q?fDjiqXUhjQ6vOI1bwq0TqSIsOi7ndLjPYBtw076Lq3XiHA8hsIoOkBLKLjg7?=
 =?us-ascii?Q?GLhDdaKvjyy02+IX5WHwqyjklaK95JQ=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5704619e-aef5-4f50-cd59-08df4f0291f0
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB12445.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:54:16.7778
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2f/XhXeaWZgwatF1qMBwh0NzEqGl7wW+YndPNLyF8ExnGs9PW8UsdfCQ5i9QPI3efBcoEDdvOsMSd4lHcWPkF9zFHr1qSdTCjPUR7SVjRD7cbJ02M5zfVmLgGnzh4BRK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8577
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_085423_100361_58B72326 
X-CRM114-Status: GOOD (  10.05  )
X-Spam-Score: 0.0 (/)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frank Li <Frank.Li@nxp.com>

Use the dmaengine_get_provider_device() API instead of directly
accessing chan->device->dev to get the DMA provider device.

No functional change intended. Prepare to make struct dma_device private
to the DMA engine.

Signed-off-by: Frank Li <Frank.Li@nxp.com>
---
Change in v2
- correct tag nvmet
- change to prepare to make ...
- remove Assisted-by: LLM
---
 drivers/nvme/target/pci-epf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index 4199fead04ff3..ffb42244cc233 100644
--- a/drivers/nvme/target/pci-epf.c
+++ b/drivers/nvme/target/pci-epf.c
@@ -281,7 +281,7 @@ static bool nvmet_pci_epf_dma_filter(struct dma_chan *chan, void *arg)
 	memset(&caps, 0, sizeof(caps));
 	dma_get_slave_caps(chan, &caps);
 
-	return chan->device->dev == filter->dev &&
+	return dmaengine_get_provider_device(chan) == filter->dev &&
 		(filter->dma_mask & caps.directions);
 }
 
-- 
2.43.0


