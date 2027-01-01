Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA00606A68A
	for <linux-nvme@archiver.kernel.org>; Fri,  1 Jan 2027 00:06:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xMNW+epo;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=cFjqSrRq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:Message-ID:Date:Subject:CC:
	To:From:Reply-To:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=D7LmvkdSL369ko+aZ+b9gUOLCHcOHCRKKpbIuLUE9nA=; b=xMNW+epo3Z6bM7h1oG/aHEFxk8
	Iew+Y4+8dudsXEPhwg7fNiZYWZwd54NWcm/4ct4Ll6q1CLE8D9Qo3n7zgsLrNaWZ2w6vLuworPbkM
	/Gcg3YS5mBaSopXxZXOM9966OlNvGYieqp1HtokMI+icAOe73T0m3nGqD0O6SnEbpzCx7o3r8X4Dh
	XN/OyVqIxy//W3epft7x+DWtMe5DZLHMMKWK33kaeiS8CP+wHN8vrjxiQXo1Nlhvp5Kt7gtesF159
	jPp3dnyZeNnV9DV6I+JkOVEu/cv83xZJ+qgQf6jHeRBUickM6KYr+n9Ex1x3VZhhWPI0K2A78GaeW
	a/IfEpmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQ9y-00000000iP1-1BVu;
	Fri, 01 Jan 2027 00:06:18 +0000
Received: from mail-norwayeastazolkn190130003.outbound.protection.outlook.com ([2a01:111:f403:d20f::3] helo=OSPPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQ9w-00000000iOX-1eTl
	for linux-nvme@lists.infradead.org;
	Fri, 01 Jan 2027 00:06:17 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dx01wr/rqtqk5EEq+qkmjoaVkje+kBEnFoICswZGjiFjUwp0s396pXRNe8vQZ6Di4W8damikCSjEVhvlPKbxqMh5+v6US86+W88KRSdLYJqIfCPv4Di3LJ5bhQYnYmu0secO2g3ZhaE9CJbLx6AZR6BL+fqxo3Lhpmrsw7va67vG3nAh8CwBBy5cVhTlznpyjbSMPLNcF7vV7X4N9qenTsAGfffx9T2TrX39diZb8rhXbxkWuKSJBrWXy/qQRtvjl7lak+7WohSendOCj2YoNGkO0MyVD2aqUPlf1b4uoQTu1DspCzjZUUmWcFGX63HoXdZsBIeA6otXvNMd7MlQFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D7LmvkdSL369ko+aZ+b9gUOLCHcOHCRKKpbIuLUE9nA=;
 b=M/CQ2ATR4uZ7KU5sh9O0rQZd+2Q+r4adDpBDX6T1/IQcGEpRIqDHiJ/RVqL45Pzr8VTCO35aMm1BiUlsQMVTRca0uoKoeMjf+MkWa3J3a1NFa4zdzqD9s+y1LpW0Mjz6uA3vPwsTNj4BkPSInQSWV7INaWx2QHfTaahUKuDLMpJrKlnZlHQVr+QfvKQDmlcgQRRLgiBt0mFjFKAMe6cFZ2Kd7UIa++kGMbdAKziNp2y7DY6t9pfXZRZg4nJ4yfxiKm0sppGjSUDxDxxurtYxosdgD9JjtmX1ELOYjLumhpLR5KfB9LJNo1sSWt+b+wq04QumJZEk/v8+c4EKDjRt0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D7LmvkdSL369ko+aZ+b9gUOLCHcOHCRKKpbIuLUE9nA=;
 b=cFjqSrRqx/hbSySPSPkGXq8tGG+qjSHmYkRsIRzkPdZB9f/42YBFgKEcOV0ZIr+tvFTIlUcoF7TYX/3CAlPkDrzkpL1CrY2fD+4w34VCjSrXkNb4Vn2bNGunGlcI1O7pSn+REcITqHNDag6dKPinu71X9SKG6kirT7bDTzhjbTbRy6fPT/ozk2O4zM2McwoDTouVbVOB0SXSTcuxGL42cFYea8TjhzhCMSZICIRBHzGrZLl4ZNvgsEkQhU/aNWNDMsV0z00c2T2ZtOeTcjeHjodgecbzJs60FM+YFCKUGhlG16WZhnNZrImQyvQ1vGVvHSbvhnT71sPefH8da5WfDA==
Received: from BESP191MB2872.EURP191.PROD.OUTLOOK.COM (2603:10a6:b10:f4::13)
 by BESP191MB121563.EURP191.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 1 Jan
 2027 00:06:10 +0000
Received: from BESP191MB2872.EURP191.PROD.OUTLOOK.COM
 ([fe80::ed7b:51dd:e043:627c]) by BESP191MB2872.EURP191.PROD.OUTLOOK.COM
 ([fe80::ed7b:51dd:e043:627c%6]) with mapi id 15.21.0755.013; Fri, 1 Jan 2027
 00:06:10 +0000
From: "waltuh ." <Petv11@hotmail.com>
To: Keith Busch <kbusch@kernel.org>
CC: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, Sagi
 Grimberg <sagi@grimberg.me>, "linux-nvme@lists.infradead.org"
	<linux-nvme@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH] nvme: don't dereference a missing hctx in nvme_req_qid()
Thread-Topic: [PATCH] nvme: don't dereference a missing hctx in nvme_req_qid()
Thread-Index: AQHdmYPnkhUJI3YLB0KdHT+zI5u5wQ==
Date: Fri, 1 Jan 2027 00:06:10 +0000
Message-ID: <1798761898047.2181.569348755713739725@petv11.hotmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-traffictypediagnostic: BESP191MB2872:EE_|BESP191MB121563:EE_
x-ms-publictraffictype: Email
client-request-id: 1a297c18-c2f4-4190-80a5-503224fa7e41
request-id: 65d82a3f-7b52-4b55-463b-08df679b0a68
x-ms-office365-filtering-correlation-id: 65d82a3f-7b52-4b55-463b-08df679b0a68
x-microsoft-antispam: BCL:0;ARA:14566002|16041099003|12121999013|38102599003|41001999006|22091999003|4040399003|21061999006|5062599005|24121999003|31061999003|19110799012|261223233016899003|8062599012|8060799015|24021099003|4140399003|15080799012|25031999004|26121999007|440099028|4302099013|3412199025|26104999009|10035399007|102099032|1602099012|12091999003|40105399003|53005399003|3430499035;
x-microsoft-antispam-message-info: =?us-ascii?Q?5+JKOAxE+40DEWGRfLrLafgqLIjwZFPCsPNulOQvB/OGzuIPk0DySa3XunWh?=
 =?us-ascii?Q?G5QZmqSGQVyB1JDdQ54xjJuupGepxXE4DmoWM2q2BjogHyHPT8735yJp9JoK?=
 =?us-ascii?Q?BEGEC4chWHdCDX8YwX2jVS/X5V9+xyZ3mc+nZoMDzzHMokNrNMAmRcrSWrDK?=
 =?us-ascii?Q?FgSDQ2mg7iIytcf3wGtkBfwFL97SgfedKEPA+OHrxbChhh4LSQtahxAQeDkI?=
 =?us-ascii?Q?c6q91HAk3Ag5MZVrOvvjHbtvnLYyUVypH9cyTz279qDcjyAoOQhMWjLJvD4T?=
 =?us-ascii?Q?HpPPijYhnC/wFUplqv0/o67v81KBKXACeKlqS5T/WaDexMhEU5PLUYV/qluS?=
 =?us-ascii?Q?ILeQ6zc6y2WpJDrjyucieyZDC+X250JkqV2ochLEjm+dEvFpjb3kSaHOHeq7?=
 =?us-ascii?Q?3/EH8Eo0WfF5JI2dkbBy9j9f7v/b03phXi333zOD8+mxlvaapGqgQVz9OVtU?=
 =?us-ascii?Q?2m5W4QbBi2d83SGHKgwiFoQg1LxdM616dds66GK/xfdwFi9l3hIaai7Cd9dj?=
 =?us-ascii?Q?CoZWcyK3iyX/jds95ltUO/kmjdFy+ZFy468sXp98msS/szjPujE7tuuP+QR6?=
 =?us-ascii?Q?aXfQXJc5BbmOzrz4faN6MZvJyikd7XMq2dJxI3n+S1g8TIv5IgkLS3oCmm6J?=
 =?us-ascii?Q?19n/XdQEkeKTLyJKJVu0DnetRp2hvRjdYwohnlehrrhxuwjvs0XW4vCRE/zD?=
 =?us-ascii?Q?ja4GA2svSy8qI9u4RhPYQ3Mg8aUUuB3E1hDUfQ0dm0dZCxKck84ZGGSZtBfu?=
 =?us-ascii?Q?3iqTpgVpTkoG824kSjQs/3qbcAeD9pU9XW9nyQGhPLUQjh3WNRaydwruja3r?=
 =?us-ascii?Q?GeYG+l61MZi8X/4lXbbDcJV1bce9o8p3m0y6Z6rptNZoFZgIQINZQO3a2bfw?=
 =?us-ascii?Q?NVnGm8J23s+G/nP71Fts8MBwj7YyWo4oYeJEz1pRQV/VcA4Ocdw1bvh0LV8D?=
 =?us-ascii?Q?p0VwQZpUGabdyfp3iRf1Vg9XJisIya5gfKAvVgyJNBxB1kMxGfTTYgjOhDNq?=
 =?us-ascii?Q?lUV3J1q3ycC3uFTuCsOC2SU5dd01Sbw1Msu5OXnSnz9Pwh0Zzt3rbUl3K8jX?=
 =?us-ascii?Q?7IRZdpjprMJH7pHiqeoJ4n2rBkpWezBcAR/P+59cdp1dQZ93d95bnSAhieud?=
 =?us-ascii?Q?9zpmAIUCQ8EqjCY7SAh225F2jYCgzQ2K4SZggnyr2Rh+LWHFsz1AVZ38Ulmu?=
 =?us-ascii?Q?J0yXCMR7iFqLcyhmR28v8yGku7PVrBJMwv0O2FA1PG9Jfu61XZPilQ3qs8At?=
 =?us-ascii?Q?JlfFLaC4gsC1Md7fYT5bKlDvN2iZkYVwtBPQiPqu6125vtMapwzUpklT0KQV?=
 =?us-ascii?Q?ZExKBoZWM6lBP6XTExuMxNYk?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?rjYmqfCczCIdBCcpOAE1HynQuju5LKFvPjxNQl5MVtbwB9XUHzu4M3b7tUli?=
 =?us-ascii?Q?TNsRs9z1aDpOkAjYD15eqgleGnTQw3OjbrlUFIIl6Fph6W0dEvjI4YhirC6X?=
 =?us-ascii?Q?mKPEZp8vPl8NIwRjnosr+UxmFfVh13ljnwsusPoJr3FtqczDOA/u/efTeMKu?=
 =?us-ascii?Q?gWZbImXP0Rtw7lE3Vw4bQ/wEdtB4ORHWFolDPhP4RnqLF1hGnKuATxXF2URc?=
 =?us-ascii?Q?7A26RbM99wrulY7wBN+fhp7QuchR/pzxsOKmCDHXVxLXnukvna24+A8B8Xxv?=
 =?us-ascii?Q?p9tfxlELMMtkrl08ujFG3X/5/oUuUVv4G74Nn5dtw0KGTPcUKTwCEbJTl4CM?=
 =?us-ascii?Q?iyFUoixht3JU+L9Kq1SUv3Dy2+jtO6WDr/5syaM4YXMM2IaZ4sh+j+RcHx5p?=
 =?us-ascii?Q?Kx2dlv2gYCsvv4xirNUwB/FlMYzi2llPpjZXQZknKDFJyEMYP42H1tdTc+Wf?=
 =?us-ascii?Q?viyyirCXv8lop1K5oppcbosr1ANeEid9Xp2442ElF/1T1fb5E/lFFTy8tRE5?=
 =?us-ascii?Q?vzQGY4hWsIuZ1k7KNnr9cFdlujMdGyQZruRMgqP45r4bnj+E6vHEjI8KM7sI?=
 =?us-ascii?Q?U54dfJhfJmXVna7QkpIajU/h7jplIRUV4F37DM+GFdUHV/uVWnLT0Crfd9+J?=
 =?us-ascii?Q?3z2grPjDVXvWHL2xN9s8FFvighPUWjAQuLZHHTbsA0MFjWglfLl9wsfYFidI?=
 =?us-ascii?Q?To7bW3nph0OF4+YBxqnnYumQ/BW5a9befjapwEQGhAHDXxn6AIfPGHhtmPRO?=
 =?us-ascii?Q?mqI0/ovvrlIxyufdBW7wGBBVW6627UqG9+3B5pnuvhKG8D41rYpFrsBqeqOZ?=
 =?us-ascii?Q?nR1QzJ19IJHq8DF9aIM+/+keaZD9L0ORWlURi2J+c/PD04ZOjNmsv3DvtjG4?=
 =?us-ascii?Q?eELA+G0xZT65mS4Co0PbsoQlXEETG6HEwdpX0imECQsULkyagWCIyti0OOJr?=
 =?us-ascii?Q?Lelbuk237FNFZVKR47btUWRisSkB8z6Xas00FjEAEItIe1709gb8NbNnhD7c?=
 =?us-ascii?Q?wopFNIRrRgUBLPj8a8PCoScJiOwvXA+pNzPocnbDTxk5VGCNwcBpUrfan/cx?=
 =?us-ascii?Q?RFzzonUUS/qfDRcISYjHN1TwSDI/io1RrPO04i9GMXPnHhWme+lTkiSVnpex?=
 =?us-ascii?Q?XrfnAONnOsm6/wv7QbLvCI/YbMFLSlgBcjoIY/n1tQF3yn4/WgrO6pDgx/7m?=
 =?us-ascii?Q?3UxJeSOOjDMl3J3z65OvbTTeRE2ki6e1N2eY1TT66d3rRTxcMOyY2iC+Lziy?=
 =?us-ascii?Q?tBGNSRxi9nHAt8u4yuj8ZrrgKwPAiDKxzSrNHUej7t+uR6HxrZ+ekYwuouDQ?=
 =?us-ascii?Q?+Qxo8LDuNeZrzDYsSAp7ImTCiSBxPnzDbci+doVVCYBz5vT8PLNTsunuJNL6?=
 =?us-ascii?Q?04XF4LM=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <56C9C6E87330184D9CAE677DE7A6BFA9@EURP191.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-061ba.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BESP191MB2872.EURP191.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 65d82a3f-7b52-4b55-463b-08df679b0a68
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Jan 2027 00:06:10.1802
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESP191MB121563
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_160616_443348_B59A0D31 
X-CRM114-Status: GOOD (  16.93  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_HOTMAIL_RCVD2,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Keith, Jens, Christoph, Sagi,

syzbot's report for the NULL dereference in the nvme_sq tracepoint is still
open. nvme_req_qid() checks req->q->queuedata before using it, then
dereferences req->mq_hctx without checking, and __blk_mq_free_request()
clears that. During a reset the tracepoint runs on a request that has
already been through there, and the fault lands on offset 0x218 of NULL,
which is where queue_num sits.

The patch adds the missing check next to the existing one. It builds for
powerpc64le with CONFIG_BLK_DEV_NVME and checkpatch is clean, but I have no=
t
tested it against a controller that is actually resetting.

Thanks,
Mahmoud

From c10d8461b87f964abb6921288549865fbe37cc82 Mon Sep 17 00:00:00 2001
From: Mahmoud Ahmed <petv11@hotmail.com>
Date: Fri, 1 Jan 2027 02:04:10 +0200
Subject: [PATCH] nvme: don't dereference a missing hctx in nvme_req_qid()

syzbot reports a NULL pointer dereference from the nvme_sq tracepoint,
with tracing enabled:

  nvme nvme0: Disabling device after reset failure: -19
  KASAN: null-ptr-deref in range [0x0000000000000218-0x000000000000021f]
  Workqueue: nvme-reset-wq nvme_reset_work
  pc : nvme_req_qid
  pc : trace_event_raw_event_nvme_sq

nvme_req_qid() already guards against a request whose queue has no
queuedata, but it then dereferences req->mq_hctx, which
__blk_mq_free_request() clears. During a reset the tracepoint can run on a
request that has already been through there.

Check both, the same way.

Reported-by: syzbot+3b1e06f40c5c8709a288@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3D3b1e06f40c5c8709a288
Signed-off-by: Mahmoud Ahmed <petv11@hotmail.com>
---
 drivers/nvme/host/nvme.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 18c8c3cbf..3e06ba0f1 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -301,7 +301,7 @@ static inline struct nvme_request *nvme_req(struct requ=
est *req)
=20
 static inline u16 nvme_req_qid(struct request *req)
 {
-	if (!req->q->queuedata)
+	if (!req->q->queuedata || !req->mq_hctx)
 		return 0;
=20
 	return req->mq_hctx->queue_num + 1;
--=20
2.34.1

