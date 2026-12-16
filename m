Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B627606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 03:27:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PP8dBBw/;
	dkim=pass (2048-bit key, unprotected) header.d=jaguarmicro.com header.i=@jaguarmicro.com header.a=rsa-sha256 header.s=selector2 header.b=BMX0aQIN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jUPf2szbnqVCXu6ao9xR/cTbceFWuqYPSKETx8E4TXY=; b=PP8dBBw/BWD4muA/CWRrUTzQy/
	0HyJyKa6qGi3k4QlYGr2ThPh+0pKLkh97lOdjemIDtPF5Xq4R093cvBFnPCqG7Jm6XUbDI82Rf8aw
	aOZYlPLbXxF1JCJaVbrgn+VdLRSso1P+AcruAMbqjni3TlJjzAeDeYHu2T28bwax//mfpvV4BRn+I
	L4xqlt/4QyO9N7ROeaOoNodlaZJm0FECCsfhZy5yizzZ/bf5O/B+l1NFPdwnr9GlSLA3dsLSHdGyl
	L3hDpffKch7DlpqlMmtSdQUMug2ihW25Cih5eubhQZXW96p48XHDttJauPCtpRw8yd49RxEX90iCy
	3rH8dfxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdffw-0000000CFdk-2NMv;
	Wed, 16 Dec 2026 03:27:32 +0000
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfft-0000000CFco-3Gec
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 03:27:31 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZvIjh7MDqlOibzD+tmMhbLcKzTZI4xa5weMkjtF0vQLDe4kRIWJAxer168jAojZ/d0lLp0f48c5XuUH6hsTZzxAPiI6GVImdjGDre7yfyl3R0EA2zeF+v/xaWLpI0+ko4kJix0AzpfBWt6vthAcGzLzdUygDCngUm+qhfKEMl39beZHNGFBOktyiGbnlOQVfyIoFcDRkYpLgbiuJqOPGUuYIb7tqOBdJ2Vfg+4ZlHddnL/4V1kZkQ6X402UKDLPmNc9Lb8TCkXtF4ZVWKK9QobwP5BwfK4grgM+Nb/W0w6V4gYeeLvj7gT7yONwly0hvSvtYeXYK19JkipsngoZcRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jUPf2szbnqVCXu6ao9xR/cTbceFWuqYPSKETx8E4TXY=;
 b=GGcBF3LC81+/c115Xw2ZJs+guwK2bUQGaEL1y7Rk24nPQE6eJq0RcOODgAzj5FxoLBJUg83HcnJlVvjQe5LEkmTNQjZP/eqzqjRMvTi0Nz23SqwjBOrTR+yCGT6+Z/pHfzzzKosryBtQIYqNviGYeToonmPAfxrb80wLKTKvBya94GqvbZJ02q2BcBKsix9+S1GSP7oIxcxtpvbtFMhUddQVHI+wn6F4KRKQoN9M+SSSw82uv+DXGvHqggNPXeuXkoLs8OfJ5gPBH4rhUB8uhVM6bjdefKNde4/s3/yUJnxNSNzJ+3cB5RbmUX17txYtK2o9i9w6XCYTlmj6rruIgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jaguarmicro.com; dmarc=pass action=none
 header.from=jaguarmicro.com; dkim=pass header.d=jaguarmicro.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaguarmicro.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jUPf2szbnqVCXu6ao9xR/cTbceFWuqYPSKETx8E4TXY=;
 b=BMX0aQINhBo5LKFqiVkWKy5Lw9JoB7PTi3RT+OW1MEmFmA31zR2lfrn5RJUfDVo8nhrXTad5QD7X+1IFrINBMHRyHdAMdbADKLRUh3tjCjyD/53wFMd6CKjt7qopxUnf32/W2P+TKAGVDF5stpcKUx0HOj5NLA9xHls88+hxhJYnppFffQtz5Co05oYUMdk2HpGJCJ+kw8WC8uueEqMzcVfq4EDTd/eMn4M6eApGzkRHffgM7rkR9g0wxVoHg82XZUSx0VkKIGolRGTsH3BHqsxUDmDAjNEadpzD2GFRPqvuEYrQUK14X8fVLOHO8eQYFeNM/J+0lAnTwVzD2PtuWg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jaguarmicro.com;
Received: from KL1PR06MB6257.apcprd06.prod.outlook.com (2603:1096:820:d1::11)
 by TY0PR06MB5578.apcprd06.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 03:27:16 +0000
Received: from KL1PR06MB6257.apcprd06.prod.outlook.com
 ([fe80::a7be:d453:44c5:879a]) by KL1PR06MB6257.apcprd06.prod.outlook.com
 ([fe80::a7be:d453:44c5:879a%3]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 03:27:16 +0000
From: Ruozhu Li <david.li@jaguarmicro.com>
To: linux-nvme@lists.infradead.org
Cc: hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com
Subject: [PATCH] nvmet-rdma: avoid reading the command buffer after reposting it
Date: Wed, 16 Dec 2026 11:26:39 +0800
Message-ID: <20261216032639.45932-1-david.li@jaguarmicro.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JH0PR03CA0013.apcprd03.prod.outlook.com
 (2603:1096:990:6::12) To KL1PR06MB6257.apcprd06.prod.outlook.com
 (2603:1096:820:d1::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR06MB6257:EE_|TY0PR06MB5578:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2b88a48c-290f-46ca-b3a8-33c81d4cdf3d
request-id: 503a3919-c403-4c7d-560a-08df5b247b92
X-MS-Office365-Filtering-Correlation-Id: 503a3919-c403-4c7d-560a-08df5b247b92
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|52116014|18002099003|55112099003|261028144727099003|38350700014|10067099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261102123227099003|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info: x9sC7Ye+FFftuGjuXOZT42apRtKaVfunp4etNXz5op9XXZJngyhzAaDcy+XCyKLeFTUrbQ6cdyE0guGkvC/rHtvIPQ1ciUpVDX5SvMX1YUkl23b+QOROvsoanjdcsC2okJf6t9LtoxMfLxZ+JmeXG6/KYiOKq0rf3nR1IpDp4cNzJKTczgr7zVfxUT1RwdcJqBu8yl56k8Bt2hg19c+7OU9rmg03gIWH1wMSVR7kFJmf1cSm+h4w3N9vNbQDyxU6TuV12dHorvxrvd8ryDP5TFfeUEi+88+Z7XZ0rhUftvZCdAJpx2aOl2TTFdrJOCdmWqQj/acCAKE6PNV0vc4SgOp1tx1CjQ3spWBUzV8dmqfxeI9MiQvItA5S0O4Lq7bVqcMjgDpTHskqj8RbDUOHso6HuebexgGVzGpkuCLi+xF2JVj4L+Y7dx4mtpwY4RqdOlN6cHzpsk4DK4ylGxqfbjnIbMjsFS4n+NqoFjnd3ny3FYKslB5EQr5U8qF+79HEfJl9PZ+A9H8YOgRMeeZa7G8iBUaMkkUS4qC37a7hjJ1aex9uZSdlue0gyRyfin17CiOpsvMQBdmx58nkBGpn+D3uXDuMmm8+iEfzlyAZoV9ahXi43U1Mf62j3fRMCyRcclmKC2iu1PqPuyastRdLO3csSY7y+8ZkcM2dA+0Y+CT7KEOzVVztBmQN7FEbjiXeVXWqlRrOYrAKVkTgCqkRS3Wlnw8ZqUoBsrnZRiFtm6g=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(52116014)(18002099003)(55112099003)(261028144727099003)(38350700014)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261102123227099003)(6133799003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XNIBrtPkItzYmnMeDNAoDhD5frEVunv8YfhInN+5Aw0dT2o950pM6AttnWYI?=
 =?us-ascii?Q?Ji8q/P4ajVtU5tsOAyuKmuazDY0HVVllpz8wQ3/jT0L3eNJ/gENM4ITHu5uQ?=
 =?us-ascii?Q?cSJ8RdXq8tjQwj5hZkAmzdMtYqEKTjZJiiDv28jT9h7EeOpu0Au3lBWkUUG5?=
 =?us-ascii?Q?FySeZxoWKArRdFFjzt5qG7MX9jJSy0k64H1y0q75HnNtOO3u7+6+1FvYMvwo?=
 =?us-ascii?Q?ihuvybVJ2iaaqc3ZPr/2Q5gkbCGpJ+mkOOMfKm3Q5VAbR+866UPpykPfSsRR?=
 =?us-ascii?Q?3FxS8sP6Go31lErUJGLR9yOoe8G0LBTKBW9L5YOFPeU3WYqhNIWHRXOp+5mn?=
 =?us-ascii?Q?0RBQMtET+fZzJ9HGEWCb87UimLYobkdJ2X1jsjfl99iwErud1kayuuIQ0UlQ?=
 =?us-ascii?Q?pGRW7XedS08CGSFu9KsuAqlFQlDif3AZZk9qe3TZzNImRq0apG0JTdHApE7x?=
 =?us-ascii?Q?y+ezx3oY0I1O+nIuIa3oPupI7p/aecDH40XVJ3iaEPwuqUnZaU1TcwjvPxzk?=
 =?us-ascii?Q?TEAoqengg0btzK5oor2JwEu7QhEoKsDV/l7weZPmdHOUIMfSOJbS1qrc/0D/?=
 =?us-ascii?Q?F0etVQ88WrRLF6KxtPCGt+q85CICWgcDxFxts1JfedIC6laMZrCTnz3o0vSZ?=
 =?us-ascii?Q?7X4tpOo7Ob/WNqBDcYTVNEloHarTTHxLOnjtDyPW7m/gSARIaL8BEhts2j1h?=
 =?us-ascii?Q?hAwz78r3URQydr+Pqcqj3EcAyFBvnisu2fgV6X/Kqj4f5G9DOVbV+7XGNJ8h?=
 =?us-ascii?Q?Nn8WSexfMrcFgjEGLHqMT1kJ44EFkGhDmYC3fKeOv6FQGUjsQTOqO3JGM21I?=
 =?us-ascii?Q?I/Zi9Qj/2pbnb9ojNh98Gu4Hg8q9fw1EmyYlZgHiF0BkbvW5wBH4na3wp0nF?=
 =?us-ascii?Q?QhskwcCnV67K666jonOdyn0DAWKmNB5VI0/UsV1F2p8cU2KmHsnQH/+wxVcM?=
 =?us-ascii?Q?uu4Yl5XpXuBjBOQKIKzD8xRPgf99EXIWTzg1bmZj6jLOq/NsPn2NqU1T6bpf?=
 =?us-ascii?Q?YzLl1FLN6y5cfE/1WsLK+RQeay0Dw3F92lT4wLg9Zei5YnxGi956JLxUijgK?=
 =?us-ascii?Q?jp6MePRSduHW33yVgj6a80oc7uimrwNawWgP3taRUR9J/OLBcUxNaLBH53CU?=
 =?us-ascii?Q?5JvgJFBeBeASanEdOIVlU1SZUF+AwdEtLdI6g679089CSj5atw5qgR+ppleQ?=
 =?us-ascii?Q?pZH9U2BwM5jxQh6iUSunu4sWsXAZVhpksD6vNOnY/pCS6LL24hdgDYW9hly0?=
 =?us-ascii?Q?90tqcTk5rRpoh3cnUPsKwhyD1P5nCgUyUCzKFuPctOeT82hXMPdZMIrfl2TL?=
 =?us-ascii?Q?fq5xHsYHRuxrtf7peTzJHip3mTDmuMVzRJLbJYi7sffMiFei2pRIvQ5GaWcu?=
 =?us-ascii?Q?TpcPSgzxzCPUZorrJKIxzKbrUkRS1L1xXmZlFQqpe1oCcpedFqgFdk3hnTNz?=
 =?us-ascii?Q?Pfu93HZY5GEQT9IHU5bdhNy1YGxuafObzCd2/c2uS3PPf9aZXWH0qOZmpXYO?=
 =?us-ascii?Q?FWB2Bk2VdpZ0K615owq3nxDo7v+0lZbb/zsFv3lE3hhbc4EzSwdnT8zbfsuf?=
 =?us-ascii?Q?lmp6+zAZ4ZJ+QfvuMceH6jIomV4ZK8TaTzWnEbV7wX6DfsoFSSCYBrAcvwql?=
 =?us-ascii?Q?z6z2skA1D5MUNald8AzSX1K9jCARy2f0SKV5TYp/voITGuDCgANRbz4t553x?=
 =?us-ascii?Q?TsInfFCGZ5Avsy01oa2u5I0IA9PmS4CW44OrPuVLZJR4vV4Rj1bkIgKs/yEV?=
 =?us-ascii?Q?O5xN2XjlMIWr0mzN4+3UWy5uSHhBR5U=3D?=
X-OriginatorOrg: jaguarmicro.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 503a3919-c403-4c7d-560a-08df5b247b92
X-MS-Exchange-CrossTenant-AuthSource: KL1PR06MB6257.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:27:16.1199
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 1e45a5c2-d3e1-46b3-a0e6-c5ebf6d8ba7b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7Z5favBsylit8wqY5gMAUdoEo8gqsDlcEevdD/czlmdw7P+4bZwNAPPJHmB/StSsxpjZPYBt9EcPo3L/UdvySQISj+6g1o5HyqntVCagU+c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY0PR06MB5578
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_192729_950382_7232874C 
X-CRM114-Status: GOOD (  10.99  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvmet_rdma_queue_response() reposts the receive buffer before the
RDMA RW context is destroyed. At that point the device owns the
buffer and may overwrite it with a new command.

However, nvmet_rdma_rw_ctx_destroy() still calls nvmet_data_dir()
to determine the DMA direction from req->cmd. If the new command
has the opposite direction, the DMA mapping and unmapping directions
will differ, which can trigger the following warning with
CONFIG_DMA_API_DEBUG=y:

    DMA-API: device driver frees DMA memory with different direction...
    ...
    Call trace:
     check_unmap
     debug_dma_unmap_sg
     dma_unmap_sg_attrs
     rdma_rw_unmap_sg
     rdma_rw_ctx_destroy
     nvmet_rdma_rw_ctx_destroy
     nvmet_rdma_release_rsp
     nvmet_rdma_send_done

Cache the DMA direction in nvmet_rdma_rsp when initializing the RDMA
RW context and reuse it when destroying the context.

Signed-off-by: Ruozhu Li <david.li@jaguarmicro.com>
---
 drivers/nvme/target/rdma.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
index ebe4cf8a9969..b172c6b574c0 100644
--- a/drivers/nvme/target/rdma.c
+++ b/drivers/nvme/target/rdma.c
@@ -77,6 +77,7 @@ struct nvmet_rdma_rsp {
 
 	struct list_head	wait_list;
 	int			tag;
+	enum dma_data_direction dma_dir;
 };
 
 enum nvmet_rdma_queue_state {
@@ -632,15 +633,17 @@ static int nvmet_rdma_rw_ctx_init(struct nvmet_rdma_rsp *rsp, u64 addr, u32 key,
 	struct nvmet_req *req = &rsp->req;
 	int ret;
 
+	rsp->dma_dir = nvmet_data_dir(req);
+
 	if (req->metadata_len)
 		ret = rdma_rw_ctx_signature_init(&rsp->rw, cm_id->qp,
 			cm_id->port_num, req->sg, req->sg_cnt,
 			req->metadata_sg, req->metadata_sg_cnt, sig_attrs,
-			addr, key, nvmet_data_dir(req));
+			addr, key, rsp->dma_dir);
 	else
 		ret = rdma_rw_ctx_init(&rsp->rw, cm_id->qp, cm_id->port_num,
 				       req->sg, req->sg_cnt, 0, addr, key,
-				       nvmet_data_dir(req));
+				       rsp->dma_dir);
 
 	return ret;
 }
@@ -654,10 +657,10 @@ static void nvmet_rdma_rw_ctx_destroy(struct nvmet_rdma_rsp *rsp)
 		rdma_rw_ctx_destroy_signature(&rsp->rw, cm_id->qp,
 			cm_id->port_num, req->sg, req->sg_cnt,
 			req->metadata_sg, req->metadata_sg_cnt,
-			nvmet_data_dir(req));
+			rsp->dma_dir);
 	else
 		rdma_rw_ctx_destroy(&rsp->rw, cm_id->qp, cm_id->port_num,
-				    req->sg, req->sg_cnt, nvmet_data_dir(req));
+				    req->sg, req->sg_cnt, rsp->dma_dir);
 }
 
 static void nvmet_rdma_free_rsp_resources(struct nvmet_rdma_rsp *rsp)
-- 
2.43.0


