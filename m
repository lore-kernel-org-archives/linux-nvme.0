Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E127606A32C
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 01:44:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fKpfjKM1;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=pUqf6OMb;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=nCSgQAic
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Message-ID:Subject:To:From:Date:Reply-To:Cc:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YG54sVvsroztqW6FaLd+Yv0YvUqLDG/1YQP2wpniCfc=; b=fKpfjKM18RSBoXtRvWsmtEhzwI
	6KWfOakKy1yAl2f/vTGvEI4rawHuEJSe7CDPtLM0hE9hAaMQxjsAr1DgV8IjyC50zO4UWNaYF50zW
	fMWSzWruLr8DMbt211chOk5EoY09miPAq5d42c2t25PSUtdHxNr6FsJqHH7OgW3m4UavzCDQTYNca
	05GPCpuseIJu9utJOketax5Js5mx0wqZuOghE8Cim/2QpnQTOc7NAtCXDmaYnVdTL1Mz7YdLD1lMj
	aAe2TN6IrleEdmpACMOJeDJnpy7K3OQWQG3vze+j9uRWgcmqfwhzTHnj+/Ijy6iPsDXluFZAde6aN
	BmOG9TRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhGph-0000000Gu80-1Qxn;
	Sat, 26 Dec 2026 01:44:29 +0000
Received: from esa1.hgst.iphmx.com ([68.232.141.245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhGpd-0000000Gu7d-1ako
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 01:44:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1798249465; x=1829785465;
  h=date:from:to:subject:message-id:mime-version;
  bh=TRsLIcDv64huhpeM3IDX7Aq9zBlRyZYcUij9wVeMlaY=;
  b=pUqf6OMbtsyPe790Vs1lNcXv8JxKCI+oWH9hEaaT5nQne8QRatDt1i9t
   tGxb9g/lYscuiIFxqc9zBvH8YQd2CI0g1ojeBpHR1x2dizHCT1merWZWb
   bNNx56QHhIludch3jrLb8Pa22cf0pkDJsZhySMKs4xXNaxsi5IJj+Ustk
   cyej6lGOSB4sIoqqRc533/tHy3dh++t+XsTlATi7OJK5VB9VA3pGxDwG6
   SKl6MjDdEHqP5cZGwTGDFw3kX07kszbEyD4pGRGs1IrpsLQwxu1T2oSmg
   cNr4PuDzrXIsYkkf+IYrfIi6byQ43kmWugIFlCbXGgSREjlOX8h1m4cYb
   Q==;
X-CSE-ConnectionGUID: FduADEV3TnqQea1F6Ul70g==
X-CSE-MsgGUID: +geNNzYUSfyCh56GCPAy6w==
X-IronPort-AV: E=Sophos;i="6.29,127,1794844800"; 
   d="scan'208";a="164283706"
Received: from mail-westcentralusazon11013023.outbound.protection.outlook.com (HELO CY3PR05CU001.outbound.protection.outlook.com) ([40.93.201.23])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 26 Dec 2026 09:44:23 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UHP4/YljAC7BL9Es/fUrsuEzy4C2Sp7aMBf8Q3AdsxZObhxERiyiQaGTOBd1GEc3Qg+IzlNo/flBwJDaCUllhl29mP3jY8w7yBTp0ssTAgCzlhmKOR3L6Mr5cPOw7d0ds0+U4pw1+KaTzfSefC15m4MwQ55fXZ6O9pYHzQJg8F1/E4LU6o4mBHUIQdVJXbuGrrgPArAV09mtg6yHOslnpLJoZu3adzwRsPChsWiqZ1OnZE9+78kMhmNAsbEr1M5YtRsI5PZMMoKnp4eZVvoLHLDvUufABwVPGvHJptRx8yVjHoqmQqD/PmvdILo1uJRY7bBaicfK13LAAl+5ousZOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YG54sVvsroztqW6FaLd+Yv0YvUqLDG/1YQP2wpniCfc=;
 b=nf8YMLprM266JBX+259HdxYthMwQDMieITwUK9fGzaCZKgP0nQ3frdoirpnhF/fCdcPYQmHLSOd95cE/8Frpa/6yrHuHvco1Odgrva4gRfnjaGhiVZUGqBnsPuJLK7n6ek4VUzXzz28qn0bfuwB/sCfrNdy4s0TvuUxkZ+dw9vs8iW0iIP/MDk5Rji+cYXdivR5L8Xy9ocJA/Mw7Pl+SWRla/KbOhl84T2y8IY47XW0oLpvvbWUVmxCyYDMgbV7NLswAH91d/fJrilPWebbvdEuvXo54En/QhlEPGNQj7JJflhL3849OjQ11PdfnmmHOJlDUQgfyAkvNiTeGUTUOLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YG54sVvsroztqW6FaLd+Yv0YvUqLDG/1YQP2wpniCfc=;
 b=nCSgQAici9WfGE/hfCBb0+NVeVkGxutpxwG32B6V8xPvAbTa1SFSNVdp+jASHxqFjgL+pidvufjRLwvF8tru1dKGy/ceUFZ/2AVnlma5uwoSXjG1vITCnNNaIIhmZbEO8aCIwJEQLv8r3KGBW2oY9UsRqidhxxcGO06PLai9SSg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by IA0PR04MB8892.namprd04.prod.outlook.com
 (2603:10b6:208:492::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Sat, 26 Dec
 2026 01:44:19 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%6]) with mapi id 15.21.0755.011; Sat, 26 Dec 2026
 01:44:19 +0000
Date: Sat, 26 Dec 2026 10:44:11 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>, 
	"linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>, "linux-scsi@vger.kernel.org" <linux-scsi@vger.kernel.org>, 
	nbd@other.debian.org, linux-rdma@vger.kernel.org
Subject: blktests failures with v7.4 kernel
Message-ID: <ay8boX5j_rienSzB@shinmob>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-ClientProxiedBy: TYCP286CA0034.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:29d::11) To DS3PR04MB10053.namprd04.prod.outlook.com
 (2603:10b6:8:38f::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|IA0PR04MB8892:EE_
X-MS-Office365-Filtering-Correlation-Id: 3bd6ddde-6b5d-4567-a2f5-08df62f1c180
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|19092799006|366016|261223233116899003|376014|1800799024|6133799003|18002099003|261009223327099003|10067099003|261009221227099003|261009220027099003|261009223027099003|261021121427099003|261009221727099003|261021135927099003|261028144727099003|261022075727099003|261102123227099003|261026140227099003|56012099006|11063799006|261022105027099003;
X-Microsoft-Antispam-Message-Info: gzl9Lwx4lNoXwrakpvW5w1700iwpBJT6pIeojktl6Sd6RRtq2KHpmwYdthgj8HbLuskOLHZc4xVLLcgblo22g5UCA0/1CRnRAP2huuUx+wwVNaNgn6m5kI/mgWycK7IBU4MvBmBP+ePXpVTYfYV0qa7f07u3NFtYz5y+6BgQ9JoLjZMTN74/CAgDex4MbyJDxFMF6bvRBkgXWHSrO5DOce2NAPqWYud6tvLUVsrDkk1+wDqiuzqKxz0Wj/EghgH4+KCXTJQEn25ymiaXauzxcBZZD/BF0g0eWlOIunxAiDFqAn26+PCXExOnb9J/SV4/NwGnV5uJe4IPeqVneiGVxsgm1D/DbpYXFCdBJaCbPVlFmMYCsnBAoPWNXXQs+xNCCAnbZN4HEurLPf0cBr18sKtz37ckcT+0llg/bdhZaGOB1Wu+Vi2JvB3TK5uo8HBT79vW67HFIPZSrIxXa5Kd8yQjdBgj4ADDTXNkEypokSOajyPxYSN3x+YDz1fEvzFPS1+gRfw6GTIWT0e2Q2he+zMh2WehsR4PIzfaKQIO1UpzTVebvwKEMb9lEjgnUg2oLH6xiwabtOT5+YyiWsOdoX0D6Nx7A0129bRkbgCNx4vMFK5XtFWYyONHUUjlYKPc
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(261223233116899003)(376014)(1800799024)(6133799003)(18002099003)(261009223327099003)(10067099003)(261009221227099003)(261009220027099003)(261009223027099003)(261021121427099003)(261009221727099003)(261021135927099003)(261028144727099003)(261022075727099003)(261102123227099003)(261026140227099003)(56012099006)(11063799006)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?G36wVnn9cBMY2VGHRjqLO3XHAx1GbRPY5wv/arwU1Hqn8gADW33kFsHr0eHY?=
 =?us-ascii?Q?KnmHBocOXJyzvhSmeFTJKyFoo9Z91hHI2Htibh10sVJCgZhwhcbgmTBhqFaO?=
 =?us-ascii?Q?h+nbGx5FiugMRwX59ijumysOGbtzaOA0A9D9WWyhjFFKm7RnZ3HQz5PDyFvc?=
 =?us-ascii?Q?IHiZQozK/UOagHOD8+flE6NaB5GsJgOiu17PGQenzN9nT0QyfNeufa7n2ygQ?=
 =?us-ascii?Q?Ga7BKTpCoWJdpr6iDBXiZb8Psd5M48FCyn0TeUkOfqKeU1d1/3pLnVoBDvKF?=
 =?us-ascii?Q?ra5cN55hN9DG4wktl+6UV+nHreD29n+iMXVgReCqeeL9HXOPB2RWbY+p0Sos?=
 =?us-ascii?Q?+hfDzbWkwQSgsAEx8CGIjWveOjIwu9q6mUj14oIgeZjuixSsczoTRlqRSaE/?=
 =?us-ascii?Q?EyQiy78IfLH7hmnJHhNv5zwNkBOb4hPwFHTN4xbvn/xQyXUBjPOIJFQ1HUdu?=
 =?us-ascii?Q?vMHJo7gbuxNqwgQNCpHnnhcQeSn1DdIwGyLJCdDZ856BKsgOBtqR1eTz8ZAM?=
 =?us-ascii?Q?6aDhzaAbu5sUTIJqDjcebtFLxRr91R6/63YyDZsEm5fVw54FAq5Pu2syfvFf?=
 =?us-ascii?Q?efaFRnsKQaGBacIYFWyDQ+NbZSxvlzYEqWhqJRsB8dnk4oQ/rQn18Ex4q9B2?=
 =?us-ascii?Q?Sg5eFcbB7SFcLOcCw917LAtl9/+xYY1yPL+8xUs4QQsDV7Prz76tax5/yJUB?=
 =?us-ascii?Q?GX4mQolVBOrh9kOkn23VqF/m7wlI5fjqMRxc7ITRe4jQM9mwcWb1SwPvkDHU?=
 =?us-ascii?Q?ZVf/YD6ZWIkTJcSBSfJOosuEB+YKfD9ffkjX5woTmERvQ4AEFIQE6NFolxaU?=
 =?us-ascii?Q?+hFBRUoE8VvH/hYml2gRCLMHBtI40gMdjFaQPSt90E0ff5XdqIua9Kf7gT3S?=
 =?us-ascii?Q?Gtrtg6kTA3+NTlC9RynoWGB6sRMDe4NTOuXOHFgbSTIaUcnxwNECu4HItMfk?=
 =?us-ascii?Q?vCxfDrx8iYd3guxZ+PTv9FXK/r2WajCBWQKEGqvfWFLAwEjaF502V5kxTzh0?=
 =?us-ascii?Q?2Dc0UwR66TFyWcFuaKPI+ynQ3tfTTgBnDOjQPTxyFuqb4+VSJP0Thp7AJeZH?=
 =?us-ascii?Q?MsPsiHveuUYcWRd3KIjVPxk4w+3pAPk8ePWACoELtkqVNCOU984Wk7DwNRgK?=
 =?us-ascii?Q?0SzHUyjPTiCT2vXDb8nvfROEgl4J7F3i2fphcTSiwJZPuXnQ+XynU1/bkVOA?=
 =?us-ascii?Q?yfK4rK+Y1xrYO2A/yi5OggcG3D+gyy8th9zXbXihKW6B8vTw9s3Xzxrov8FA?=
 =?us-ascii?Q?RtE+NiDqdwgUuXyU9ITlHakRvao0iOuB77bfo+DEWCt2metAs4zzqYh25psz?=
 =?us-ascii?Q?EkABLm4KqisfV5T1y0S8G+vRbwgrBmBMUCqTAGWLAKmw4BiMExQCVi2/eiDd?=
 =?us-ascii?Q?4Vo7XM6N/07q5O9G5mkXVV01wchBWmRruuUotmKM8XruDgiBuGCEMOz0XQOc?=
 =?us-ascii?Q?gu33pvw6EN4sOOdzHsFNmcMepftCTiLFodPVIIbVZ48UNhv+mRBHfEMNKiAb?=
 =?us-ascii?Q?UTgziYwuGS0Z+bQM2HJjhLKPcifYr+WRkaXW6M+g3Xi5zljTFyHw8bSzy9Fp?=
 =?us-ascii?Q?1J3JCdYuwqaz9ws0cJ3CM1AoKCgYFn0dKE3fZjvZw2wY4wzGOO7XnGiXSDxV?=
 =?us-ascii?Q?P2UGPAelYbgx563i8+yjCvZR4btaq13KjMj6WSAXAA6njkyAt2iYieIe155p?=
 =?us-ascii?Q?2blI2EtQJH84374t0U9s3PIJ9qHT5jgnY2fu3nJqxujIdsXB0tM+Ud85llfl?=
 =?us-ascii?Q?BUQl4tZQsnvqRp3WldaS4M/snn8WrUo=3D?=
X-Exchange-RoutingPolicyChecked: RhOaAly8/SZHD9GUUe+4bfB95WPK5sphYumGNCzptpeCBX3YIRyEdatVvsI0q6ANjXwbY83ESN8YnU99Zt1c2pZOEYnzMbel5iftE+5DxO3P1O2hVrI8arz1ZURtaMpKfMPS7UlyvZ0OMyQgV+3b0+X55ky2C+HSmVLMUHryb54X6dImC8D1VhLy8tdeZoL7lQDTRiMM2NXAkL+AIRJcK4Ak1uJs61BpnUyQ+K1DygvQieCkW3MRwPmDMfIfophEx0Mhv9TToIqcDAHB76ImUPUJZBuXFgw6sHD8pVpcSN5B0Fk7aOOVULRUMjMZNFYtl1xeboZokTqIwPcESC0zAw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: cscHJMutxOlKziou0RKlLBaQo4sxU5WzXe1sQUBj0u1XbEdfK4zHah3/ZY9396wEDzy6+g/hdR35hg4CjqQ/0o8CiHagOSL9yoSA1CaE4U397rIM905UMZUYLL4ECZrF0z8KiddS16LyegKPD3uaiB4N7YtenNBUqZNgEtlruSvcQcvuhJX319uoiK29nj0LQDrHviqOZcYBX2MN+VEG56XesfH9P3v4tKncWC375el1/DZGzp3AJzANpc8tKllXQkoKUCGUZA8FHJSy3AKJvK52brFmDtm7Fyp9exeG6aO8xx9NmGxI70hJYWOGjC04jZIkDLvjQHn7CPplzrXgnp7oa2w3KKGLmrh/Pm/BaBMbZ9PLuOkUOrxrlGpWB8xXVAsojvXI5Jjh30SUkQW7vfgfSleAJd8h3+aydgDP3dLmUWJPW+TcKOizfs8DLQ1VyY3ILtcKkThuw1vfMHtd6rKtpXDlcvi2xo/Snvb86gu6c0WZGP3DINsABEsAQqTajS8Iutv7c7vhK4I+srVISGVpQgwq9ONzyYj0fd5N4bCWNPhggHcaICd290AthSXG1NGvW1goYH/C9QU5RRljzldOncQDeMHPVKMLV9N4PsuC3c0HOArEFPpNGIsatRgX
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3bd6ddde-6b5d-4567-a2f5-08df62f1c180
X-MS-Exchange-CrossTenant-AuthSource: DS3PR04MB10053.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 01:44:18.8103
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3CJnB8bhvwtcODt2rF/cUpTHDgf0Y/GAIT09w9jJZXHH72pEc8sIiLE86BzXHOTk/a5BZxHV07WRBtnWNcPmLAii25cs+bPqhzYgEiVqgA0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR04MB8892
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_174425_448426_A72694BF 
X-CRM114-Status: UNSURE (   9.47  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

I ran the latest blktests (git hash: bf3b597fb2a5) with the v7.4 kernel. I
observed 4 failures listed below. Compared with the previous report for the
v7.4-rc1 kernel [1], 1 failure was fixed (nvme/037 hang) and 1 new failure was
observed (nbd/005). Fix patches are available for failures #1 and #2. Failures
#3 and #4 need further work. Help with these will be appreciated.

[1] https://lore.kernel.org/linux-block/avBz7uOGYo2y426_@shinmob/

List of failures
================
#1: nvme/004,031   (rdma transport)
#2: nvme/052
#3: nvme/059       (fc transport)(kmemleak)
#4: nbd/005        (new)

Failure description
===================

#1: nvme/004,031 (rdma transport)

    The test cases nvme/004 and nvme/031 fail occasionally for rdma transport
    due to the lockdep WARN related to the two locks nvmet_config_sem and
    &id_priv->handler_mutex. I posted the fix patch candidate [2].

    [2] https://lore.kernel.org/linux-nvme/20261220024133.2776223-1-shinichiro.kawasaki@wdc.com/

#2: nvme/052

    When the test case nvme/052 is repeated several times, it fails [3]. Nilay
    provided a fix patch [4].

    [3] https://lore.kernel.org/all/ar30Q5H1fuyFtDwM@shinmob/
    [4] https://lore.kernel.org/linux-nvme/20261002070249.338225-1-nilay@linux.ibm.com/

#3: nvme/059 (fc transport)(kmemleak)

    When the test cases nvme/057, 058 and 059 are repeated several times for
    fc transport, a kmemleak is reported at the test case nvme/059. Refer to
    the kmemleak record in [1] for the details.

#4: nbd/005 (new)

    The test case nbd/005 was recently added, and it triggers a lockdep WARN
    related to q->q_usage_counter, fs_reclaim and q->elevator_lock [5]. The
    failure is observed with v7.3 kernel also, so it is not a v7.4 regression.

    [5] https://lore.kernel.org/linux-block/axC0sbhx9y1UCNyw@shinmob/

