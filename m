Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDF7606A31D
	for <linux-nvme@archiver.kernel.org>; Sun, 13 Dec 2026 08:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NwKy1m8D;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=FW7BXVLL;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=oYfEkJWe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lXs0qNHiBl/euSaEfWsjBAJu4gL9fMY7pYXOOx25fFI=; b=NwKy1m8DnCMNdO82Ls/14Sng3T
	q/0K7JpMlON5ueRF9/bYSuyPQ0Ch8dEqcmbCgn0KbgBqrNcVAYWUl4oMpwncXkG8GTLet2I3FQuL4
	9eEbwKwEV7zw/fRxZP1/N60rKSLFHJ6vqDJxajdt3a4yPcm7fGWzuDOOnV4jTzZoaVIMaop7Eq6yM
	U05IodZDFywZg/Pbd+K0rrqHdQZxCjCcowF33Kft05kyn9FaaRCReK025Xh/l4qfjaU8l4crcfIH2
	rTHvzHLjCFGmfQnnpBRRJVBGEKtTNr1WoBK5iWlJSabESCwOirqV+LF5dLHHTmFEeJF0ZbF5LHCi3
	5Aq1/JaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcegl-000000047gB-2jOb;
	Sun, 13 Dec 2026 08:12:11 +0000
Received: from esa6.hgst.iphmx.com ([216.71.154.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcegi-000000047fW-1bfF
	for linux-nvme@lists.infradead.org;
	Sun, 13 Dec 2026 08:12:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797149537; x=1828685537;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=3mfHv1vZfVFLSFLKRf/dMWs9HAgvA55KDaJkvNz/4xc=;
  b=FW7BXVLLJfj+eGssBWyYCGAkYzuIvn3Zc2EXDXTSWwRJ2ylmT4DaeJJR
   rEOQlNfXBQBcYyVokdeNSSjFdcNgdBj+4vrM8DsxMkFiSB1IuAouUPmi7
   yeKtJwRfaSeXaG6dq1iFfbIcBa/gZcpfwSMu9F7h5gozJvgnQAp3gwqYM
   10Yf1Xv362Gqg6xKAUlnMwKkRXykG5wxtQib3YxL/bfdL0UqLGvsdb1qn
   fC/lOcKkQZ3YG72sYEy81g21XwFexSvvOt1V6g1Nhf5Pu/fcFEu4cLm/9
   JweW8bUtYFeZwyWyfKqhKgEPQOD+svYbDJJ8aUoX4Q43UFkC6SwRuzEe2
   w==;
X-CSE-ConnectionGUID: ygw9288JT+WdvY8YVjgJvQ==
X-CSE-MsgGUID: UhR+gyiPQdyeRKcx/LFD6Q==
X-IronPort-AV: E=Sophos;i="6.29,97,1794844800"; 
   d="scan'208";a="161568976"
Received: from mail-westus2azon11010017.outbound.protection.outlook.com (HELO CO1PR03CU002.outbound.protection.outlook.com) ([52.101.46.17])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 13 Dec 2026 16:12:16 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LPiWyXVtTO5V+RZ+++VaA0SdtB/D99tncvj7qa8AN5NzUEfIbF1foNJMoxj2GtACAyeOopgO5SaBtWyc1PIcTXRFpQYdeASOU4RJppnJ2H99zZX7PczngXJk4HLfH4tJmCTGDRmqenleq8ay+62TWDP1r/pl9ACXl/oTgpQW0gTjN2jlI9ZkUhFWr4LFtmIq3vV1qYmSRsynXZjlRIQ67T7jf/Qw3lAXout2C48N+yYMBFzylRyryx+ZM8za8oEGfpqISLfsjdxPFBMZMzOLUWkXzBUkK0xDi5spy1KRI1ANS8mmDxpRBt3Q5l7l2ipkbKoIgXq90LKDqYLPaa4GSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lXs0qNHiBl/euSaEfWsjBAJu4gL9fMY7pYXOOx25fFI=;
 b=v3NjFUwP4vKDz2wjab9uBxiCmWWoHIV2d88mYXZYlvkJLuW66J3IiHEeR9+RRKgcnC4524MDUqSxgRdxCntYiBIQMLvAW7EGN/hZqTpP9F6jwRbr813J1MMjFK10BGGKupcltPmpV357FHgSw4RxpwpVyx67PauPyXqsebXXTuxOLs6K5pampRHUdLT9Y9bGroJUJ/qkoJ/f4S9hilDYsAWY8+9strPe0OeNPwIYC6K8dGBnvTVkJIOwfge4H48v7wBIZgC+8SY5SVykB3J7PH/wIXi5QkeISm10AP95u1iVorNwbzeaGncIgDciuXyI4wgRMqmtF+LXWBFWetlCKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lXs0qNHiBl/euSaEfWsjBAJu4gL9fMY7pYXOOx25fFI=;
 b=oYfEkJWe1cMOW5ETULOaCKcS+fIAyq5DelDkmyImbNYk6INZdU0aJFN/OVw4i1KCpQ1SRPtSEG0Rxbo/aIyTQOs1SuBrbdTalHzWQvp0iC/F0OuLXp6gYnGHn30H7AbvvxI1w6wcbIlQKZOtiQOBusowhY/G2aVPMXPQ0RL/20s=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by DS1PR04MB9605.namprd04.prod.outlook.com
 (2603:10b6:8:21c::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sun, 13 Dec
 2026 08:12:04 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0709.009; Sun, 13 Dec 2026
 08:12:04 +0000
Date: Sun, 13 Dec 2026 17:11:59 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v2 5/5] nvmet-rdma: execute waiting commands in two
 batches
Message-ID: <ax5RbXtqeYPXU_8v@shinmob>
References: <20261212121201.1189846-1-shinichiro.kawasaki@wdc.com>
 <20261212121201.1189846-6-shinichiro.kawasaki@wdc.com>
 <sashiko-outbox-265531@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-265531@kernel.org>
X-ClientProxiedBy: TYCP286CA0112.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:29c::7) To SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|DS1PR04MB9605:EE_
X-MS-Office365-Filtering-Correlation-Id: b96de9e2-9325-4a2d-023e-08df58f0c5ed
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|19092799006|366016|23010399003|1800799024|56012099006|11063799006|4143699003|18002099003|22082099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: ubgsb2E440xi1d4EIxs0P85foKPCpxLfGgtNWXIXpErcL6yQALMqiPmmWu0KhpeD4lMtbZuqwIEc7An0YE4q4VhJjvSmWMOQea4A3ZHpgol9vRTDCm4PXS+ggp9i8+/IEBSn/Ht0CnY0TCxYebI2EBrwHsLq7Nx233Q3pxoJJ0GSPQDHOY8lhbQ3a5gYf9S3aqZ762Inxyg4qaAGluy1OuBYAyXeRIKWxIawLEXc2bORxTGaHIR6GUR/WV0YH+cZXBxHCrnd2zjypttFJ+tDRbhCPpLyZA4HhVJlcYpyanJHBM98gYqhIjCiDsZNq+DjHfSv/k57rN2jhVaju/tVOLL/ired7vkiNDTIgndzABIC5wXVqgOiU+an2jQOyXcepEQaUYlu5xXTZmJyJTHZ72bt55SOCN7cJ5Hv5Awx4jFiDNGxkS+SDTwlaBSwrAHrYFlILf+TcG5wc1LzEtu+wKkwgkD4VTyga5j9hdy4ed23n5cZBmXHdIDCgWrpjfGsb3Sy4esGZkyEhlu369/XsDhSfZWjSW7v+qZPOyjKp6dvVIugnZTMjFJ1x/xoCm24l2u9/8VSRL+vSK0nVBGTHwEVCelzKK3Bn9IntKxiF7kfKXUMQAu4uL75byf5OqrqgWokOc1ZxCnm5wBlsSrjbfHFHiettOogjrmrAIeg+OI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qgW6jKSlUmB75jj9rvOHErn9TtDxKRyMBft81DWCyqLPBQlnYnKjukVzHIs/?=
 =?us-ascii?Q?yyEJKKbiFWR35KDWkVV17p6f1yuXk4DNOjEAeRAI5AbBHAusd7kpYqnFsO46?=
 =?us-ascii?Q?uU+BaVbfNc8UVrii/ayGj0J7SNjO8y/mMwdM4BpDJrjkL8JAlqo70t6+Gedf?=
 =?us-ascii?Q?Go1GRXssAVm1YbWQIKBX8uVMgIWmHZSOD2rH9ry984XnrNtmYhtRHKu4SVXX?=
 =?us-ascii?Q?CKPYS6fS+KxM6MaOB8MV+8Sh6Gjls4SM510yvf0H33wabcbPH8nHeXxuJjKm?=
 =?us-ascii?Q?U3NMV+b40Rem4gz9upuy6t1UVcYpZF5WltGRILTzipCfuW8uK5fG/dV5pSRa?=
 =?us-ascii?Q?0agxgpJpTR7/AZOCNXG5NtX+6Ytwoo5XWT6fCmwo5XKSKQaOpJN8LrTMA0RB?=
 =?us-ascii?Q?nDbgIZwAPkUS/EbV9GngSWwtrrsWbROygBBmj2wAiKkFrNwEAjrtS/OQiLKu?=
 =?us-ascii?Q?YrJ39e9A09uYuM7NdJ8OEZeGyaWYdM1BCdRc7f4QdlQdvImXzWvKGd1SZd+X?=
 =?us-ascii?Q?3UoHfHPf+Oj0igAmXRTlo2f7m6HbJRGFpyyycDjQDjCCJ9WveXEuEBmI3KDJ?=
 =?us-ascii?Q?kQ9pdKobUWUXLhUsfyFBlAKgx7+wQl8TPwaGVDc+JefgTcADhJqQY1kvr8pY?=
 =?us-ascii?Q?AMCKGquvxx/P8ro4h+s/M3RkTpo0tRguOmUjGvR0xD1g/CWzaikZ7edXisaK?=
 =?us-ascii?Q?h7vqwQjKZXS4mP52L+Io7t4gpS6Gzb4TV+EqDm9DL6sfyXrjM3Zp07y9nBSd?=
 =?us-ascii?Q?OUJ/cKxRFyAhGfEnvx+AR07Bf+nEdg/lkE+evLOpq3twtye2SWBf18G19z5L?=
 =?us-ascii?Q?9nOTCVhVH+r37gzIAJ/xGMWirSV83REx72Sr7NyvwnSUU5jwcpJS12dila6+?=
 =?us-ascii?Q?6jNFTmykf7PrWaMtj6qdKDnAoUIhTt77JBdyk/VxyP3mFHZ4xUvpq45pE1iL?=
 =?us-ascii?Q?U0AemKtW7oQw3d5m1ApRDajf+euQ007g9DJ56tqx25+Uxdj3qWtpUZql2oHa?=
 =?us-ascii?Q?je0VXnIl9iDxPfipQGAndk18xcsnPMy1gOkeKoBmH748k8wOd3bNndWP6zUu?=
 =?us-ascii?Q?RCC5Jhg1VmLwWRvZDgh4M/y5HvxRkAYczVaMVuq9oyxn+5SmRALQ6jzclUW+?=
 =?us-ascii?Q?u27MCNJgmxSMfbH7sEvMSTuZJ4NVqdLn/Vii2vu8WNmQW/b66x0vZi9f2gco?=
 =?us-ascii?Q?2V5aoQ96hpLjKiJnw/sjsxWK6btbz4v3tfuPAhtWQ77rnAItKnfXd6zDynfR?=
 =?us-ascii?Q?MLAymHmtpXeJNrEJWLq6EUfZXO0Jbm61+kI1aQDecLoTM2BH93kIvdZADNXA?=
 =?us-ascii?Q?OHL+BFgGB6beSwKYN67JtKwpNu4S1NtOshAY1rUfqMq615uFUs57gxPrnB09?=
 =?us-ascii?Q?gO07GZ4sRvA7hTsV3hgmlC2McJt3YMuC4+kllUt18nv3eTtcCa5Me8LY1zAl?=
 =?us-ascii?Q?L56oHyERkvfAyl8LMXForErXlHwCG3jZhSDxC1LmgvTpM1aDzMibFxiqBZ3Q?=
 =?us-ascii?Q?6CrauYTnDtnSO4n0e39Bs7iOxZX1a9EGwZ4/h/3307SZZEtg1M3ANQYDh/WH?=
 =?us-ascii?Q?C28xFGVPr14LM1X/e2Uf21q4S1dIUClJqd9D+Sl0lKFFcYv67Q74Uuer/p45?=
 =?us-ascii?Q?djnJU/eV//KMYX85y4jZaDcnMK84YzUJHwyKWXAC3l66E/nMX1IGkksJoem1?=
 =?us-ascii?Q?4ppVMfeiY87rS0xKBDdBR2o95SXEB+d5JrKtMjMNVikxKWjhavuo3ySN9lA+?=
 =?us-ascii?Q?ULPZTJPcYvKriUm0Ry1aGcje+8mCccY=3D?=
X-Exchange-RoutingPolicyChecked: mxciCt6/D4uE3tlkUq4/+xNrebCDPRAwYHfrlDOzEJ7irupdPb0ibZQkR4roZHFroMtJWACftkA/SkK1fzAC/ciA5TTI1Nxcij+scF+rgAjTGoNxzr6fRP0sZrEno2FR1UEtiz2uvB6JFJxW7utY5/vDHqhnynFPb7jJxZF6dOIOV9spD/GOMmf1eFITVdwyf57Nk968cCCGpeS7aE1np1vpv+SfeQyitLXCezan3tr8m7svAJTSB5Yv1r43aSjKPCX7G/A2ZJ2BRnAFaECJ62BUzTv0O+MG71wYQ/8NHAy8TLav5vmtBqr+XX1P+iPa8TTAb84T6jimJFl98PN+TA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: s8G9kGqV/JQi9iDkoz3sYBb0qDy4pLR0/TJy6Ui5rKN3M0GWxpfa1pUJ9HYe3zLyEhjUJKkYDr+HNZPTam1GJFp5BaNFi1LIArC1wgx2TMfIgr+b0N8N+4ctrOjNQMkLZdH4ObWo+K5d6bdGJhXeL9gti1a3x6Ip+PKagaz9B9v76JsuYkSuKMLKPL0TW3zlDlp5c93TIw7dTgGDNkfa0tp/bkY08vslgHDREjo1yowp5p10aN4x/b0QnlRp4BKj5hcQoHBMd6ZGObki7hMgWMQudCppqqBdGbp8ERlZ8RZbir776yi7NIYDUfHBjNfntRG3TTaQSvhLZBoBgI/6SSr9gDMrYyHdiTpLPsOwYmfcVEYCOv+/uktMM28uHn3LlybNAV7B0A8qs3yGadGGRxq4+LqtZ6WWsIyxMcX7Xoo4ebFfyByk9Xb+Iz6iaL3oMTTyKFd+npVI1cpdJSHUOOPMmwbQpKfFhigpxjZn2pNZoYuE8635lgPCsFNjcBoHHfESAGU5osispRK7wgpU+P3RJinqD0xAwdsKyq2iQkODQfQMaoudLW+pwrAcbpUJHI2GI4twtySZiLr9E6Q7VZkvpnSXHYrgpMVZOow1kgtOxmpBVq77r7z7y3uE5r3G
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b96de9e2-9325-4a2d-023e-08df58f0c5ed
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 08:12:04.6927
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Yd7ziGSM5F6oxfWTjP24Snad7g4svQjY3Jkv1R1IzzzX4OzHwL84TocWd/WBnuDrDRVu/pLyVPtl+xxqaak6UQMMXcLSN2zA9fjHpq/tVXk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS1PR04MB9605
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_001208_511762_A744D4EA 
X-CRM114-Status: GOOD (  13.05  )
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

On Dec 12, 2026 / 12:27, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] nvmet-rdma: Batch 2 Connect races with LIVE
>   nvmet_rdma_recv_done()
> - [Medium] nvmet-rdma: establish work does not await async RDMA READ
>   Connect completion
> - [Medium] nvmet-rdma: missing release/acquire ordering and WRITE_ONCE()
>   on queue->state

I walked through the potential issues. At least the latter two items look real
for me. Actually, the problem this patch tried to address happens only with the
hosts that do not wait for the Connect response. It is rather minor and now I
think it is out of the scope of this series. Will drop it in the next version.

