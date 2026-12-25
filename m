Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 062AA606A324
	for <linux-nvme@archiver.kernel.org>; Fri, 25 Dec 2026 18:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=neyt7OB+;
	dkim=pass (2048-bit key, unprotected) header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=PpG0Lcau
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6qGAa8mxW0HklRabdSZhAfb3PSEZaO8rPLPdAcibQZc=; b=neyt7OB+uI9WDvI9VHZQsmQjbY
	9crXdTQnYLWSG+xb5zY5grCqLc7QgQqUaVAZ6qGZ3U7zUoeYcUARNeLM30qBNBv/sZr2HTjilbiuM
	IL12cM2/vnPn4ZC149FjuvsjEBK73bqUfiM7u2VbNjuf/HJpdIoLX8kiM7Fnrv6fe+gZItAEP015e
	TWadRSpJLfpCE9wtpRw6V+BHY6XgBdrAJNawyjNLF0EBG1jZ0gFlTo228soZgngHp+eIp+vd5vHpZ
	y65du2yeUml1iqYff+P71/0OiGGQCy6Y5QocQU+OgMHx3IsuY357dNBmqFa7Zlcz9CCRKqAIqKCRn
	2a+tcu8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhAL8-0000000Ggb5-0N2X;
	Fri, 25 Dec 2026 18:48:30 +0000
Received: from mail-bn3usg02on060b.outbound.protection.office365.us ([2001:489a:2202:c::60b] helo=USG02-BN3-obe.outbound.protection.office365.us)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhAL4-0000000GgaR-2ZhD
	for linux-nvme@lists.infradead.org;
	Fri, 25 Dec 2026 18:48:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=07dEJdLzKxFZCnF4PWqzlf21MZeN8czaDEqx3Beb/Oc6EsU+DE7A6tq0Lw1nTB1CEj3itpJbEkEqsfnnZ0WJyv5MSTBbRyY2Kgp+iKAjaZR/VDQAs74tVK+aep+KVe1FnevLfUxtwF7eroMqBcA7XaU4dSh3jWrOReL7HnL5CFLG0N+2qrejq5vlcGxmnfg8dheez9tbKOFb0QkYwt7xIljgkTwd87MNJhD8seeq+fw8+sn8kBAhz+AYP4O6F7y0vunhtyLN84oFzFsdGUGvVM199x1wNvMCC7xvLGrXHAOQBCBQQ8uFKkGz2hnguxc2YJDLeIXxlV920oK8t8fvKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6qGAa8mxW0HklRabdSZhAfb3PSEZaO8rPLPdAcibQZc=;
 b=F0x06mAXtqOtkIyiodpSaKZ6MeXVrr69T/bQNgVENOZw+pTY3RH5YLuOQpGEfQjw+f8Y9okDnUUZsrVYg4tU4UP4c0jfFt26918oeZHwuVYiZU/apqEqIMswTE0t9EZ6uaC5MJUZ54vNoUlrmHCmKK5awPl1xPrh31TbI8zN8LjQnATHbqPvZ3DAnmWKmQCSwppPqhXcse9cyf0RuiBMmaHEvKwn+EaL35GCTRw77RqFqM//tCt07oSSuaktU7nw8WVNsyCuaKVU+eh4h8Z3hbexZqhVcTQE9mx0dYznt9gLlGhVqWXIX7yLEad9wmxJVhlSGXDT7uCbVkDfB4bt5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arescorporation.com; dmarc=pass action=none
 header.from=arescorporation.com; dkim=pass header.d=arescorporation.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arescorporation.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6qGAa8mxW0HklRabdSZhAfb3PSEZaO8rPLPdAcibQZc=;
 b=PpG0Lcau55yZrtf+X1zxujqDsJwKTS+XtPwMbcGS7Usqgn0vi4G/bU0UJ2T9W5+qEnrcTkhxl6Bma2Cywmnq9K5u7II1A8pUmtRoaxvPAbE2ad8xx4QnpUqyoqpgCRkvXkNyvZSIRH2YTSQ3bipzWiqtF364Xlb+ifXBHN0D1Cl622diYredPUpE5dJ8nytpgMHyXuAKzbgd/V4t6/F7ErY1l0KCWg/QsOABXZMIo7zzQzFCKjjMdQ+hnLoefXv4cbO5DmvtksgOBFqQzSw+vkpt06ckadvjBba3GyJDcWZg0a8gMhSm6LjchRg9GwAZBG/Gk8RqSfcvh+Kkhbpn3g==
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:18f::12)
 by BN2P110MB1192.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:17a::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.22; Fri, 25 Dec
 2026 18:48:15 +0000
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f]) by PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f%4]) with mapi id 15.21.0709.020; Fri, 25 Dec 2026
 18:48:14 +0000
From: Daniel Owens <dowens@arescorporation.com>
To: "linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>
CC: "kbusch@kernel.org" <kbusch@kernel.org>, "hch@lst.de" <hch@lst.de>,
	"sagi@grimberg.me" <sagi@grimberg.me>, "hare@kernel.org" <hare@kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] nvme-fc: take compensating rport ref before nvme_put_ctrl()
 on init failure
Thread-Topic: [PATCH] nvme-fc: take compensating rport ref before
 nvme_put_ctrl() on init failure
Thread-Index: Ad2UZGmniQ66VLnWR5enEbs5gwvjkQ==
Date: Fri, 25 Dec 2026 18:48:14 +0000
Message-ID: <PH1P110MB1363219B753AC191DC59EC7BDA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=arescorporation.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH1P110MB1363:EE_|BN2P110MB1192:EE_
x-ms-office365-filtering-correlation-id: 729cdab9-136f-44da-9427-08df62b7a1e6
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;ARA:13230040|261223233116899003|1800799024|41320700013|366016|23010399003|261022075727099003|18002099003|38070700021|10067099003|261102123227099003|261021121427099003|261028144727099003|261026121527099003|261022105027099003|261026140227099003|6133799003|56012099006|261009223027099003;
x-microsoft-antispam-message-info: xeN+fZZRn6JMdd48MEha2tN72FSIxK8e2xgd4+omE0hQlP0wv3Id+0EPDSVyheWOzCHks9IaeXWV1VQ2FgYYPmylgu1jwB4wu+Wucz3hBO5+nBtRYHPsO4VvUR9aZ/DBFOgzQ7fzHMpA2o0m0anHQ9HkzgH1UJmzcegl4/1kxSJ5TmhctipKmXODUDoN4MhjJh/1hsSL9FGdMeQevg/Fm+1NXGS0Oj0xt7PgmKjBZr5RcvL13hv5RJkyGR+t6efrX5NGPEOymnn8DoS4Rb/ejSQ/qnwYsWdjk2oYdmLFn8HbFkkssqT89E6hOSri98yA6QVMxEnL8bBKvo3G9+AwH0+uudeJLJQod+CcwUe60Jy1QxemeY2cobyesCk+nvsuDlqaNPvvniegCdeUm3/yXk1occu4D14/eko6Dgmx6TceqK70457QUsoxpV9N6N6G51CdCOCdptOjwIGdnwjTx5dmZuF6CwdEmaixmnPDZ71exOXuZxEEdspOdpZReaVXGefZrIPA1Juwf1Hd26bF6wqtfaggXyeDddCJ7c/88T08AgK5Qsga2e3aiFyK6ERqcuEIAUPoiZH2lSPM3cshZeJ0AXKwZEnIe/0gC51or1yabon69NX02gHceb1CeIB0/1yrACzDkQQK13/catWkNhpzr9zv27xJU5ux1x+ta04=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(41320700013)(366016)(23010399003)(261022075727099003)(18002099003)(38070700021)(10067099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(6133799003)(56012099006)(261009223027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?G8K+Ruc/i7/7hQ77Ja1CfpWxFw78FvBq1YKilLT+OiEeLDktMqBlPkwL7s4K?=
 =?us-ascii?Q?gLtUACnHeKm3HC0OAApou69i5CUZRWaCi4ePxFg0s8xloXsG/1Q6oPZ7M5Gt?=
 =?us-ascii?Q?FMmYyIfJFw6dMyKQEu48fdn2bcDWhDGbXg9TJTZYQrksEmomBGkIDjtdpszy?=
 =?us-ascii?Q?NBdn36ITXLCZxkqE0TdITn4HWFwqSm0agZEDeG+C+su2rigcHxrjWV4obDTt?=
 =?us-ascii?Q?1w2KsXshHPZh1apFUhFaw1pmMsLf2f+ZQ6Vh9H+hnE5LbOHlDwRHbuuxG6yT?=
 =?us-ascii?Q?4IfNhpUHibRJz0ex3LPbGWjM4Z1T/iVCW9Xi22X0U1/qSHGaT4iJzsbSEIAW?=
 =?us-ascii?Q?4RxLrcAcH9V+xvC//ZPSx9J7NjRfYciq5iuT9G165xZxrt3ZKpIMP3ePt259?=
 =?us-ascii?Q?zaTxLD5FCfacMfCmr9i6TJxs7EVUwJkTXooWuqojCsbdQuqOSO4HejKLmi8f?=
 =?us-ascii?Q?7XtuywSGsS2/DI07HgU/sfxKKWUJ+5HYG1recMyT1vu8rK+bmECaAc0LMOG4?=
 =?us-ascii?Q?bvqgJYsXWPrVirZEFtdxhq5OEErI7AJo7Y8OXbwJwtkYvl6K2ZfWcuSvCy7W?=
 =?us-ascii?Q?OTyzzqc6inmc+/xMC1FgQ3523ozat0zcJVWrD1Y2Bpdb83q89OPUlSh/6FRY?=
 =?us-ascii?Q?jWezfEJSgZrXWilzOzYzo3UZ9+DQgUkSILg0OB+CbIKXTXcsPt00cBjVvumG?=
 =?us-ascii?Q?6hIUKP22drNL+rStp9uqUrbR3/aQ2VvPY/NnM3sO1mDroov8Xx0YUL+860SW?=
 =?us-ascii?Q?c4v/ZYGsBQytWRL47osxX+v61RxrzjDdDBNNGp+L4tjT8cS9cqh8HdzPydsx?=
 =?us-ascii?Q?FUcIEfSbIrsnCMvU9vjbGEKIJsv6UFmWcmruuYRe5cjFrQCPNmOg7P/AAtAI?=
 =?us-ascii?Q?sZLSEu6i8Aa+ANsqF7Y3SQ4em0q8w1BbBJLE09cK2NF5sUFdiHWEWC0RnMZV?=
 =?us-ascii?Q?7pB/SvAFdxOVqExbonsASjCvIdFIkaYx7HymgdvdoxD9xx+PUWBPvQvUKyt/?=
 =?us-ascii?Q?iiiqnSqZuHKBzo1dgzZRYhYKjP6pBz11nFCmUfNuQytdvjaqZVABJpt/kqcc?=
 =?us-ascii?Q?NT0lIC8LYVCkIT0yIc8LI6ZVFMn2/CHtWV2UK7OSz6Kbi1cxNPPJYgkUosC9?=
 =?us-ascii?Q?uWtxpP297/cuEBRtC4mJAGGG/tiGx3ckL91ZoXKWfwHxi6Hhi36fmZ6vXJ2y?=
 =?us-ascii?Q?7UHojphiN4AqcWFL4incIxRo/4Uc0srhYxkm+qapo/caKZ1DaFn8iHSp8IPf?=
 =?us-ascii?Q?FlsUIfbI0s/Py0jy6NBF/cs3i7NZTtYl+PPyRtLeyPiZAZ93wkPaJaLnpt8O?=
 =?us-ascii?Q?ZqnlaM5BQnKFzwVMUPuJ7Vkvu5/PhZaQT5M0XomBb8cCWUnQ++gGJCE4i44X?=
 =?us-ascii?Q?v8+y7C7aLAq/Ky+VAGEaKOL3Rm8OiD2F56B+J2abvICY6OgZywWBv7rK4T1y?=
 =?us-ascii?Q?duXDFh0KOSjkHu9wXCwQNksj23bsZ+eXQdLxKB+MV5UHESk4PphwlEJUOBNG?=
 =?us-ascii?Q?gjABg67FcTE8MQembHSk2NjiPVjQ8WujsICgf4DQKVM2jty6T4KqOe9I0bOx?=
 =?us-ascii?Q?UCnHINeEMeTsseQoryhXbB9rMCR2dX+L+LIenCZO9lVQc8mdn4XnRQpjWTJF?=
 =?us-ascii?Q?YBz7GUAFQzAX6e3vvldJE51tSEMWjCuwizH0V3U+fN549GmhWH4Fw87LTW32?=
 =?us-ascii?Q?PJ/72w=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: arescorporation.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 729cdab9-136f-44da-9427-08df62b7a1e6
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 18:48:14.4399
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb73d9b-8318-4520-b9be-149aab393ed5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN2P110MB1192
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_104826_818043_0BEBAB7F 
X-CRM114-Status: UNSURE (   8.03  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During late controller initialization failures in nvme_fc_init_ctrl(),
execution jumps to the out_put_ctrl label, drops the core controller
reference via nvme_put_ctrl(), and then calls nvme_fc_rport_get(rport) to
compensate for the unconditional nvme_fc_rport_put() in the caller
(nvme_fc_create_ctrl()).

However, nvme_put_ctrl() triggers asynchronous controller cleanup that
releases the controller's own rport reference. If a concurrent remote
port deregistration occurs during this window, the rport reference count
can reach zero and free the structure before nvme_fc_rport_get() runs,
resulting in a slab-use-after-free.

Fix this race by acquiring the compensating remote port reference before
calling nvme_put_ctrl() while the controller still holds an active
reference keeping the rport alive.

Reported by Daniel Owens of ARES, Ron Edgerson of Amtrust, Cory Dunn
of Citizens Bank, Logan Coulson of RSM

Link: https://seclists.org/fulldisclosure/2026/Dec/56
Cc: stable@vger.kernel.org
Reported-by: Daniel Owens <dowens@arescorporation.com>
Signed-off-by: Daniel Owens <dowens@arescorporation.com>
---


diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -3624,17 +3624,19 @@
 	nvme_uninit_ctrl(&ctrl->ctrl);
=20
 out_put_ctrl:
-	/* Remove core ctrl ref. */
-	nvme_put_ctrl(&ctrl->ctrl);
-
 	/* as we're past the point where we transition to the ref
 	 * counting teardown path, if we return a bad pointer here,
 	 * the calling routine, thinking it's prior to the
 	 * transition, will do an rport put. Since the teardown
 	 * path also does a rport put, we do an extra get here to
-	 * so proper order/teardown happens.
+	 * so proper order/teardown happens. Take it before the
+	 * nvme_put_ctrl() below, which can drop the rport's last
+	 * reference.
 	 */
 	nvme_fc_rport_get(rport);
+
+	/* Remove core ctrl ref. */
+	nvme_put_ctrl(&ctrl->ctrl);
=20
 	return ERR_PTR(-EIO);
 }

