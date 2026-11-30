Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8062606A31C
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 15:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fV2L2Ah7;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=v5NGF4zG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O6m08RYJYf6hGdCzrdP56LXFy3wyTc2RXqciIZ8u0T8=; b=fV2L2Ah79/eaQGGAYOPN+n31ef
	YY6gueAVFKCSfImgTHzjFnDxaS5vXXpLTJv9XoQxcD6XU9KDZMwzcgJAc5y5QjeKi9W2wbI79JAxZ
	R4to2WNhM+uaFzGLcVzRBoLxHmagU//Mq1JThxK/vNO1QWIgsNgzrlIvNndXMOsIeXPaV4EVn/pXJ
	YUp6V25TyFu7d5TBWAqROsGHQiRI+30XLoHqBLQ5CPjqqt7o11MaZAYIXlC7gp8pOEwKuj340Ymge
	m76VZAlvnbJjj4TBN4JSiCXxk4SEVj2GU1KM10tPiFFcVljkTk2L3uvgtSdphKArT1PxoeJeZOvyA
	+1iQ0sWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3Xr-000000054LH-3aNS;
	Mon, 30 Nov 2026 15:43:59 +0000
Received: from mail-westeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c201::3] helo=AS8PR04CU009.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3Xo-000000054Km-0la8
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 15:43:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IOVQu7fNp9zg23dolCD2taBHGdmYMS467x0T1oyMKpyBlZFlh2OqQEb7Z1Dp0l+6zf5OnW6oX8ay5MCuKrvLs+AwZMUrz/MT/6EBw15mm11PjvKnmEJ0FGF62/tRv3L6SXLF9gxX+7X6vIISHTs3hNlrpAuD/JjEffNDosCc04lCSdmXSMyS5qYvjfUh+BOfXXJEERQhAiRVEMZIV3LNQgqX+/JW03ypej8ykg6wIgsc3EWNRdzJ0TvWuUIeiBSH1LX/jnTblw6lVem0oLhcxnba8IY9puAn1TgsI32TodL1RRxhRoHaJPT0mKSjtyPMEmr8/yRI3ekJaF5haTdVpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O6m08RYJYf6hGdCzrdP56LXFy3wyTc2RXqciIZ8u0T8=;
 b=qFJVvaKwvuLpGAyjbX+cZ0bR7WbR3TEb48dMmYU82P107fixrT+dnvnevZ+LkBxyaj14crFk2DoBiAlCYJbfog7CkHQcfQnM5sRoWJjBkiRGnO8vklvLJwonQbfZqmPTJhVFO+dk23hChd5FU7MvLe9ewfIlilzoIfN8KdulU+1tLR74q561BqkcqpxqlAXVzJUkDdPWhZEt/CVW/22ygUSfFzoZ/fF3BJqfiZqI1V7m2VyTv6ymHi7n2bCFafa0alRgPUcMSAPZTap0gZdY1OEhaaIkYtLRW6BmFc89HPJHMS5CUvto6AlGATDd/haI6zCIplmJkUYDwloQofgepQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O6m08RYJYf6hGdCzrdP56LXFy3wyTc2RXqciIZ8u0T8=;
 b=v5NGF4zGVXgnBCVyHrSuKmyBXeNQa8/lBeHy6XwW3bRk/CcYBaun8mHIpHEPRTD3oVEI/ycD+kssofODK5woS7S8hrILkkSAdHO1+yQH/AdWeSa5s2M3WnGcc6knczMFd3pG2O1jvyvS/65jFJjEYf/oWCJBqO+85nYSp33Y+yZ5OguEPZ5HQPtFLyLCqu5w24ZjW8RUWKezitWY5psqijo0wKleZcAj185/WUiWUs/8TkvkkFX9Ba2K9+Eb67ie+1vKmtAc6zMjltRnBx9cESCFd/e9cV+p6BDKt2dLvIBW3vWzvveawuhIv4ZpI7ci8qtMvNH7G+VB6VnlL3A+iQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AMBPR04MB12445.eurprd04.prod.outlook.com
 (2603:10a6:20b:75e::21) by PAXPR04MB9572.eurprd04.prod.outlook.com
 (2603:10a6:102:24f::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 15:43:51 +0000
Received: from AMBPR04MB12445.eurprd04.prod.outlook.com
 ([fe80::ba23:1fa4:ce58:ff06]) by AMBPR04MB12445.eurprd04.prod.outlook.com
 ([fe80::ba23:1fa4:ce58:ff06%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 15:43:51 +0000
Date: Mon, 30 Nov 2026 10:43:43 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Niklas Cassel <cassel@kernel.org>,
	"open list:NVM EXPRESS TARGET DRIVER" <linux-nvme@lists.infradead.org>,
	open list <linux-kernel@vger.kernel.org>
Cc: imx@lists.linux.dev, vkoul@kernel.org, Frank Li <Frank.Li@nxp.com>
Subject: Re: [PATCH 1/1] nvme: replace chan->device->dev with
 dmaengine_get_provider_device()
Message-ID: <aw2Zr1YzmKyheP0v@lizhi-Precision-Tower-5810>
References: <20261103212837.1777874-1-Frank.Li@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261103212837.1777874-1-Frank.Li@oss.nxp.com>
X-ClientProxiedBy: PH1PEPF000132E5.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:518:1::25) To AMBPR04MB12445.eurprd04.prod.outlook.com
 (2603:10a6:20b:75e::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMBPR04MB12445:EE_|PAXPR04MB9572:EE_
X-MS-Office365-Filtering-Correlation-Id: e3dcabe6-44ba-4263-c0db-08df4ef8bb74
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|19092799006|1800799024|366016|23010399003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: OZrebEI/gAQmnXf0ULSOrFKK9P3rbuTbQ2La7CwagbrwmO7kUj2rYY+3OuwaRrjbaDZrwCmO+a8Rj5LEyhsFDBSXzmkL5iU66OE42vxHdPR3+wqs8W5RmS0HI0U2SATKGSPfMhbYoxPjtjIrKRQU5Ja8ka6SP8j5+IC/IlRqbv+aEzp6SO28NnBet4SZPNjX8XN0bG7SZToUZTR5vJ+ePWFJDSd9XhbUDTa49VyhkNKtWorKPLgNAq+9Jqh24gHQO9P+nBXFP8ke8nyTr+XjKnP2zwx47v3KFc0J7gBb3IuPYqUL50+mAWfnaj3ZAj24STnIqUl7fNNph19Do1jsymAUfFhIUr+3gGq62YpA7qbGi2CfZ3uUdmEkmgZQwj3do1g1sNF11M/jbWQgTkWaVMfwo41I8xPOZVX6UGk8n5gjxp/Ed/bCNkeqwoootQBzljcgLmc7zdouAmvfED6NSYojrYtfjWubROzTMD87R2ct+NaPfsQfEdcfs/BzIJalMbhZZV5lCAdmN9t4wdgQtn2BtS5n8SV1LgJ7FcQIkH8Z80rDNqkOPUuNaBEfUGcvef4Yu1rq0CvpaJu4Mo/T1tM+LEPBd5dcqrsg7xi8HnOyaJVekZTBfaZ8ajS8lNxwrQMVqBRf6LTi/Y/cMP+TmaqZQSKc6v60ZraXR/Gwo/M=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMBPR04MB12445.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?BMEYnvV2MhYDMfB1VHDBy5/c3Su1jBB87x7sYMSbkM4aMlZEn+yqrboTbgXS?=
 =?us-ascii?Q?75wEQ5Y+xoPTnTZVZf3Xznig+cASKsNJZ7mX0EYa7jTaGGH0OCpfiG1lOzoz?=
 =?us-ascii?Q?QKjcZFG1gVQv+MpkuoxCzZTDD5q27nzCh/FB+BZi1It2lB3ssVlqCifexZYT?=
 =?us-ascii?Q?dJKtLeH5tc64wZhSICwuIbZIQ3YREwrmqxTLKVnRZe5uMuafhM4QGZn1E4E2?=
 =?us-ascii?Q?QHxgzq4JrIrE3Gf5zi0D7T5LYu+s9/HoQL3RBatI0JcxUwga6AX73xHClwWX?=
 =?us-ascii?Q?7BH0n/GwMXgxc9ZDSskqMVUp2Uw6ZeXMgpIZZ/T6GQdPBmtg7G85xRUcUaAA?=
 =?us-ascii?Q?p7YdxVxsycxXhRIrdMDwbdC31QGJV0jmUHm0/y2LCS8UJijcFULmPif3xmcP?=
 =?us-ascii?Q?VAbpA7xoQaeZ8cuZWuQ3B3ELOdxgWArYKYwAfnZRzfYk0ogKe5yhQwSS0b6I?=
 =?us-ascii?Q?sGg+PD7uNzFXTL154jbzy8iCsq+8CFSM1yFpn3My/+yldU/1BVB421266cYs?=
 =?us-ascii?Q?p3S2ho85aTVET4PiL4RMrxizTbw9lRBgARQ9d4vauUiN9+nzYYSKawrndyQa?=
 =?us-ascii?Q?vxJWygjk7LXCRPbauNau0ayzG1rNW2n21gtVbamExg8RKlm8RNS6hm0U8D4q?=
 =?us-ascii?Q?jwDH6ZqrheyvIdDiSO1IaUDva78w4U051k7ykWVJqueLVAzikDHUbx29fFAo?=
 =?us-ascii?Q?8gzoeF1jAUd6buqGLGKF+VnQxBS9bn+pzR3318sYxxgp8j0C9/dr1dyiVFRa?=
 =?us-ascii?Q?MIGx0PCqgxjCzjDSlXrW1qwklgYxgi/k3VERTYCuup42v9lxRdTzkOmIhEzp?=
 =?us-ascii?Q?D+0zbquBVhL2zvhhBPRmQ1ueQiYK+fuqOHMXuVe2yy2XWX+xaCN7kPKDmxuS?=
 =?us-ascii?Q?QwrhlrJIHAMhuXqxoIOwXhFPjQquYSOkQscDLLHffdgwI8Z2Ug75NWUJbitp?=
 =?us-ascii?Q?f70UnnoXnQBbGMat2KuYdFDAWQL5xc0DJxUhe7yn7HmTmgc7aRiD3388+gLG?=
 =?us-ascii?Q?ciNkp+c/YXqHTY11yCjBgzCcPjho8Dwzc4IWAQxcX1slGX4m8/8Hwgd/A+d3?=
 =?us-ascii?Q?YboyuwUuCpSGCe+q4nl4U1e7IEVdQisFHz/NH+p0FBuIa1ro0LNPssldtBu8?=
 =?us-ascii?Q?qWhwZDGCzDKzUHoc1QvaK172gfQyXtRg48WQ3iictpsookAN6/YNtaW0c5e+?=
 =?us-ascii?Q?MCsf8RuJrT7lVvT+DAOi9J9YyEamFJAAgUcFnNruK4JjBdxGdVN8dAPRNsCA?=
 =?us-ascii?Q?PLHm5mJPMWZGJSmzFTuTQo7IWYaoeYuNudgMw92f38rQKm1mJTo/gS3FOcJH?=
 =?us-ascii?Q?F8Y0CvFaMfipfscYSj00aBy79J8wPmHvtup/BSqXaRpuwQYAC4dcajibOgyU?=
 =?us-ascii?Q?qvrPrAj/BimowwcQOuFVukRPvHHZTQGm0BbqOydrgow1L9m+ztVy7Cayed6o?=
 =?us-ascii?Q?8SGku/Z4767M3DHP1ZFayp8XrQN9GodR2kuXvrDt/YfxvjJ+2mNPhhE/I5Jh?=
 =?us-ascii?Q?J7g0jsLMflLoEwD0qVc6SEcWVJl/LoeM27qS3FC9fm3Y+5uf+8NlzGWsilvH?=
 =?us-ascii?Q?Ktwfv9qeCYmMyt4aTR/jNXAlENkP+iXzHGUfE/eGPPbpNimVaZbA3e9Lg4GY?=
 =?us-ascii?Q?virqu5x8qpQyJlAs1ys9VhwKNIRPYhvv6TbUwhLQSfOrgv1bZNzxW7/d7nP7?=
 =?us-ascii?Q?mMRA33Lbe8yVgph+lojtyDckpJWiSm+AVZG9RNDGIBCuHWrMBOr12AI1G6EM?=
 =?us-ascii?Q?qAeT+z+NMJ1+EIJnL8d+O2dlNlKg3zLmYHhSQq012ln9pxpXRULb?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e3dcabe6-44ba-4263-c0db-08df4ef8bb74
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB12445.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:43:51.4781
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xe5oHhAyTe/XyDv5E5T5mIOFzK9g+/rcWXz6bguFgjbhodypzwvYHu1jpV/9DPDoU73AR6xytl8cAE2XSnMPZkmeNij7iimVD28oyatT0FRvkz9qfEgr+uf5az+/Qdwc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB9572
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_074356_225115_7F8719E7 
X-CRM114-Status: GOOD (  15.89  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 03, 2026 at 04:28:37PM -0500, Frank.Li@oss.nxp.com wrote:
> From: Frank Li <Frank.Li@nxp.com>
>
> Use the dmaengine_get_provider_device() API instead of directly
> accessing chan->device->dev to get the DMA provider device.
>
> No functional change intended. Prepare make to struct dma_device private
> to the DMA engine.
>
> Assisted-by: LLM
> Signed-off-by: Frank Li <Frank.Li@nxp.com>
> ---

Add Niklas Cassel and ping, just trivial one line change.

Frank

>  drivers/nvme/target/pci-epf.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
> index a8df176c1a574..4a2def0b7cc3a 100644
> --- a/drivers/nvme/target/pci-epf.c
> +++ b/drivers/nvme/target/pci-epf.c
> @@ -281,7 +281,7 @@ static bool nvmet_pci_epf_dma_filter(struct dma_chan *chan, void *arg)
>  	memset(&caps, 0, sizeof(caps));
>  	dma_get_slave_caps(chan, &caps);
>
> -	return chan->device->dev == filter->dev &&
> +	return dmaengine_get_provider_device(chan) == filter->dev &&
>  		(filter->dma_mask & caps.directions);
>  }
>
> --
> 2.43.0
>

