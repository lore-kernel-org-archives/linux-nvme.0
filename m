Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A4EB606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 22:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cD2rh8XY;
	dkim=pass (2048-bit key) header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=UuHkR8bJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bH/G3UXTlxFqvvGcJ83yKmDFzgVo7FMePz+iBvUahEw=; b=cD2rh8XY78hxK5Pho1b+maFGD0
	iK48H+6aWFj/H7DYUmnJGkePgU0bVFfK/tcVXyYxVuwZW5OXnklLFXHYGC1bazBDUbaIveDwS49/V
	fVyh5nDP3HbpCVkcJm3pNr+JFRuk6dFhA6C/6n6qd/rMAqLF2fFxOzWRWhz+iBO0EbZAG/vk/EmeE
	/6U5aoALYPkuszNpHsWwuBzMra7QAuEY4RDDQLCrEaCLu7ptQr7qSx8TvBgVbVTbyKtFGaKAXSh/m
	v1qy5OesBHHp2ZPaQgapCrrk/Wf8C2InwyWAvlQK08Vx+CXYP7Ey0toBYJM9eX2nUm8h2x8cOb1Eq
	AbbCbXfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc8pe-0000000246D-16uS;
	Fri, 11 Dec 2026 22:11:14 +0000
Received: from mx0a-0064b401.pphosted.com ([205.220.166.238])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc8pa-0000000245i-34o0
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 22:11:12 +0000
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBK729L3795132;
	Fri, 11 Dec 2026 14:10:59 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=bH/G3UXTlxFqvvGcJ83yKmDFzgVo7FMePz+iBvUahEw=; b=
	UuHkR8bJDq5As74fsqyUIKssd0Y1XVuH0/VO+JwjiBTUjVDbkfnrKEGf9iANimIa
	5W/oFHg870ZsPpwV4pdYRrXP3tESQBlT6fWuhWK+alLYitHb4CTw3SrAd/MjEsBB
	Ez78vW8MVWbj92PQ5pqjnSevLOrXvv/MLRtc+j9yKQhQDG97MtxvSV70EksU1ZEM
	HLaNzFEZcldYTEGJjk49cYLKm4JmGl+ndYPKBfdRyAoBdPaOuTGwQAsgZXtejEUG
	DsMIYsZX2kBIdi6jZcOE0PhSdFyODj3m+Cfsf6n55YZyLImf0BD8Qvf3PcZTGQBe
	ZFLiQ4jdZ65zfkcYzMhaDA==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11023095.outbound.protection.outlook.com [40.93.196.95])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jfyf9amg3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 14:10:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ho5z75AUvWEMVef/xPybL4Qz6kxtqE4mww7WxF27kSXdQyqmwXPxD7TjlZZEOtc5agh1ZbQeN8rEB9kG9O/xClvCt8FJPzZC7P93LP1Lpa5NgJskZxFhOVK66HeqRrM6XL/PdubhmDOGYDfJZ3gcDsvTGg5qu0HlJg+WPmQIVWJ3Hw0Yv9ptRLh3CUOjvqLbhDsJfpEwgzGqZSptlwPQg523M4r4Yt22QgLJrfXlwOK+l6cINxsd/JQk4IY2+SvI4f+dD+16yTNXvMvV3sT6PqyAHPgGxCLT3/iJjOMwvKgAXh5cgDoA+lvQD2F+iqPYg6ho7778aH5HMhFbWX76bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bH/G3UXTlxFqvvGcJ83yKmDFzgVo7FMePz+iBvUahEw=;
 b=OmQ/dWMuthmg456On9uIAIY1APC59kUYgYICy2tclaKgC82GgsWW70k9p4f4zA4xl/eL5JEPP4EmDpyduyCT7ulBWJFpbeMWWsOBVAV+0fWmskBXeiPpx1gJWfYAIiKba/oQ8zH7qSaPqnncQoKCCGLQva+MYRebLxrWdPDDLrNbeNEOp0flv7jkuQqddU5IXV6ajk6G5TpPcGne0hO+7GmLXyC2GOp+fsLrGCS9eGrgscNEE3LkctnBwqul59FLZVJf6IoC4IB+GUbf7SqtdCSp2NCiWfDispbqsmcBR3d28Cn1p4b3pfkb2Y3Mt3pGzu6n/RoXMmtDrKQsJ11j3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Received: from SJ2PR11MB8300.namprd11.prod.outlook.com (2603:10b6:a03:548::13)
 by CHBPR11MB286830.namprd11.prod.outlook.com (2603:10b6:610:406::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 22:10:55 +0000
Received: from SJ2PR11MB8300.namprd11.prod.outlook.com
 ([fe80::c5ef:4905:b429:b4b9]) by SJ2PR11MB8300.namprd11.prod.outlook.com
 ([fe80::c5ef:4905:b429:b4b9%4]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 22:10:54 +0000
From: "Amin, Mostafa" <Mostafa.Amin@windriver.com>
To: Christoph Hellwig <hch@lst.de>
CC: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Sagi
 Grimberg <sagi@grimberg.me>,
        Armen Baloyan <armenx.baloyan@intel.com>,
        Ming
 Lin <ming.l@ssi.samsung.com>,
        Jay Freyensee <james.p.freyensee@intel.com>,
        "linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "syzbot+2398b0f6924a70b7de12@syzkaller.appspotmail.com"
	<syzbot+2398b0f6924a70b7de12@syzkaller.appspotmail.com>
Subject: Re: [PATCH] nvme-fabrics: drop nvmf_dev_mutex in nvmf_dev_show() to
 avoid deadlock
Thread-Topic: [PATCH] nvme-fabrics: drop nvmf_dev_mutex in nvmf_dev_show() to
 avoid deadlock
Thread-Index: AQHdhfg6mLqtfb0gtk2U0BoTGn03mLdS4B2AgAWMzCE=
Date: Fri, 11 Dec 2026 22:10:54 +0000
Message-ID: <SJ2PR11MB83004510427134B2349BD78D9D532@SJ2PR11MB8300.namprd11.prod.outlook.com>
References: <20261206-fix-krn-2026-0010-v1-1-2b3188ac1d78@windriver.com>
 <20261208092513.GA2267@lst.de>
In-Reply-To: <20261208092513.GA2267@lst.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_3ea094ce-8c76-406f-84c8-0af1663f74b7_Enabled=True;MSIP_Label_3ea094ce-8c76-406f-84c8-0af1663f74b7_SiteId=8ddb2873-a1ad-4a18-ae4e-4644631433be;MSIP_Label_3ea094ce-8c76-406f-84c8-0af1663f74b7_SetDate=2026-12-11T22:10:54.135Z;MSIP_Label_3ea094ce-8c76-406f-84c8-0af1663f74b7_Name=INTERNAL;MSIP_Label_3ea094ce-8c76-406f-84c8-0af1663f74b7_ContentBits=1;MSIP_Label_3ea094ce-8c76-406f-84c8-0af1663f74b7_Method=Standard;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR11MB8300:EE_|CHBPR11MB286830:EE_
x-ms-office365-filtering-correlation-id: 26232500-490f-4e89-d5bf-08df57d3a04b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|10070799003|7416014|23010399003|1800799024|366016|10067099003|56012099006|261022105027099003|261026140227099003|261022115727099003|261021121427099003|261102123227099003|261009223027099003|261022113327099003|261021123027099003|261021130227099003|261026121527099003|261028144727099003|261022075727099003|22082099003|18002099003|11063799006|4143699003|6133799003|38070700021;
x-microsoft-antispam-message-info: 4g7keJWCqQLlbePKmvHFZTTmfj9cPLHuVK/vTxZ7x/Rw7DTAEzut7RUY6oRVLoI0Abnzt3hj41tEQeXUr/ooMi/klufg8W4g5WPuy0VbUijHO/z/JCv74HUB33S/pL6rl2y5E9WzwB3Vs8mO4bboaxiRYQruZwNqqUUjvXqpjFFP+1HuzM9HsBWVQNCex3iAUTqKZMGEbPxL0Xp2Xr+1a7XDOI5IcE3owy5XoShBQh+PZQ3b3cFp9zQzRGw1yuab8a1tpQ7QfygOkNcZP3y2EzpqHGvJzUTuRXUeLLPk0J/MjfqPIKEo2PHuCYS00Xx9Gpm4DbLi3nq6nmIgjddPCoK356OaLgAvobHtIeYmgHRoyTdIoRPy/zbPBicXzRRhoyMwIcXWZ9RXY2RAVNM71CsTkuOnYbcIHTXDAspTwHmnXfVl6DRXDh71Ud7p6ZfebMtBW3xoUsWcC6nJYsWnsMkTDtEwCvdka8zX4fzyf+lvnsDhAwxBpjtSSHwXRiFU4aHUJjPbG0H306HtjqYrfmYZPR+IJj+sZ9rTdgCMztU3I/iYaSDEs5kEY5hyru2tT8y8etECKtJoShtvDHcG2aasS2GMEPG0i3PN+SKw2cAnCFmjxejKKnjf0FO1wD7YVzaR3gjVPbY5AFSXHiD4akjWlw3fQHho+vNprXKU9bQ7TXiUT5ssw/BncWSMvHSA
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8300.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(7416014)(23010399003)(1800799024)(366016)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261022115727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022113327099003)(261021123027099003)(261021130227099003)(261026121527099003)(261028144727099003)(261022075727099003)(22082099003)(18002099003)(11063799006)(4143699003)(6133799003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?IgpEsOvZr0qBkglabD6rPhJPuJdQAs0kry1MlF+umMVpbIpLF+GUxisuGA?=
 =?iso-8859-1?Q?cYXZimiV69wZf+5c9hDviRxJckVW+Je3EL8AQVaThkqrofd/f8v+VqK82K?=
 =?iso-8859-1?Q?YvISsT3vzbLRco1pdLyzNDt4AzdVcZNFE/1ccqVKS65RM2yNeCRizAHX2S?=
 =?iso-8859-1?Q?GPCGHUwWh3I5ieZappp06MP5WWm4HFF1gbnU9Dthz4Fnlm/HQ+JScITR1o?=
 =?iso-8859-1?Q?6bOXL3dkvwm+zG9nIKr+HqL+3fgK0tmgekaa8rmViw8He8meuly4E70QOU?=
 =?iso-8859-1?Q?TapX6w3MMVoNeQ/1e0qr/hwQWzhkK7/NCzeXp/Ov9w15+LiWZXhnC9Kjdm?=
 =?iso-8859-1?Q?/zzd2oi7FTxyWuFl5mtlQk/xg4UZmJg4XrRYVibPdZH2j9hmLZZo+pBGLO?=
 =?iso-8859-1?Q?28WUlVn6axxWy/jiDJsUDiNUM8eJ2WOGJe4ePkGLNMLz6FSs/s5idxVSSk?=
 =?iso-8859-1?Q?ea5vs/2eHcRfEtjsa3y8JHPK3pUowHeQ+2WvvHy7YriSCnIOqAF+QriUX/?=
 =?iso-8859-1?Q?A25W3NNH/PISbLptpP0ehiJ8jgdfKeDSxticAzX30YRuz4eNnMa/TOFYJD?=
 =?iso-8859-1?Q?tK2SKbsQPGvxkathQc0JfilUo9X8tl4iZs9aB/tKcj2JBfWXJMqMfuQSiq?=
 =?iso-8859-1?Q?HU5MqeUAlfOaLR/i04U46WcgPzobDkbIevumVh9ZFCT/gFSu2g7XB3nnGU?=
 =?iso-8859-1?Q?LtiFzgnNxuIkcVyBWDaw2RXRUq63YrQo/jKcx3bhDnMaIXgQOiGbJGoGnS?=
 =?iso-8859-1?Q?5Cdkyi/dqwimpV/fYa51h8MoozFvmRaBpvBKRKOXLai32xXS/GcOz2TOW+?=
 =?iso-8859-1?Q?N9/Fj2efDzyabZiKjxWjB9yNwkY1sQIvMBNPa/k2zkhXdvZ007yVSocIE0?=
 =?iso-8859-1?Q?kThDVrpZ0QnRcOu940BuCurvduwRmxx+5n2suo7fZ/L7DllycvvQ5nESqc?=
 =?iso-8859-1?Q?Lkjpuf0jLe0JNHVnVbSuwjyOT06iDe0ckYmeMD3T7kOaW6TJdgADvSvcXw?=
 =?iso-8859-1?Q?UsleP72Hf5ERABhvBm4TJFnoQ9GtvVjOgAKxDSxoVV2ziJhEWWvzx5b+2b?=
 =?iso-8859-1?Q?jN8B/5bYSY/UBvK64Brelu0qW7MDYJNqxSqSS1gkbGlmxkIiWHawzzZ+6H?=
 =?iso-8859-1?Q?sQBY4+sYttQJ5J/KeytbC0TmIRoNWolfWfjAcn9Bb8RarETpPyKFQoeXpB?=
 =?iso-8859-1?Q?W9EHiZLy7E69AApcVkSRm1zs+xqUL4kr9qDSfcKMwTIsN0lPCfB0zN0gXR?=
 =?iso-8859-1?Q?afpsTjMVslaAScO57KBteCaymf1q5WTMYU26oUK36J7gphAZVvaM9S7IS/?=
 =?iso-8859-1?Q?6LdUJVAjbeH7kVEEkXr4y/CD9HOiFGg4heAdkeuOcdwgZLvLgnRX75GvY/?=
 =?iso-8859-1?Q?KogtkvwYWBgyztLv8eZMrNMThOeZ+O6H3cm5r1/BtPUuvZQYEJXbSmnbk4?=
 =?iso-8859-1?Q?2v1r+zaRPDvRV5rdBKR1cxwM2E2saUoQ4T99aOe22483aXFgA4ut5aWTmZ?=
 =?iso-8859-1?Q?FJv+6VIBIuTvOmXACKQqrZ6gQwHaR+2fB4vWOkGeQLmQdzcWfC8UFfw4+A?=
 =?iso-8859-1?Q?mjJgLO5JoELVs/0qVB83MFewXB9yHv3j8PIsK6h0xItiPJHhqvlre8h7we?=
 =?iso-8859-1?Q?ACLoBhvKm0vgzEpfxaltus+pvfMieES2w0JTMngBiEJF9qrf/OnY09O7bG?=
 =?iso-8859-1?Q?PV37BPIgdLnZe9vkeOXYEASqwRTLEGF/OGdJjY9jeKApb+4efJunHtbg9K?=
 =?iso-8859-1?Q?Vc7bLJuJLXnHQE+Iuo672mHPMo3wSSw0rAp9XvpLvUS+AMBRc2o4VpQAZ+?=
 =?iso-8859-1?Q?3uL19N7r175S2PoVIXniY9kqna19gL0vvqDAOJFw0cpkGdIhlcWyOfY5/z?=
 =?iso-8859-1?Q?wA?=
x-ms-exchange-antispam-messagedata-1: hYNhokQ0Ivy/sA==
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: S+Du9ob9UB1VAHQDfr3rUcJ0kMtrbtguFUmscsEVBkaneU8CLqviNjTqDRDmftjCiG54ROMAQMfxMIJLRx+vYV+pCZSb41ghjb3mFOxSPb7JYHuieaParNm3P9Iy2QuGD2gIUh09As3MCg2XE4Sn9T/d/KWY6t+z7phuXiqalzEdyw1y6NQjpVk+4Ch+YPDemeaGJWXgKx189nr9cHiUAgAIqvcPNz3BCMxYRose7dYca/nA+JT9RtpwqT7qmys+O4pqKFWZRtqa2ihfdexS3y2iiEUrkeEZqqeQw/x3HhJysAuunoaTcR/+j2U0EuvnXJDfj51hmt9RadXl5Q8dsw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8300.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 26232500-490f-4e89-d5bf-08df57d3a04b
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 22:10:54.8612
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 04CBApLxAvwRyxflAedg4vS/70UToLyAXrTzQRfCxRpEnHUoCAx1Zauci0uTReLyaEBmTwOwmf5xdHrvGniE3HR/Ge3CwfIq0eKdunyptzk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR11MB286830
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4OCBTYWx0ZWRfX0hmzHKpgcrJq
 AjpTFgH1hTbQO6IRBIIQ20/AO7p3umuXjuw7j3SCeRg3MZZg4JhReGuOXbEbdtz/C1IX5hqf0a+
 X8IL3wt/1vzvvoJfZENi6+kN0jb3O1MTU7Ag1shvdQNw260VPpmt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4OCBTYWx0ZWRfX+Cb6p8yCz+ta
 1jdDNNdLX9HoDmQ+v97DTZ1b6Auupiir4mu3+NWaKR8BlhaN8ghC8RifsDPlnS/NOLUTfzng9zr
 ADJyS2mdzqf3L/Hcw38dW6bmZSkzlyBcB+DOE3ZeVJAMZWRkzGBHqEUC59FMd6o/iYaa927v/Yl
 EnsvjLyFLkfnbdu47fI2/msD/v0cD8LHPkCgPWfdvO9599WZ6N2JnAIAHCsIDZzSN2F+7O1QmvV
 5z10LIvyRvuxbpcmNfJfa0V9LcBgfEVD5t3NzFVCn/rnieI5iaHUYnblvon1dZkLUUEVkCZKH/1
 tlXZMM355yB7cv3jf351VaO0L94ikAjkv2OrxfpkUafSYjEgCEn0Bqj0Y818T2U8P2SLRLAH4tx
 wMP4rQKVEW3Z4G7Y/GHkHJtX3WoRuJoMd1sE2VPc7ANhHKNNLC0XiqWym1vstWdjrFLgc+8KZ4D
 zKtg/psQAFW1uqJNBLQ==
X-Proofpoint-GUID: AmbQuGoteZ8cVzmIlxoNoUa2m4_jFUcM
X-Proofpoint-ORIG-GUID: AmbQuGoteZ8cVzmIlxoNoUa2m4_jFUcM
X-Authority-Analysis: v=2.4 cv=APpTTis9 c=1 sm=1 tr=0 ts=6b1c74f3 cx=c_pps
 a=zeqdZPKWhHZd9PAB2DpU+g==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22
 a=iKiJcTA2PjBS6x5JeXcw:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=7DSXWprO3qan6bdL4JUA:9 a=wPNLvfGTeEIA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 phishscore=0 lowpriorityscore=0 spamscore=0
 impostorscore=0 suspectscore=0 clxscore=1011 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110088
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_141110_780900_B5624DED 
X-CRM114-Status: UNSURE (   8.20  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=A0=A0 Agreed. In this report lockdep only bridges cb_lock -> iint->mutex=
=0A=
=A0 =A0 (/lib/firmware/regulatory.db on rootfs/ext4) to iint->mutex -> seq_=
file=0A=
=A0 =A0 &p->lock (sysfs/tracefs) because ima_iint_lockdep_annotate() curren=
tly=0A=
=A0 =A0 keys iint->mutex only by s_stack_depth across all filesystem types.=
=0A=
=0A=
=A0 =A0 There is already a patch on linux-integrity (acked in concept by Mi=
mi=0A=
=A0 =A0 Zohar) keying iint->mutex per file_system_type as well as stack dep=
th:=0A=
=A0 =A0=A0=0A=
=A0 =A0 =A0 https://lore.kernel.org/r/20261123111452.237422-1-ngocthang2710=
.1999@gmail.com=0A=
=0A=
=A0 =A0 I tested that IMA patch on v7.4-rc5 with unpatched nvme-fabrics aga=
inst=0A=
=A0 =A0 both the unmodified syzbot reproducer and my deterministic reproduc=
er,=0A=
=A0 =A0 and it eliminates the lockdep warning (the only way left to trigger=
 a=0A=
=A0 =A0 cycle is symlinking /lib/firmware/regulatory.db to a sysfs seq_file=
,=0A=
=A0 =A0 which bypasses IMA via kernel_read_file() -> seq_read_iter() anyway=
).=0A=
=0A=
=A0 =A0 The only standalone reason to still drop nvmf_dev_mutex in=0A=
=A0 =A0 nvmf_dev_show() is avoiding reader stalls on /dev/nvme-fabrics: rig=
ht=0A=
=A0 =A0 now a plain O_RDONLY read(/dev/nvme-fabrics) (e.g. libnvme probing=
=0A=
=A0 =A0 opt_tokens[]) blocks behind any concurrent slow or timing-out=0A=
=A0 =A0 nvmf_create_ctrl() connect holding nvmf_dev_mutex (in a quick test =
with=0A=
=A0 =A0 a 3s stalled NVMe/TCP ICResp, read(/dev/nvme-fabrics) stalled for=
=0A=
=A0 =A0 3008 ms on v7.4-rc5 vs 0.11 ms without nvmf_dev_mutex in=0A=
=A0 =A0 nvmf_dev_show()).=0A=
=0A=
=A0 =A0 Would you prefer to drop this patch and let the IMA fix resolve the=
=0A=
=A0 =A0 syzbot report, or would you like a v2 reframed strictly around not=
=0A=
=A0 =A0 blocking /dev/nvme-fabrics readers on slow connects (dropping the I=
MA=0A=
=A0 =A0 deadlock framing and Cc: stable)?=0A=
=0A=
=A0 =A0 Thanks,=0A=
=A0 =A0 Mostafa=0A=
=0A=
=0A=
=0A=

