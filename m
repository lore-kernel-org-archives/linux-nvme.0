Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E099606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 19:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zm/ScVf8;
	dkim=pass (2048-bit key, unprotected) header.d=micron.com header.i=@micron.com header.a=rsa-sha256 header.s=selector2 header.b=LUI8VZGD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d5WpvAYQGGuTSH251KTWPVNTSgaMxFRRdmT1GEVUcRc=; b=Zm/ScVf83eWILUwkJqXw/rTMS7
	AFJ8fej71UhcIeP3fH4UN0BeB4cB5eQrWfAwzh80qWXH9uzRjYEDCIrBM23ksTXQGIZc1uk+4GWUp
	p64VdyvVK9iMzrVuO+k2wG7kmv+3+IjwhkpjpuZ4URQTIl6wy15hOG2H5SbMc18koeg3CxfshxGHB
	RtdDBqXhwSTsaxMwGuPajFapi/L3FF2SHgS7NpaCbKF9jHSNQiKsOfhGZ5GFVYoB5MgBi0PIdhZw1
	SJeieanXOtPGORbgygokUx2Mo5w7HI8VLHRxPIY/RBQyMUO0ZZWDtVevUIM//OLQ/eLokzqetd/48
	djFvaRcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduIU-0000000EqrF-0v8Y;
	Wed, 16 Dec 2026 19:04:18 +0000
Received: from mail-westus3azon11011031.outbound.protection.outlook.com ([40.107.208.31] helo=PH0PR06CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduIR-0000000Eqqg-3SxJ
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 19:04:17 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pf75MeH/heL0bJLc4YrB1QgCRNC3T3NtLR3htYDIOsEyrynv+aG7HqaC+gdflkesg53B4yRDSLeLkhSIz+xp9exmsP7iD1kryztLt5LNxDtvHolVMmopq6bfVvcVTxBHDxLv6TybOXnvD08sEDTvArVlrNg/m+w3k1cCSwF4oNx9KtuQTcHrAEkJ5uyck/mfhPdoY6yucUVnrYEytVW9dcE47iw63xv7bEW5FioRSMkT5Y6ACGGSNrCifM+obP9xhDkPJ79NjW4syIQ/wmYMzncIGuiOp0JLMkXQGvj/ktf6f/rUpWllg+alKXc3JTxmosVpdN14C2XT2ZJIvUv4bQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d5WpvAYQGGuTSH251KTWPVNTSgaMxFRRdmT1GEVUcRc=;
 b=uIXwEI6jCB1226QF5DN/aKF/4NHRMJDSJdOfyxNhCL0J83CoaO98q1379AU+pf7x171Em3xKpqa5ZkEf/yzRsOd9pSHp91m65HKF5Fh+rfQ2WkK11roezHjuBm12lUfyE1xbNqWsJIGFwgv/ITde4SqjX5YFEFCse3ywsLhZfLCbqyRT7/fdeJ+V8cqfLK58WuK3sZjWxvlTqjpho89Ow8frccW+keLngWQOgHHc5D77T2LCgBgztDgxsJM5qeYktU4qN23Q+CD6052o2ihieq/77welnpYKf5ipCKaQ9DdcckAZNKEaSZSWjZuaJ3vuEtTNMZos6lkGZgCGNKc9yg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=micron.com; dmarc=pass action=none header.from=micron.com;
 dkim=pass header.d=micron.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=micron.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d5WpvAYQGGuTSH251KTWPVNTSgaMxFRRdmT1GEVUcRc=;
 b=LUI8VZGDAD4/8lPQVOKPdpQjFgUQGSB4k5jrqpSy8XKDOcA93YrHmf6FNZV7tDp0leJS9/rktnZLO+rkzzTfZbOnX8jQZbKoglJhnrBTBepG6vm62dhu/oCwbfT4E6571cF8zRdY8VThInT1YX1tXqpFUpWm04en4m5LOrpVZI3YSJ0Wd5Mjjau6JPfwrbjfRqU6UK3BAGh7qKXlO+LdvyT+LhlFphuFsa4yjvCfbE9p2EeXttxhmODMUSz70p0aJBUKGCLf4vWXI4olEpUq/GSsghEOc9Q7MtDXe6Muj/g8ql0DktjVsXWK+CaJXJCMpDTexZpFBLbVrrQ8F9q9MA==
Received: from IA4PR08MB791158.namprd08.prod.outlook.com
 (2603:10b6:207:113::19) by IA3PPF4CC872924.namprd08.prod.outlook.com
 (2603:10b6:20f:fc02::28d) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 19:04:10 +0000
Received: from IA4PR08MB791158.namprd08.prod.outlook.com
 ([fe80::8ed4:fcd3:3859:8f12]) by IA4PR08MB791158.namprd08.prod.outlook.com
 ([fe80::8ed4:fcd3:3859:8f12%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 19:04:10 +0000
From: Brandon Busacker <bbusacker@micron.com>
To: K <coshi036@gmail.com>
CC: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, Christoph
 Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, Weidong Zhu
	<weizhu@fiu.edu>, Sungwoo Kim <iam@sung-woo.kim>, Dave Tian
	<daveti@purdue.edu>, "linux-nvme@lists.infradead.org"
	<linux-nvme@lists.infradead.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: Re: Re: [PATCH] nvme: allow Host Behavior Support Set Features
 passthrough again
Thread-Topic: Re: [PATCH] nvme: allow Host Behavior Support Set Features
 passthrough again
Thread-Index: AQHdjZA7UcJVgobR+kOsi5PZfKJuBQ==
Date: Wed, 16 Dec 2026 19:04:10 +0000
Message-ID: <IA4PR08MB7911589A9455944F2F9ACDCA8FD95E2@IA4PR08MB791158.namprd08.prod.outlook.com>
References: <20261215-nvme-hbs-passthru-v1-1-31c798fbf08e@micron.com>
 <CACd_6n3UYYbXSuYk6u_xU5StK7JcbY5LWgTYTFrYjkxVeZJ2CA@mail.gmail.com>
In-Reply-To: <CACd_6n3UYYbXSuYk6u_xU5StK7JcbY5LWgTYTFrYjkxVeZJ2CA@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_6fdea275-d6f3-438f-b8d8-013cab2023d3_Enabled=True;MSIP_Label_6fdea275-d6f3-438f-b8d8-013cab2023d3_SiteId=f38a5ecd-2813-4862-b11b-ac1d563c806f;MSIP_Label_6fdea275-d6f3-438f-b8d8-013cab2023d3_SetDate=2026-12-16T19:04:09.880Z;MSIP_Label_6fdea275-d6f3-438f-b8d8-013cab2023d3_Name=Public;MSIP_Label_6fdea275-d6f3-438f-b8d8-013cab2023d3_ContentBits=1;MSIP_Label_6fdea275-d6f3-438f-b8d8-013cab2023d3_Method=Privileged;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=micron.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA4PR08MB791158:EE_|IA3PPF4CC872924:EE_
x-ms-office365-filtering-correlation-id: 8dd6a8aa-8f1b-4416-c1ac-08df5ba75de6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|11063799006|5023799004|56012099006|4143699003|38070700021|22082099003|18002099003|261028144727099003|261026140227099003|261021121427099003|261026121527099003|261022105027099003|261022113327099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: IQ/kvV9VFMpcFouDkimMalkmbyOKDFRpTTbkveMqlpwJJnqTNKW5RopvKU/4LofwW6B5bOBHMbDN0fluXtuPKFrB0L1WZbE7aAewW3gH1m1yzHDJ+DHh8c7kBP1gWmyOBOlFtnAelqjUsfuqelgnhJYtwBzZDDflKQC+vKQAEAj5ZdZzDf7d53zkNvFVEnJN0EKBgvP62s80x7bu+gKdm8k4OfadEiBUr3ix/4+4jmeEQQ+J3BbfIYmJnq9OuZIf5dnC794R4JkYCDn13UkRsif7y95FrXaDgWKyPWvqG+HpB4D7Lp5DWZtw7NneQRcCJxHiVLsF00ItjWvR6bBRmvLu6ZItBNxcE2Vv2cB7oAv3ALUsTPZ3fEcUWGKPq/qx0h+5hrghxcC8f91FxGP5e0OkVx7pY8Sc3M/trhj0yV6sJVzeoG/BR6apl3ECHqVUlVMHh3BhxyC26sQaMYRMWW0IwFLbVbkA1lAD2MwxvSW6hopfOPCSbxVcCKHOjpwBjvHWn1BGa4NWR2WI/r0zbrSGGcS3HOcjVvVkQp8MJ4c2V8A2ELLTus+Mb3N2+jiqz0doWYZGJkvGc9CT+Gus4Y8Ry01zvckEFFuHSIYf0jUAaYaF8paTwSmb0qwtyvbIvMn03wnaoclgsB3v4dQMC3WO4j6jKAu3xoyJbdtkI9hrFaQSQpFTAArHMDscWjDH9Cfzo+PqAprLEtVdGsvZorMvrcLc68ElN/MNlWdvghc=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR08MB791158.namprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(11063799006)(5023799004)(56012099006)(4143699003)(38070700021)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261021121427099003)(261026121527099003)(261022105027099003)(261022113327099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?uyAtwNw3WjpumRTiDjZuQVS9lVH1HPzMcfHPV5WPNGZIelfIzzgT9Dg69v?=
 =?iso-8859-1?Q?JEgoTXGg4lapXXmlf2CYR9B3brvB+R4mZJ1gHWxA0YW+7/fEvzVqp7AfF7?=
 =?iso-8859-1?Q?uiaMOR2wH2htqzQROt8j6FAxQWjJveWjyAG31iR5FWu3TPngdgTh3ywKjE?=
 =?iso-8859-1?Q?42qbz1J7GIe5CTxsJO1reuTY7ztGJNdnznUJSuFG6lh3aeYNKsdOipDY1w?=
 =?iso-8859-1?Q?X5YZHYfyJbiponvv2X+sl5TBrMioE6mk4RbgWksY1sowquICIueORTOJtN?=
 =?iso-8859-1?Q?yCJT+6jqnPkzvVC3xbDgs2y29JHHQUXktekSjNHFs9D6gXNXsqKYyxwBa8?=
 =?iso-8859-1?Q?NBzkE+3v7JMZ+6oWADerhvCo8yhqUtgqkS7hsknkPUYAf1jpqEHnscizJu?=
 =?iso-8859-1?Q?eBgcdmmLWn63q38AaQoXfiuZfpj19OT9BM/id3pJFcwZrerUV3GAVU1Gsc?=
 =?iso-8859-1?Q?jMjncnrKnEsw2o5Pcwd8tn+MgK6nx0HYEU9TlAQTRi+B+tjaI+k0seUkBK?=
 =?iso-8859-1?Q?waW3V+ekTS0IFmerUMIXj9JpekJNcUG7dAN3481f1VFquvZ3kKUpJt3hE4?=
 =?iso-8859-1?Q?u3n5Y6edDjdyLXbLdlVJNkEB2gsAqw3DePmUKRS7sNP/L+zUQpl8Iu+hYJ?=
 =?iso-8859-1?Q?BoWQ4H+et0cXEHWWJYmGctvXe1SXcm098r56EOrLeFKEkdUoCWwNNjhau6?=
 =?iso-8859-1?Q?2QiiOhzgXfAtC1FG5ZCwzV2L7iRTpOqBVoNoxjSZQQcYzS7vJXIWZEnkuV?=
 =?iso-8859-1?Q?9WC1h2D0rW9f+OXfDOSAiHnRd4jxLCxkJNn2G4OPa1h0ybZBnprMsUUN9w?=
 =?iso-8859-1?Q?P1tgZ+T+I2u8kh4bBHHCcovEUbQS1RCss9/ud0YHZuTHTV21h7l43/+Hlu?=
 =?iso-8859-1?Q?Z0EeXoR5zqQGhXMMrGBB8LFEX0L0H180qtQ6i4gPENGOCBpJbsN0bNkJCM?=
 =?iso-8859-1?Q?IO1jUx7c7H0/AxpQK/ynWxTuP/XTmzmQi7mvqmAiqy9ibG/fWmhcZDaXIO?=
 =?iso-8859-1?Q?oykGyik7AFAqEiKZJgUZLJjPm8zpvyy+Y76trdLAuSyIIxlaHbSJ3rISmU?=
 =?iso-8859-1?Q?vmZwnB+oE0KiVukL4WZaumR6ARWSuRHvVLqNpFTbm586eYYLDs+EJ6UoUL?=
 =?iso-8859-1?Q?pdnyw9zNF+lu6LOvCtgqKNFqy/DG8GJAyt/+X0D4ZdGlWF+EDY/KK7ppWf?=
 =?iso-8859-1?Q?FaFQ8v5pQ1rgehjxPin3UHWaHqJOWgvKv1ePJCf2KY+r3dPHkzhiC9daua?=
 =?iso-8859-1?Q?KFwQSlie3XV8MUaxx4DDOqI370+N1yg/n3nr/xAYipUam3bRt+yvjT/IOh?=
 =?iso-8859-1?Q?Gbxa+sZPlVSELTTnlDYOpwatfg8AjespBkiDNR3Vpb8SDWBHjEREDafPTe?=
 =?iso-8859-1?Q?L2kldu++Kfp1ImUb4Kr69x9zVhpVNMnupd0AxsRNqAWo9KmfM0ta2Ag/4b?=
 =?iso-8859-1?Q?rIaPuGABVI9kzzs9TefsMnB+AICpSQRASfpqokZLuI09EGb3IW6fyt4okZ?=
 =?iso-8859-1?Q?gk1V0UKkzX+DB0FQV9BoPAYknOexcEJuvQjHyvpeIeqcZlML7AkwWS4z2D?=
 =?iso-8859-1?Q?1+IYm1Idh0lJBRnXds2A3BiXmkamBBtKpM/o3j734pBaJiTNV591Qk4h70?=
 =?iso-8859-1?Q?+d0OR2lW7qAQw+1aK29kKZKWLu0HnEw2Jpd9MqisGsn+iK50InRU5YPalN?=
 =?iso-8859-1?Q?ZUZ9DOT0pj7K/iUi2BvVQSV3qPIIdjV6QkkWDUFN0u4FBoh6/Nil2pvusw?=
 =?iso-8859-1?Q?Ow/1z8wGx/qNfcKEUwfBjzP78MpOOwFrKSbjA6Fj+sqOlyLSIPS4+uJuhw?=
 =?iso-8859-1?Q?AvwkfeUpqQ=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: micron.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA4PR08MB791158.namprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8dd6a8aa-8f1b-4416-c1ac-08df5ba75de6
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 19:04:10.1971
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f38a5ecd-2813-4862-b11b-ac1d563c806f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: RSMDLZMqku64AJxCYvG4OxD9mus/SgN+1N31APALpKe0Q2nW6r+K750gMx9KFHcTWimX4oecB/6V/X2vUqXnkw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PPF4CC872924
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_110415_889128_EC643A8E 
X-CRM114-Status: GOOD (  12.65  )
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 08:57:18AM +0000, Chao Shi wrote:=0A=
> On Tue, Dec 15, 2026 at 04:19:34PM -0700, Brandon Busacker wrote:=0A=
> > The Set HBS column is from a direct "nvme set-feature". nvme-cli 2.13=
=0A=
> > "telemetry-log -d 4" exits 0 on all four kernels, because it ignores a=
=0A=
> > failed ETDAS set.=0A=
>=0A=
> Thanks for your work, I checked nvme-cli v2.13 and could not find any=0A=
> ETDAS code in=0A=
> telemetry-log (get_telemetry_log() in nvme.c), so I was wondering=0A=
> where "it ignores a failed ETDAS set" comes from?=0A=
=0A=
You're right, thanks for checking. That sentence is wrong. v2.13 never=0A=
touches ETDAS. get_telemetry_log() just uses dalb4 when the controller=0A=
sets LPA bit 6. nvme-cli started setting ETDAS around DA4 retrieval in=0A=
e6deb5e877 ("nvme: Enable retrieving telemetry log data area 4"), which=0A=
first shipped in v2.16. So 2.16 and 3.x are the versions that hit the=0A=
-EACCES.=0A=
=0A=
That also means the hardware table overstated two things:=0A=
=0A=
 - "DA4 pulled" on the 6.1 and patched rows only shows that 2.13 read=0A=
   the log. On that drive (7500 PRO, FW E3AW000), DA4 is empty either=0A=
   way: the DA4 last block equals the DA3 last block with ETDAS 0 or 1.=0A=
   So those rows say nothing about DA4.=0A=
=0A=
 - The "Set HBS ok" on the 6.1 row wasn't a direct set in that run. I've=0A=
   since done it: on 6.1.190, "nvme set-feature -f 0x16" with ETDAS=3D1=0A=
   succeeds and reads back 1, and restoring it works.=0A=
=0A=
The -EACCES results on kernel6.12 6.12.114 and the as-is 6.12.116 build,=0A=
and the set/get on the patched build, were direct set-feature runs and=0A=
still hold. Christoph has asked for a different approach anyway, with=0A=
the kernel setting ETDAS itself, so I'll fix the changelog in v2.=0A=
=0A=
Thanks,=0A=
Brandon=0A=

