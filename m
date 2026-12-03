Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 483C9606A322
	for <linux-nvme@archiver.kernel.org>; Thu,  3 Dec 2026 23:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d18WbVmv;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=JjCjweIu;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=NA1p+dwN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6xqG75GMsBWrwuIoICUSMOcty0l/JCZ82g+xdfY0NwU=; b=d18WbVmvFxiHfg8wisYI5wmk8z
	00x+3XIi+KmVP5XZV8oyUJBRw1VdlFq6D4B40kSymh7gAiySs7TWxh4qlCCkWUvfKnRIt+kXYPxax
	OcUUsaIaKwhUz8rR1n0ernpkw01CxTEB+l/fPcAYOT2jzmplNUOoYNvToVmkg/BiPi5htsuQCfP+v
	cF3s2NXwe5OpbPzYO0mElvmr99ZGS31WCxISh8GY/6nOzlc90KiiP19sX3HsXt7Rxc0ysE0wc/OBs
	dr8/i/5eEy5YFQbD9c+Cw8F8oPEb5bMq6bq0qHWoQPInkHOqNGEx331t8IGmOds+we4vU9n2m6aSy
	xg6CCrCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGfT-0000000GCdZ-1Lrq;
	Thu, 03 Dec 2026 23:56:51 +0000
Received: from esa4.hgst.iphmx.com ([216.71.154.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGfO-0000000GCdE-12qb
	for linux-nvme@lists.infradead.org;
	Thu, 03 Dec 2026 23:56:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796342206; x=1827878206;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=6xqG75GMsBWrwuIoICUSMOcty0l/JCZ82g+xdfY0NwU=;
  b=JjCjweIuAbyBrRbYYogFj6KW3jn7c9rZudsr/gXVzIkDlmr2H6FBISNt
   US7emMyLpyUqbo01eY7Ter34PHohcttjuM3ptg4rukVWksPAd8aR3gZmO
   MkPive+LmN/ZoKIED+Dl8XHTF42MQa332Uc90iwBEAxue8kRvj1RHAv4q
   WRaWS+nV8NIccLTCMBeREMqEGmV0Ev4tHicgo7R79MsYF/VR7ZIg7WPCu
   22KbWsF+tRz2pwtgo7OvqQzzPwn7hJHcEXyua7W160FUFL5iomcAciIp8
   h8WinYtlFhp7Gme+C8ADAbjBi+xdMnbbFfAtCiKHUBEW363YJTnWc+CfD
   w==;
X-CSE-ConnectionGUID: KYmJgzBVSEKCBfkEWyMG+g==
X-CSE-MsgGUID: HgE71BVxQdm28XXJdLkgkQ==
X-IronPort-AV: E=Sophos;i="6.29,77,1794844800"; 
   d="scan'208";a="158194717"
Received: from mail-westus3azon11012063.outbound.protection.outlook.com (HELO PH8PR06CU001.outbound.protection.outlook.com) ([40.107.209.63])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 04 Dec 2026 07:56:45 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lpja+G/zZjVyjhB5oW3wPZVFsYWJJ+oESS3IUsEmtfXwG3R84s4wvCVAQCaEUjt3g9P5tpSmrOkyod7m14GSJV28A8cxeHBoKj7qimK/SPD9TGWcLq4bgJwiik7+jqzjPdu2qpkaym/+/YwjNOQ4kTs+V5RVVntPWh2rsBfmWnPKyJlpUBGxYTDBlHlXllTVJtdUXkJYDkMklReBFDEQJ2cn3vXUN1m6l8vOnB6eJYR+11/3aLbT7ATAFf9R1wrMgHu8tUiYbyuyxQHm5fJ5VLSRN19plfjOpAgysdvXH+7QbjDTFBYpXM5H8M22jCaq0LJ9EBZG/SItDEMM82cRsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6xqG75GMsBWrwuIoICUSMOcty0l/JCZ82g+xdfY0NwU=;
 b=A5VIwz9tkv79sSyMKbv9oqyTrcmcnvmmtAksgZXpSwKuVOo92ML1s/ZjN6T+dvZ47WwZt5CHTRWS2oH3JVHGMDuW8l/8GOFjJRVe/4sSDeADal437VZqXE6eqaM6Ilk3Bn7xhvwpEeTcmuLitxqfstqrmrV9PwvHJidqfwsWO8Y29ibdz5bMvfw/SBJ2hbpR4Y89HkxQCWay3sL5Pmc9K4ob0iHBUL8S7sppuysfRVJ94nl/dF9ENN1hCuQNXJ0Pc5qG05sU7Md3XOLGlSsRUs3diKsDFE6Ocaf4FnVXq5OwYwu3cDXU4A/wlQuyTexp88MRYzQqYAyx38iP5syzNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6xqG75GMsBWrwuIoICUSMOcty0l/JCZ82g+xdfY0NwU=;
 b=NA1p+dwN8wcbfUmKXBI3hz3nE0rKt0iqby6oYlr7R46AtlBzwakwE/HK+196pIRQlpZP/Grc3vYM82Td9qB9jEZYc0Oh4t3KB6PqlG+7MLK6NHza+XXO1+hHf0tCdrGEC9QzRpqSikOdYTwJuvKi2UBgse1FzPLWjQNnqdK6+g0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by CY5PR04MB994236.namprd04.prod.outlook.com
 (2603:10b6:930:123::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 23:56:43 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 23:56:43 +0000
Date: Fri, 4 Dec 2026 08:56:37 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: Daniel Wagner <dwagner@suse.de>
Cc: linux-block@vger.kernel.org, linux-nvme@lists.infradead.org
Subject: Re: [PATCH blktests v2 0/9] nvme: make NVME_TARGET_CONTROL work with
 remote targets
Message-ID: <axIBfqxRwvuCpjLp@shinmob>
References: <20261118-nvme-target-control-v2-0-d191bbbf5dd6@suse.de>
 <awo9DiUGqtD2JESi@shinmob>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awo9DiUGqtD2JESi@shinmob>
X-ClientProxiedBy: TY4P301CA0070.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36a::8) To SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|CY5PR04MB994236:EE_
X-MS-Office365-Filtering-Correlation-Id: b06d8684-305d-44b6-6bb2-08df519914e0
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|1800799024|376014|366016|23010399003|11063799006|4143699003|22082099003|18002099003|56012099006|261022105027099003|10067099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: BTzX/m3twr+KiLmOkN/K1vble2w1JomYcndwv/+LnTqgmymvUBAgvWC7edmU/Z+DEFVnnyyvtA5o4phW0L+wdovReOZ/zrfoWQi6UTdUPadMsfseTGGLeqxBJD69jCgrMQrMsRF7/hPiRNL2EZsHob9iZQoXbiYPSpn7cejhOWFMJHeT8Mi4ORCFPaoA5BZibtWfXW5MUxJGziBPJy+7byZruCY2n9WpGPQUZzZo0V0FwNP7/BbsYa7dM41785NioLWPfGQnFqTjglWUxqDJDNHm79WjxxAUIHFFaW+LofKC2sY6T9QeI0iecShXcHl+kOuDbHV/Oj2RdTlqAbrDH9QOVRLPF5FxrOJbzHYmmlWQ+3lr8eLneu68yfycRpkYsClGmi78fJ1FYziJlfsWXV0wB58zaUElEd7a3JvqlMb6DS2oMXC+VFIyYq2dczmPTwFz9E7H7Jd5dfyDJIAXoClcDkrdFWpabySl8mHvc7t6lPfq+lrt+AnK+701VnbGfM6tFUK0FRbFL/FM8dvGxI9vVKainMpstWHbrpcJE+rV1RgtmItiCd+bxFybvjhL7kdBjveZvBXdQtOj3Fptp0AF0mRY/SiJMuO0r8yogPz9ThAaPps73q02jo/rFwGWRF6WMiaajCnCIsWKctniZuKbGISy7h6IXRFvfDvLaic=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(376014)(366016)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(56012099006)(261022105027099003)(10067099003)(261026140227099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?EBhT4XS0kC3q4bNboshSkNeyrtPHnHSjjBaULeS1ZhFpwD+F/ZQzUjhnG2kD?=
 =?us-ascii?Q?65FFmMtd3Ttr9/NSWlADbKQS0I3qA/2iuUppcvEjsFmIJYL+IhM2W1SgQUjb?=
 =?us-ascii?Q?dP1eMUXDStzb4KXbv3hwoBvCeCzixy3gCzJmhoO6xEG0yZdcS7exXSFq3/K5?=
 =?us-ascii?Q?WyyJNtghL/qa9dqpize1l665XGEzpgWhYHvUjDsHM6VFKcnQmMmKcOGw+SQ3?=
 =?us-ascii?Q?raIZwMxqS2gyn00jmLn3KeWWb465pVf+8GYQYTNZjozp8zaQhHKB/uWSCBwM?=
 =?us-ascii?Q?C/tejT8IN2w9lyHkkN/Rza6la6JUFLLlahGm2rN3YCeHLKPkebhn0DqY7VNq?=
 =?us-ascii?Q?GlTxoe/Jq1JcWFM6a6WEf3OFnUmjxmC2H2fNhzZ1G4edm3qOoSGmlAW5b6z1?=
 =?us-ascii?Q?wO8rfxu/UKRhSnxLroBGfLp2VySOEz1BuZbC1KZ9hFsAMVHLWMQfX9Bv5iuT?=
 =?us-ascii?Q?qfdY8Ta3UfWZcmad+er6eDMJmBssP8wzqjKSVvix+IhRk5mJegR51YkcsWeK?=
 =?us-ascii?Q?A60nmWfSZAxgcgwWB/nIG8Yw9AeOhfyG3Tw1f0SaBlF58BGYCXPg4K8G7BXf?=
 =?us-ascii?Q?WCnLxwFCCKJbqa3BcO2xOUjeFhMOgJBCnvY6XXmXchA6pldhm9YTb17VehWj?=
 =?us-ascii?Q?eVVkcwK7evN9+DpD8rLbOB5/x/jK8gSo5/KIsXKQ17KQ2kVX+2CQyfQBOq2J?=
 =?us-ascii?Q?pCzRkOmU7FYt67QF3UJ0GnK5I4IqNMC3MZFazwUaxBf1OvsWV82UINSGLdQn?=
 =?us-ascii?Q?oj5c3h8QZBIqNId0y177WD98RaKLlL7LJw3d044H4tFQn2L/n++wy7UxrKVs?=
 =?us-ascii?Q?z8VuPPsKfX2gTOIX+as8ysNSBgXI67waj7O7gDuGR/UDWjLKNhxojAwuSef4?=
 =?us-ascii?Q?LKs2/HRvRFShGVtMDOoYL1Uo3eETrbh9TFZOhLfyN6C9KJL9SDMzrAWvIFkQ?=
 =?us-ascii?Q?8UazKKw92iCakOqD34wOKl/rd4jQhrbMdd2ieHRBkgAgrYkriDNVuI5fPJKF?=
 =?us-ascii?Q?KZme2ZnXi0bAbIjSRsxPzNBqQyrbs12ssA8rhC26gzhoTFo/25NEzA/nxk7j?=
 =?us-ascii?Q?H9YA2OOB6YsCZsEsxMPyhtzBa3TbKDhCGUJ+VuzEsTF7E3g969MF47hdbYiJ?=
 =?us-ascii?Q?WnHDA43ggoLZN93T8K6Tcy8dwcmSGnUZNRLUJ3StZTGPS8I2zczXu3j5FOMf?=
 =?us-ascii?Q?EErLkgJKFdjbtbH7hc+jnZoGgsw5lrl4/4j79Nz37e2N4v56XzfYVLAlvfhK?=
 =?us-ascii?Q?pBMZogfXefct76SmBnY/h5I+DarO8eZrY6dd2dzHKMM5/ngT1JQk8yuqW/CE?=
 =?us-ascii?Q?ZhM/ZA8/cEn6A+k/QIBi23tUvU0i4SKXYEGVDD37+2pQT3AKR6lRpUu4UOx/?=
 =?us-ascii?Q?0RMq6hyGv5o/2cRJE1VPT9SByF7EOnkKwLoDNG55rh74Bx6BbGm0EgD4a6Gt?=
 =?us-ascii?Q?lasRJMwRZEsH8J/5EAu4cg0kaePkravHQz9kJ7tCAo4Rv1FoedQksS8lm67Z?=
 =?us-ascii?Q?aJr2EljA77tNr9kKn83T9GpBdMCpDa6eiU81GJay+SLsrt18oGhRcB4oJAY3?=
 =?us-ascii?Q?jvIo5P3/Bbzyb92WJ79uaotjw1rhz6yYaNdbtXaFPKa6DgX241Jotb6fD3QR?=
 =?us-ascii?Q?1NpOAR01zHJ6g0FLnssTib5W9G64VXVKwpkTrc45A/vO3y2oeUNVQ+C34iea?=
 =?us-ascii?Q?rMXM/WE0l1vG6aDwibiqdKlNnyl/WMDOfM6D3YK4rZ2za3gXoR4gG5uvmYed?=
 =?us-ascii?Q?OJSXc8ar0B6Ddbr38rWDjryPHICCWGA=3D?=
X-Exchange-RoutingPolicyChecked: bGDVedG5wQTPDdRu7HnRwrGVNpKoI8/JGPebE9PKog2w0wqLsg8U3uGy8RPT+82VM3QScMe/zflJbxK/KaSpuaSLQK+Yg3jhCUAZVrYoLbT1S4RONJZRjaSYmxoV9YJ4Ah/KEmVgVesNObo3e2nRMZBOspfdLZQH23uQnIQf0iNg5Hl+0tmVrjRsyylD98B+mIT644k+3U/s54tLSoDXB1q+xqzJLwDooZPPmiPrsPRJYTyVoXu/EWU4B+knx55R53dUrE6GSDQVDPlaPXSlaRp0FtkeDuagzlocQp5gL/B8ipp7mYazTvOWjlGD2S+vgf1HC4IRGU59RlDai4cEZw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: xoQiIiFHx0gfdkAaavkaXqacQrJq9GzdGX2nAPpnzO4X/wnNrV04eb6ie5I2vPMWoD9lK8UJKBk0pp3D/bOrX1avBAbViOWH29eC+N36XI1L0eJWnbp66ovPRJEQ7u1ShNgvXi2qMWd/NtmdE7ZYHgKJH+RXVFm/Dq4U+TdEd59ETFHieqCJnPLznXOlkFQayqRQPKJpso+JqcUqdnvhcjKX87pr9HsvgRz8EVmVvWPF4+iAFAWKopMjIWDdCdAo+HupWsOmIZ+jZKXXnllQoZsUs/4L8mPIXmfcJ8dBRAxFFKKeHV64rhYih5wukQ6WBP3c29cWX5YFcpKdixQrE7Tc2KKhH80vXeeIbO2DEqbJ4X9SdJ0qLqTu8tD/Jyy2T7BqYxFTqEfasujOdnB5esUUvbqBwJWl+9RRWjvsVs/fVFMnYrDQ30A08pwP9ul86ZE5VLQU7u9V0iiJCrI7F6r7AtPTXMlBi16xozazNVdhqqv7+C5Zzb0pYi7mX1FxM+VpWnN8s56YxPAbp1KF4kT8617FVHMDhJxSB4diK+rdI66rEqOYFHtzK7wTewEl6GfnwagNIZOmP9sgufZ5zEnS116R7MVVbaZvRS+HmSWqZA8Os6G0dnGtozdESOqe
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b06d8684-305d-44b6-6bb2-08df519914e0
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 23:56:43.3034
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +timNdHs1LQ1edj2+LrxkHa2phG2v7pYYow/WAH7HbtIBwyi+HQ3+64bZ70jvUxVeqH71wuM5FBEXoRxkaEY3z0Q36i2IddxCFGKZdZYilI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR04MB994236
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_155646_341528_8002BE34 
X-CRM114-Status: GOOD (  10.24  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Nov 28, 2026 / 11:34, Shin'ichiro Kawasaki wrote:
[...]
> I made a few minor comments. Let me wait a few more days to wait for some more
> comments before I apply this series with some commit message edits and with a
> follow-up commit.

FYI, I applied the patches with the commit message edits and the follow-up
commit. Thanks!


