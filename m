Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1078B606A683
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 04:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cdb/Rcog;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qej3KtJz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M9rCXRcMmCoL5IG7IaEVELlKPa47dlFJV4FwssIrucc=; b=cdb/Rcogf2GEVTHH8BlovscrxE
	cL0xTBso1Y+qPi6Cd/veuqN9ZcbSprjlOM26vrh3zU/g2GfEuU4YRlSONy1nOFdiIQgPCU3HGtsAH
	HeklmkXacXaS6sCDP5CssVFoHNTgl0UMGbjgGJKoxYAyahjbavGnstaSz3LndFAZa44ljYcwtUIyT
	nPkE8alLEnIjO3MiOVy1IVOO7TDXdTFGjIwRcds7HCNZEywswNf0iCQcvm84+5uHZ+6AT0ImQUTcb
	p4T2VJdvUqxYOO3EfTEhGGkFfVgGsBe0VQQVePreP4jL1ASIYelu1dahaaNrDZTFwrgEh6KwI//ud
	iA72jToA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi2l2-00000001aT1-2YxM;
	Mon, 28 Dec 2026 04:54:52 +0000
Received: from mail-westcentralusazlp170100016.outbound.protection.outlook.com ([2a01:111:f403:c112::16] helo=CY7PR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi2l0-00000001aSI-032X
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 04:54:51 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BXig9iNIL8BFLRNxqXEvyaW81p1s6KMh+x5OM9u/TJi0o+TrNRp8cTfM04EjG00ihWphqVjR9GsCcHCcT9Cb9SwU9tqmNIFZvrKGbBf89gxe9EX8fdAPdcQR/f1MdSzLMVs/0eAxwM0R4b+Ss8Ba7lPGdfpZ+agmDQksUV58bSKBM6U0EjMOi+IsssdW6KL35A3pdI7jb/Jy0hd6EXfyWjU7yFLeh5IrmBGtYTjdgrKuza0GIc0ifAXzpQ5Ic7fb03GyAKqKwqu+IvID7kK8odDWH0vZD05r5CHIXenjWHpO+LI9BJRxpN+bly/awYYakjrHp/V+DV8lHh3YxGEtCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M9rCXRcMmCoL5IG7IaEVELlKPa47dlFJV4FwssIrucc=;
 b=FrHeypYvvJtuxsUY6SeFejQCVL/jV/j+tncC43ex7BFC5RC3NX+2fcXXjqYsrlS0a8wRO2bZDeAEEeScOGQCiLQDH8Ak+fMqYVOY0ghqb/k8p16QwidaGak5y1wWoo1OL/miw6PCABVwHGlvx6j77EtZh7EmZjPx0got5SMAvl50kFsa5yBCOhDoUP3zfX5Jg2N40EU0xGce+e+u8SivfkA4xoz0q/h1Oiyan+9gTkylsIM9dgnrOdCc1cmBmBL6utbA26Q4ASQ5LdR5hra/5qkjg4NnFPxyBrVT5w3X+kCQ/Goi90nKyeYfG/hbyMv2gxwyrxfXTELVaiW7EfB7Tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.dk smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M9rCXRcMmCoL5IG7IaEVELlKPa47dlFJV4FwssIrucc=;
 b=qej3KtJzHFbVhgtONXmFcbJue7DnUmexhSTgoBS9ExNkR//5NAK4FIWu4E0DFt56lx+DJY/KKzMP7MV4nbQtN1Tdvy+WxNsgS+62brAyOwdkAXu+kWJL5s+KrRKP3PpFxrb2828bZpOIUcku/IyWloV57A9LK5BIeyIKVO+vRv4DRdKaZbvuEMeezU7Z8R07LZc82+u2Cv0FD5gJEEGWYnbzWQRzYjxCSFrxn2qNqIXpTyj3yavpQft96ggNE4k1RiDKzEXTjFqKt74i5P86fn/qO+uxSP2J5ioRMaHm9dgY05+QbHhzYHV8ZAINM/EZK5vB30E3tKA8G33fMcAxtQ==
Received: from BYAPR05CA0100.namprd05.prod.outlook.com (2603:10b6:a03:e0::34)
 by CH1PPF0B4A257F6.namprd12.prod.outlook.com (2603:10b6:61f:fc00::605) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 04:54:40 +0000
Received: from SJ1PEPF000037B6.namprd05.prod.outlook.com
 (2603:10b6:a03:e0:cafe::9d) by BYAPR05CA0100.outlook.office365.com
 (2603:10b6:a03:e0::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Mon, 28
 Dec 2026 04:54:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF000037B6.mail.protection.outlook.com (10.167.244.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 04:54:40 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 27 Dec
 2026 20:54:26 -0800
Received: from robelin-Precision-3660.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 27 Dec 2026 20:54:24 -0800
From: Robert Lin <robelin@nvidia.com>
To: Jens Axboe <axboe@kernel.dk>
CC: Robert Lin <robelin@nvidia.com>, Ming Lei <ming.lei@redhat.com>,
	"Christoph Hellwig" <hch@lst.de>, Keith Busch <kbusch@kernel.org>,
	<linux-nvme@lists.infradead.org>, <linux-block@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] blk-mq: Always rebuild the queue map in blk_mq_update_nr_hw_queues()
Date: Mon, 28 Dec 2026 12:54:09 +0800
Message-ID: <20261228045409.117554-1-robelin@nvidia.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261111032154.49207-1-robelin@nvidia.com>
References: <20261111032154.49207-1-robelin@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B6:EE_|CH1PPF0B4A257F6:EE_
X-MS-Office365-Filtering-Correlation-Id: 28165699-ba6b-4566-ff47-08df649eae41
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|261223233116899003|376014|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: zTz+Ixj0Ii5gFVrAXYli7frrvARV5y3DurApd47R8Ns6tNtsxrvd61BK4cyeRY1oa4If/v6uG4yF6hrdj0L1iBvwq1/bC14NqDuSGBPPbtzQEkZ8phYZzIw1TeagSbeSwVG/SSCi1eoZIV9SvBtnN1IKP96NfZpEocwGF65fFPJnQ0BT62NnPGl+xHEpNQI5BKY1a3EXKuXYVdLK5eWQk90rtTuKoyt5Qv0cWeXhCUcCWuCKp0XTwM0LvfGmKPnRkPW3P84RhwTWlKHYkue6F/pah9j32rpS51bYoCquM264LwPF/J39uhmiMqLyAZICTp26skNkw60IBqQSrFkKPaV5PUmNp4i7AgahThgrdsdULIKG9CY4kS2+1gnJR4VFQaXv2P/8BGVF/MF1fk0SlCcMaOZkVZnqnbm1xJzOiPJAujqP5bcIxi8aIXfq7bRiOA744mr5djhnYe1sE8RKbj8sQzWgKMWlIw+NSlzEcA1oX0ahGBpjetUlNfBlAqJIIMZD0Ul+BveF2j/7uQeRBM+0AWbmtxq0BhV/BVxwBtCire6W3RmB9PmXGuktolTQ05GsE0LlZig8p3J9frOVkTkDgN1kylpt2gUM4c1kgiHctHovn7/riegXVYg1Qgx+LO9xdX1A/OZnet6iAovl2+joQlTPcfDT8XyRlzyUlzCdNDcc1lm8jJuBU8Cze2IEA6bS26CJmn4fOmHjPg0pYQ==
X-Forefront-Antispam-Report: CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(261223233116899003)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /zRpbZlxO2X4G62hJhX4zJnvDtbNPaiveb683xDLzcZsl/5JxwUFqK0OIeKqsjvA/0F4ktWRAKZlgIlZ6CmEE64tiMCiNxcBIWhHdZYsvnPHvkh82FtH08WP5FUYJ4YlAc/rJep8LQUqnROSb2guE2rAKmZnLExt4T8SFwAMj6wfz2eKAXQ4JxuI3Dv4NnCOXVTpT1mC1pKllm9v9j3hWs4JFYwfE0wbRgz1MRQiKrNeNelvYoPORaWHNSqYoGh59Wv5LoYX5vqqBq1eFq7f+jnBUAva3tKWIho7WBf8zs1wtZT797F5BqTrDgGrcjtTuPQtMYQq/Dgm9Um+B50+cUyIJQ2adkJFoPlIda16ITA3rXN/ZxvCZTp9ndv9WxUPWCDisz7ZhApunISrjbH/mTZ9l35orM2MY83IHUNNcKbXeMt7QdkLXCs9tCYulXDz
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 04:54:40.0637
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 28165699-ba6b-4566-ff47-08df649eae41
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B6.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPF0B4A257F6
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_205450_077660_F7D85E8B 
X-CRM114-Status: UNSURE (   8.24  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.9 (--)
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jens, Ming, Christoph, Keith,

Gentle ping on this patch. I have also added linux-nvme and a few more
reviewers, since the affected path is the NVMe controller reset.

In short: __blk_mq_update_nr_hw_queues() returns early when the number
of hardware queues is unchanged, but for NVMe the managed IRQ affinity
is recomputed on every reset, so the CPU -> hctx map can become stale
even though the queue count stays the same. I/O from some CPUs is then
sent to a queue whose interrupt is affine only to offline CPUs, and it
only completes through the I/O timeout (23-30 seconds on my Jetson
Orin).

It can be reproduced without suspend: offline CPU4 and CPU5 shortly
after boot, then write 1 to reset_controller and issue direct reads from
CPU0 and CPU1.

Any comments would be appreciated.

Thanks,
Robert

Original patch:
https://lore.kernel.org/lkml/20261111032154.49207-1-robelin@nvidia.com/

