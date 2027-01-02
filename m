Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C42C3606A687
	for <linux-nvme@archiver.kernel.org>; Sat,  2 Jan 2027 15:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GBktmPtC;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=kq2GPry5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vxrkoHaRcib/gAXasuhj0lPhZd6xlgFK1CnnbPNKDPw=; b=GBktmPtCWVLsdIHeBz/S2s4SI4
	7LIf1cxjG13pCMKyHrAFfoaQsdaBnpO/5n2MYW34Gbumg3xWO4TDcwI/rAwvjk2W05lKLITSwoN0U
	GOdp+Xbg6x5ad/8mlKDnzsSLUJbCExBJN7JkxWpNoW+tzWixZwgJeDWdpEYOtytixQWx7Tp/Q5MZZ
	Dq5VJK8vQpyqcGErbRFTeGGmBHch8SxMgK6BibYMiUXDIf7ve9wqacW+jvBIewXlmJcRIlHz+cF8P
	9px2/iETRELPdsXrvD3sqrU1YVa7WddfZ7rOFO5DZxVfwvwSWyOIohirGx59d7HSn13Jo+UyI6gsz
	z8otUjeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk1Ep-00000002gMQ-1kCL;
	Sat, 02 Jan 2027 15:41:47 +0000
Received: from mail-westeuropeazolkn190110001.outbound.protection.outlook.com ([2a01:111:f403:d201::1] helo=AS8PR04CU009.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk1Ej-00000002gKI-3xnD
	for linux-nvme@lists.infradead.org;
	Sat, 02 Jan 2027 15:41:43 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HHKy0xkbV3p4VvQL/UPCyqiEWYtViKBMMMP4HXwz2kJQU9NmIuLIkukH2Et7EPXyomUmmPeIEcvnA578+8hydpExSng+Wt8Nd4/p0Lw0oBB4bGdv+Y1mdGcuOLR1//tyxAWRYbpDZls8q2FTRvez9zYQFGAYJHpLeVq4OkiXM5qn1z4IOE7YdedLKUfuCemckHaOruuEkXFzArUb2mB+yInu5Rhq8RmlonAIHZYHCmMvCo9tvZ9ESJ2cUENuBhoVi9eYoL/laJ7bDPaVW0bz0sVncCfN66Niufl3hUhHEGdN1NY49NTOhocZSdp6O4rfZIPpnX9YvJD63nRGWLHlEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vxrkoHaRcib/gAXasuhj0lPhZd6xlgFK1CnnbPNKDPw=;
 b=nxOFpHYO0/iJYdnMZtznD/adJ0USfnzcLToaqx/7zfoLSBjZ2oYCHHQAOpazgmusopDRbdlkwyQZueb8bT7mDBM8a3ImDiELxw5Be2QvpASoKiE5pzY4ljUnc550lOWk4wYwBfQwVzW8T0WI3s/Y+GNtmjZw6CSRkI//f5vxzLdOpQd0jpSbU2RIPfIiQ6CgVO7N83oVjA5VG4BMb5EB7WfUmQwzgljAhxAYpkP/E1ZhH47T1cPxLlqLRyqHLbcREbpMBI/PgvySutGu/8nAmUQ4MVg+JAvGdudQ3+HAGlVMe25qD3dadDCddcg11WmBNYlBCYHABjEPWbqPBGDYkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vxrkoHaRcib/gAXasuhj0lPhZd6xlgFK1CnnbPNKDPw=;
 b=kq2GPry5YrSonVUudnnxcvqd3LiJSMhiH1APMrRpOTqWHOT+ZaKkDfotGTtjgpAHgBwPTONxYwseD+/kLBWT61Jm1XRplgdDU83ZtYiegbOTHNB5fAeoNDUpxg0wZAIFyWIe4v/Iets4XHk4i3KFywPg4F8NpjQZOA13rjahdNSaomQgwPHIrvLndHJeTFyZ+z7maN1u/ZzTWarrC+R6YUcg/3qMyJPEQF47yGr1uIyMvvLk72dP+dTR+uuQ4XiRgoRIzRu86YUvUSSSicq+EuIEnl6Yd94wXOMAUDQbyLp1moGE8qBJhWyi2ov12KNLW99/k3o1NuQebwZgHqqAVQ==
Received: from BESP191MB2872.EURP191.PROD.OUTLOOK.COM (2603:10a6:b10:f4::13)
 by GV4P191MB449416.EURP191.PROD.OUTLOOK.COM with HTTP via P2P; Sat, 2 Jan
 2027 15:41:36 +0000
Received: from BESP191MB2872.EURP191.PROD.OUTLOOK.COM
 ([fe80::ed7b:51dd:e043:627c]) by BESP191MB2872.EURP191.PROD.OUTLOOK.COM
 ([fe80::ed7b:51dd:e043:627c%6]) with mapi id 15.21.0779.012; Sat, 2 Jan 2027
 15:41:36 +0000
From: "waltuh ." <Petv11@hotmail.com>
To: Keith Busch <kbusch@kernel.org>
CC: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, Sagi
 Grimberg <sagi@grimberg.me>, "linux-nvme@lists.infradead.org"
	<linux-nvme@lists.infradead.org>
Subject: [PATCH 1/1] nvme-pci: don't reap completion queues of a cancelled
 tagset
Thread-Topic: [PATCH 1/1] nvme-pci: don't reap completion queues of a
 cancelled tagset
Thread-Index: AQHdms/Ai6Q/xaEUgE6pQNZUyagjLQ==
Date: Sat, 2 Jan 2027 15:41:36 +0000
Message-ID: <1798903349.3108.882317466@petv11.hotmail.com>
References: <1798903348.3107.882317465@petv11.hotmail.com>
In-Reply-To: <1798903348.3107.882317465@petv11.hotmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-traffictypediagnostic: BESP191MB2872:EE_|GV4P191MB449416:EE_
x-ms-publictraffictype: Email
client-request-id: c33017f8-82f5-45a7-bec3-1389aa2ecc63
request-id: 14d09007-bd57-45e4-da94-08df68e6e29c
x-ms-office365-filtering-correlation-id: 14d09007-bd57-45e4-da94-08df68e6e29c
x-microsoft-antispam: BCL:0;ARA:14566002|51005399006|15080799012|31061999003|8062599012|19110799012|8060799015|38102599003|25010399006|22091999003|24121999003|25031999004|24021099003|261223233016899003|12121999013|12091999003|1602099012|40105399003|26121999007|56899033|102099032|3412199025|440099028|4302099013|26104999009|10035399007;
x-microsoft-antispam-message-info: =?utf-8?B?Tkk4akZQUWw2YmpzQjhDRDNDbXgrUmMxcEdLYnJueGlVaDlQNlJqb2hNNCt4?=
 =?utf-8?B?QmVHeDFseU1Ea0NUQ0x5aHR6TVcydkZNUkNuUUFaL0U3VEMvUzNJR0dhRnl4?=
 =?utf-8?B?MU1uTU1yenFsT0UwM2VxS3RCOUNPTHJsQzE0Y1Nxb1k0SEpCNEJGN2hnNGRp?=
 =?utf-8?B?YndXQ0x5NjBHa1AwS0VSWGZseXQ4KzFEVTVlcXJUMjkvRnBtbitsWFVUSTBM?=
 =?utf-8?B?YlJhUitBUWtVQmZMYmlQM05MR1VPN0djSGlYZENFcU96Ylh3VzZiTFdQaG12?=
 =?utf-8?B?cmY2RE9BbWhUYVorR3psbnlFWXBKZmNlWFU1N0VXenplM1Q3Zy9zMGdwNG9s?=
 =?utf-8?B?S3FYTDNKOHp6Vjg2ZlNacFk3V1puZGhQVHEzVmRoWmVsanoyd3dnMG1KOG9G?=
 =?utf-8?B?YWtVaXRwbzFJTnF1VWcveHpsaEkrd2dFSjhtUTg1NndlT3ptRXdocEJrb3hO?=
 =?utf-8?B?L1I4T0tWZ3hvSEFKT3B1SnpPcUlwWDBHbjVxbkl2ZnNMVkpHeDhmclZ4OXVW?=
 =?utf-8?B?R041UlRRbDBpdFdweGtSbWtBYTRERG1TTXJaRDBUNXN1bmhuUHUyZHlOaEpz?=
 =?utf-8?B?Mjl1OVVNTnliNEdoUCtxdXp5VVNYeXNjVE9BVTUyZnc0WkRITkJGNmw4aFpt?=
 =?utf-8?B?WklQb2JaM0k2dmUzMmVBMHk0aWhOY2NmbmdNZHdXM0wvSnZ3MWlBZ2FoV3lu?=
 =?utf-8?B?UUo4QzBxMW1CUGszMHFCdVRCR1UrRHVsZWFvaHNLMjNwUFRKUy9kMVhlL3BJ?=
 =?utf-8?B?S1BPN1JsdXBHc3pxU0xaYzZNalhXM2pkVmRGM0E1bmZNVFI5OFFxWXVnMXo1?=
 =?utf-8?B?VzBCNFNsN3R5dXppU1NidjJXNiswU2crdmJrSjJoTTNwTXkyK2ExMjVSNDNT?=
 =?utf-8?B?eXZWeGtiWGd6SGU3Q3FjUzhIQjc1b1ljKzBTVGE2cDdyci9FT2x3RE8rekNQ?=
 =?utf-8?B?eTZzUzRra1pQWUhhN3RnblI2RDRaM0xnaDRpbXVoMDJUOW5Wc2p5Vlh0Sk1F?=
 =?utf-8?B?RVYrdjJNZGgvNnVzaFVVQkpESDJJeHA1T25XRVJsRUhmaDlZeGRUYWFraDNO?=
 =?utf-8?B?OUU3N1lXVkF0NGlPRkxPZUxhRGtEWVZFdG1QbDNsVnFCTHJFZFI1VjJyMlgx?=
 =?utf-8?B?QmZxRGNDaVNKZU54VjVPUE9qV2ZjejM5VnJhdE1CcVdmYTVSUjVkZXg4am5W?=
 =?utf-8?B?cGNGNnZiQTNBWU5iemVzRWdoQ3kxWXU5L2dabERqUUVZRVBRM1VxRmQxclBn?=
 =?utf-8?B?R2JZanNEUzJzd0ZLUk1JLzkvRmZlNUw4RWxxS0lRZHJTVXFTY3JqeWJkRE9k?=
 =?utf-8?B?SXgyVmVlVzdMUmMzQjZTNVJuTGpjLzJ3NWxXZGRuNGFNZFFHTzNDbGZ4TFo0?=
 =?utf-8?B?VnZqMkFRejRHdVh5bWZybWRiUmt3RUxEbVlaRFZRVWR4K3djdE41Y1dsbGll?=
 =?utf-8?B?UFZRQTR2UzZqTk4yMzc2SGRJazBCeXJWbWNoeVpiZ1BOcmhxQTc1YVNEV1kr?=
 =?utf-8?B?cmJqaFM2ZHQ2U3FOOGNrcWhKZGxJY0tMT1NLaXBqNTQrOVBVbGNjWFFuZ3VL?=
 =?utf-8?B?M3RWWkZMUFk3Wjl0RVp3QUhHUkFqMGdoUkEwVnRWKzcvd2dKREtVZGhkZ0Jn?=
 =?utf-8?B?YzFzU1VaS29GNG9FUzlMMWhjU0FIN3c9PQ==?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?UVhTSnp3dzQ5Qzl4bE4rTTBQajRHZjhEU1B1UUZra1VkTERqWHA1NGFNbHZi?=
 =?utf-8?B?cCtzZkp1VFB5UExxNFlSaHB6WTBBSytCMmdOdm91TDgzTzZoTkVRVndmYkJ0?=
 =?utf-8?B?Z2MvY21UYktEUmEzZnRPdm04N2Z6R1NUdGQ3VWU2cTdFRjJkRjJ2WWhMdnZC?=
 =?utf-8?B?Y0E4NUhRbnBEVE5ReVZsYVRrS3Q4VjJhVGQvd0NQYlBOa01HOW14SFp0V0pE?=
 =?utf-8?B?Q2J1eHRtQkZyUG5nZDVJZHVjUWF1dGNFd3kwcnF0UWpQelh1VnZENDhOR1NW?=
 =?utf-8?B?UHU2Qkd6YlBtSmZqN3FPNkZBeW9TQVJWVVp3ZzRvRHdnS0hkODJQMkNkN1Fp?=
 =?utf-8?B?Qy9DTTZrRXFYV0Y4Q1RRdVlPTlBPREhXUENWbk16Sklja2hTdEFxQWlaSGMy?=
 =?utf-8?B?M3BaTG1RMlJ3N1VHbjJhNlcrcUtXbDJjOWNXQUw1bzZZWmpkTHcyOXhHdUVT?=
 =?utf-8?B?WjdNekZoWGsxWEthcStQYnpXbjVnbzdvcVRNMFNlNU5ObHF6ZERvdUkyMWFW?=
 =?utf-8?B?MFhRSDJ3TzZTWjBlczVLeHVvdmxzamRRTXlKUDFrVEd0MC95SVNUYTFoN2ho?=
 =?utf-8?B?Z2xuOXVTbit4enZqL2JqdEQxZU5NaVFhVG9Jck5zSU1oSVZTV3ZoRUxlbGNU?=
 =?utf-8?B?SzQrWXQvMldocGQ4NUZmcFNVeFlEYksyUG1MQXNtdDZKUk5xRGhVa0dMUkdR?=
 =?utf-8?B?RUhyVTI3UXRTUXppalRxNGRNZVdPRjJjU05FT2RqZUpjVkxtemx3ZW1XVkRE?=
 =?utf-8?B?T2wxMk9kc1Bkc0VESGl2VE1DOXRPRENiRUI2Q1JBU1MwWW5TMkNWbVJPb0hB?=
 =?utf-8?B?SFppeWF0V2tHS2R3ZWZRSDZvejc5alQ5d1ZzNEw1Z0V3anRpbURUQTlUTjd2?=
 =?utf-8?B?Z0ZzTU8rR0dmM1B6K3NlbDYvaXVhditOOTRQODlTVjdlcDJjV00vOU94V081?=
 =?utf-8?B?WEV3dVJPaHoyOEJsWlBsaEtOVUVqTTJNWG1FZXhWQkZhaVVGdW1lbmljdW1r?=
 =?utf-8?B?c2JKQTgwWUhNYTBKa0N1Tm82RWpwd2dGWTNURTRYMHFHam9xSlA4alEvVEk5?=
 =?utf-8?B?RysxZG0wdmdTVkRXU1lEaFY3dmlySlIzc3BxNFlQMm8yWk9pRDJKMjdjQnpD?=
 =?utf-8?B?MjI0YlAvKzFVRnh4blRYZjcrRituM2d1Y3grUERSY1BCU25VSnpjODZiRHJr?=
 =?utf-8?B?dnppN3pTTlJrbmUxNU5OYVNvTEEwTWdQWmpiZ2pHbGk4V3dmZ3ZFK1JOL2d6?=
 =?utf-8?B?M3RnVGs4L0JlU0QrVlY4QlNFcW90ZnNqVEN6ZFJiUWxwR0ZFYjduTUNES0JQ?=
 =?utf-8?B?T0FTVHVocEZpclhmb1lVbmNRdTVFWXhEQ0hLYTZoWWVLTE12UmNMbTY4YUdk?=
 =?utf-8?B?NEpnenp2bUdnNUcxVGV0MHlHQ3hsT3pXeFF0b2FBQU1tcG1HUnU3NGZ6c1N2?=
 =?utf-8?B?K2pXcVlQR1BQS2xnSHRxWHB4VXhwRkYvQ0x3M0dSQWtKb2kyd0Fwd3RxQnlz?=
 =?utf-8?B?dGVqZlBLVTQ4WHlVZERleXZPaDFVR3lTTzc5M2JJeFNUWWowSjhwTXJMSllQ?=
 =?utf-8?B?T1BqaUZiRkQ2VWYzT3NjWjRGZEF0SEQxcUJNM1E5OG8vVVVzaHJSYW9HZ3VH?=
 =?utf-8?B?R3lGaG5HY0R1ZGF2WUVNRm1DdExwZ3d3bHBNb05GR1ErclV6cENpZU9Ydnd6?=
 =?utf-8?B?UDR4L0p1dVkxN3lFM1lYa2JmakxhWGxzbTk1YlNYQ0doYkQ5a292enZpcUs1?=
 =?utf-8?B?eStjNEtGaHJOMDZsdGFZTS82YVRDZUhsZThoS1hwK0RveXZnNzQ4R2ZPZEtE?=
 =?utf-8?Q?gsHcZFmwRoPrJiiyWXHJqVGJPEa99YXyWoZuk=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <1839A744519CA24EA2997C940F945755@EURP191.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-061ba.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BESP191MB2872.EURP191.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 14d09007-bd57-45e4-da94-08df68e6e29c
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Jan 2027 15:41:36.3256
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4P191MB449416
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_074142_128628_BC23768F 
X-CRM114-Status: GOOD (  24.90  )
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

RnJvbTogTWFobW91ZCBBaG1lZCA8cGV0djExQGhvdG1haWwuY29tPgoKbnZtZV9kZXZfZGlzYWJs
ZSgpIHJlYXBzIHRoZSBJL08gY29tcGxldGlvbiBxdWV1ZXMgYmVmb3JlIGl0IGNhbmNlbHMgdGhl
CnRhZ3NldCwgc28gdGhhdCBhIGNvbW1hbmQgdGhlIGNvbnRyb2xsZXIgYWxyZWFkeSBjb21wbGV0
ZWQgaXMgcmVwb3J0ZWQKd2l0aCBpdHMgcmVhbCBzdGF0dXMgaW5zdGVhZCBvZiBOVk1FX1NDX0hP
U1RfQUJPUlRFRF9DTUQuICBUaGF0IGlzIG9ubHkKdmFsaWQgd2hpbGUgcmVxdWVzdHMgY2FuIHN0
aWxsIGJlIGluIGZsaWdodC4KCkEgc2Vjb25kIG52bWVfZGV2X2Rpc2FibGUoKSBwYXNzIG9uIHRo
ZSBzYW1lIGNvbnRyb2xsZXIgZG9lcyBub3QgaGF2ZQp0aGF0IHByb3BlcnR5LiAgbnZtZV9yZXNl
dF93b3JrKCkgZGlzYWJsZXMgdGhlIGNvbnRyb2xsZXIgYmVmb3JlCnJlLWVuYWJsaW5nIGl0IGFu
ZCBkaXNhYmxlcyBpdCBhZ2FpbiB3aGVuIHRoZSByZS1lbmFibGUgZmFpbHMsIGFuZApudm1lX3Jl
bW92ZSgpIGRpc2FibGVzIGl0IGEgc2Vjb25kIHRpbWUgd2hlbiB0aGUgZGV2aWNlIGlzIGdvbmUu
ICBUaGUKZmlyc3QgcGFzcyBhbHJlYWR5IHJhbiBudm1lX2NhbmNlbF90YWdzZXQoKSwgd2hpY2gg
Y29tcGxldGVkIGFuZCBmcmVlZApldmVyeSByZXF1ZXN0LCBidXQgdGhlaXIgY29tcGxldGlvbiBx
dWV1ZSBlbnRyaWVzIGNhbiBzdGlsbCBiZSBpbiB0aGUKcmluZ3M6IG5vdGhpbmcgaW4gdGhlIGRl
YWQgcGF0aCBzdG9wcyB0aGUgY29udHJvbGxlciwgc28gaXQgY2FuIHBvc3QgYQpjb21wbGV0aW9u
IGFmdGVyIHRoZSBmaXJzdCBwYXNzIHJlYXBlZCB0aGUgcmluZ3MuCgpSZWFwaW5nIHN1Y2ggYW4g
ZW50cnkgaGFuZHMgbnZtZV9maW5kX3JxKCkgYSByZXF1ZXN0IHRoYXQgaGFzIGFscmVhZHkKYmVl
biBjb21wbGV0ZWQgYW5kIGZyZWVkLiAgVGhlIGdlbmN0ciBjaGVjayBkb2VzIG5vdCBjYXRjaCBp
dCwgYmVjYXVzZQpudm1lX2NhbmNlbF9yZXF1ZXN0KCkgY29tcGxldGVzIHRoZSByZXF1ZXN0IHdp
dGhvdXQgYnVtcGluZyBnZW5jdHIsIGFuZApibGtfbXFfZnJlZV9yZXF1ZXN0KCkgaGFzIGNsZWFy
ZWQgcmVxLT5tcV9oY3R4LCBzbyB0aGUgbnZtZV9zcSB0cmFjZXBvaW50CmRlcmVmZXJlbmNlcyBp
dDoKCiAgQlVHOiBLQVNBTjogbnVsbC1wdHItZGVyZWYgaW4gcmFuZ2UgWzB4MjE4LTB4MjFmXQog
IHBjIDogbnZtZV9yZXFfcWlkIGRyaXZlcnMvbnZtZS9ob3N0L252bWUuaDoyODMgW2lubGluZV0K
ICBwYyA6IHRyYWNlX2V2ZW50X3Jhd19ldmVudF9udm1lX3NxIGRyaXZlcnMvbnZtZS9ob3N0L3Ry
YWNlLmg6MTQxCiAgbnZtZV9oYW5kbGVfY3FlCiAgbnZtZV9wb2xsX2NxCiAgbnZtZV9yZWFwX3Bl
bmRpbmdfY3FlcwogIG52bWVfZGV2X2Rpc2FibGUKICBudm1lX3Jlc2V0X3dvcmsKICBudm1lIG52
bWUwOiBEaXNhYmxpbmcgZGV2aWNlIGFmdGVyIHJlc2V0IGZhaWx1cmU6IC0xOQoKUmVjb3JkIG9u
IGVhY2ggSS9PIHF1ZXVlIHRoYXQgaXRzIGNvbXBsZXRpb24gcXVldWUgYmVsb25ncyB0byBhIGNh
bmNlbGxlZAp0YWdzZXQgYW5kIHNraXAgaXQgaW4gbnZtZV9yZWFwX3BlbmRpbmdfY3FlcygpLiAg
bnZtZV9pbml0X3F1ZXVlKCkgY2xlYXJzCnRoZSBtYXJrIHRvZ2V0aGVyIHdpdGggdGhlIHJpbmcs
IHNvIHJlYXBpbmcgcmVzdW1lcyBhcyBzb29uIGFzIHRoZSBxdWV1ZQppcyBzZXQgdXAgYWdhaW4u
CgpTa2lwcGluZyB0aGUgcmVhcCBjYW5ub3QgbGVhdmUgYSByZXF1ZXN0IHVuY29tcGxldGVkOiB0
aGUgY2FuY2VsIHRoYXQKZm9sbG93cyBpdCBpcyB3aGF0IGNvbXBsZXRlcyByZXF1ZXN0cywgYW5k
IGl0IGlzIHVuY2hhbmdlZC4gIFRoZSBvbmx5CnRoaW5nIG5vdCBwcm9jZXNzZWQgaXMgYSBjb21w
bGV0aW9uIGZvciBhIHJlcXVlc3QgdGhlIGRyaXZlciBoYXMgYWxyZWFkeQpnaXZlbiB1cCBvbi4K
ClJlcG9ydGVkLWJ5OiBzeXpib3QrM2IxZTA2ZjQwYzVjODcwOWEyODhAc3l6a2FsbGVyLmFwcHNw
b3RtYWlsLmNvbQpDbG9zZXM6IGh0dHBzOi8vc3l6a2FsbGVyLmFwcHNwb3QuY29tL2J1Zz9leHRp
ZD0zYjFlMDZmNDBjNWM4NzA5YTI4OApTaWduZWQtb2ZmLWJ5OiBNYWhtb3VkIEFobWVkIDxwZXR2
MTFAaG90bWFpbC5jb20+Ci0tLQogZHJpdmVycy9udm1lL2hvc3QvcGNpLmMgfCAyNiArKysrKysr
KysrKysrKysrKysrKysrKy0tLQogMSBmaWxlIGNoYW5nZWQsIDIzIGluc2VydGlvbnMoKyksIDMg
ZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9udm1lL2hvc3QvcGNpLmMgYi9kcml2
ZXJzL252bWUvaG9zdC9wY2kuYwppbmRleCBhYjRlZDBhLi5lMTE2N2FmIDEwMDY0NAotLS0gYS9k
cml2ZXJzL252bWUvaG9zdC9wY2kuYworKysgYi9kcml2ZXJzL252bWUvaG9zdC9wY2kuYwpAQCAt
MzkzLDYgKzM5Myw3IEBAIHN0cnVjdCBudm1lX3F1ZXVlIHsKICNkZWZpbmUgTlZNRVFfRU5BQkxF
RAkJMAogI2RlZmluZSBOVk1FUV9TUV9DTUIJCTEKICNkZWZpbmUgTlZNRVFfUE9MTEVECQkzCisj
ZGVmaW5lIE5WTUVRX0NRRVNfU1RBTEUJNAogCV9fbGUzMiAqZGJidWZfc3FfZGI7CiAJX19sZTMy
ICpkYmJ1Zl9jcV9kYjsKIAlfX2xlMzIgKmRiYnVmX3NxX2VpOwpAQCAtMjMwNiwxNSArMjMwNywy
MyBAQCBzdGF0aWMgdm9pZCBudm1lX3N1c3BlbmRfaW9fcXVldWVzKHN0cnVjdCBudm1lX2RldiAq
ZGV2KQogICogdGhhdCBjYW4gY2hlY2sgdGhpcyBkZXZpY2UncyBjb21wbGV0aW9uIHF1ZXVlcyBo
YXZlIHN5bmNlZCwgZXhjZXB0CiAgKiBudm1lX3BvbGwoKS4gVGhpcyBpcyB0aGUgbGFzdCBjaGFu
Y2UgZm9yIHRoZSBkcml2ZXIgdG8gc2VlIGEgbmF0dXJhbAogICogY29tcGxldGlvbiBiZWZvcmUg
bnZtZV9jYW5jZWxfcmVxdWVzdCgpIHRlcm1pbmF0ZXMgYWxsIGluY29tcGxldGUgcmVxdWVzdHMu
CisgKgorICogQSBxdWV1ZSB3aG9zZSB0YWdzZXQgaGFzIGFscmVhZHkgYmVlbiBjYW5jZWxsZWQg
aXMgc2tpcHBlZDogaXQgaGFzIG5vCisgKiByZXF1ZXN0IGluIGZsaWdodCwgc28gYW4gZW50cnkg
bGVmdCBpbiBpdHMgY29tcGxldGlvbiBxdWV1ZSBjYW4gb25seSByZWZlcgorICogdG8gYSByZXF1
ZXN0IHRoYXQgaGFzIGFscmVhZHkgYmVlbiBjb21wbGV0ZWQgYW5kIGZyZWVkLgogICovCiBzdGF0
aWMgdm9pZCBudm1lX3JlYXBfcGVuZGluZ19jcWVzKHN0cnVjdCBudm1lX2RldiAqZGV2KQogewog
CWludCBpOwogCiAJZm9yIChpID0gZGV2LT5jdHJsLnF1ZXVlX2NvdW50IC0gMTsgaSA+IDA7IGkt
LSkgewotCQlzcGluX2xvY2soJmRldi0+cXVldWVzW2ldLmNxX3BvbGxfbG9jayk7Ci0JCW52bWVf
cG9sbF9jcSgmZGV2LT5xdWV1ZXNbaV0sIE5VTEwpOwotCQlzcGluX3VubG9jaygmZGV2LT5xdWV1
ZXNbaV0uY3FfcG9sbF9sb2NrKTsKKwkJc3RydWN0IG52bWVfcXVldWUgKm52bWVxID0gJmRldi0+
cXVldWVzW2ldOworCisJCWlmICh0ZXN0X2JpdChOVk1FUV9DUUVTX1NUQUxFLCAmbnZtZXEtPmZs
YWdzKSkKKwkJCWNvbnRpbnVlOworCQlzcGluX2xvY2soJm52bWVxLT5jcV9wb2xsX2xvY2spOwor
CQludm1lX3BvbGxfY3EobnZtZXEsIE5VTEwpOworCQlzcGluX3VubG9jaygmbnZtZXEtPmNxX3Bv
bGxfbG9jayk7CiAJfQogfQogCkBAIC0yNDMwLDYgKzI0MzksNyBAQCBzdGF0aWMgdm9pZCBudm1l
X2luaXRfcXVldWUoc3RydWN0IG52bWVfcXVldWUgKm52bWVxLCB1MTYgcWlkKQogCW52bWVxLT5j
cV9waGFzZSA9IDE7CiAJbnZtZXEtPnFfZGIgPSAmZGV2LT5kYnNbcWlkICogMiAqIGRldi0+ZGJf
c3RyaWRlXTsKIAltZW1zZXQoKHZvaWQgKiludm1lcS0+Y3FlcywgMCwgQ1FfU0laRShudm1lcSkp
OworCWNsZWFyX2JpdChOVk1FUV9DUUVTX1NUQUxFLCAmbnZtZXEtPmZsYWdzKTsKIAludm1lX2Ri
YnVmX2luaXQoZGV2LCBudm1lcSwgcWlkKTsKIAlkZXYtPm9ubGluZV9xdWV1ZXMrKzsKIAl3bWIo
KTsgLyogZW5zdXJlIHRoZSBmaXJzdCBpbnRlcnJ1cHQgc2VlcyB0aGUgaW5pdGlhbGl6YXRpb24g
Ki8KQEAgLTM1NjUsNiArMzU3NSw3IEBAIHN0YXRpYyB2b2lkIG52bWVfZGV2X2Rpc2FibGUoc3Ry
dWN0IG52bWVfZGV2ICpkZXYsIGJvb2wgc2h1dGRvd24pCiAJZW51bSBudm1lX2N0cmxfc3RhdGUg
c3RhdGUgPSBudm1lX2N0cmxfc3RhdGUoJmRldi0+Y3RybCk7CiAJc3RydWN0IHBjaV9kZXYgKnBk
ZXYgPSB0b19wY2lfZGV2KGRldi0+ZGV2KTsKIAlib29sIGRlYWQ7CisJaW50IGk7CiAKIAltdXRl
eF9sb2NrKCZkZXYtPnNodXRkb3duX2xvY2spOwogCWRlYWQgPSBudm1lX3BjaV9jdHJsX2lzX2Rl
YWQoZGV2KTsKQEAgLTM1OTYsNiArMzYwNywxNSBAQCBzdGF0aWMgdm9pZCBudm1lX2Rldl9kaXNh
YmxlKHN0cnVjdCBudm1lX2RldiAqZGV2LCBib29sIHNodXRkb3duKQogCW52bWVfY2FuY2VsX3Rh
Z3NldCgmZGV2LT5jdHJsKTsKIAludm1lX2NhbmNlbF9hZG1pbl90YWdzZXQoJmRldi0+Y3RybCk7
CiAKKwkvKgorCSAqIEJvdGggdGFnc2V0cyBhcmUgY2FuY2VsbGVkOiBubyByZXF1ZXN0IGlzIGlu
IGZsaWdodCBhbnltb3JlLCBidXQgdGhlCisJICogY29udHJvbGxlciBjYW4gc3RpbGwgcG9zdCBh
IGNvbXBsZXRpb24gZm9yIG9uZSBvZiB0aGUgcmVxdWVzdHMgdGhhdAorCSAqIHdlcmUganVzdCBj
b21wbGV0ZWQsIGFuZCB0aG9zZSByZXF1ZXN0cyBhcmUgYWxyZWFkeSBmcmVlZC4gRG9uJ3QKKwkg
KiByZWFwIHRob3NlIHF1ZXVlcyBhZ2FpbiB1bnRpbCBudm1lX2luaXRfcXVldWUoKSB3aXBlcyB0
aGVtLgorCSAqLworCWZvciAoaSA9IDE7IGkgPCBkZXYtPmN0cmwucXVldWVfY291bnQ7IGkrKykK
KwkJc2V0X2JpdChOVk1FUV9DUUVTX1NUQUxFLCAmZGV2LT5xdWV1ZXNbaV0uZmxhZ3MpOworCiAJ
LyoKIAkgKiBUaGUgZHJpdmVyIHdpbGwgbm90IGJlIHN0YXJ0aW5nIHVwIHF1ZXVlcyBhZ2FpbiBp
ZiBzaHV0dGluZyBkb3duIHNvCiAJICogbXVzdCBmbHVzaCBhbGwgZW50ZXJlZCByZXF1ZXN0cyB0
byB0aGVpciBmYWlsZWQgY29tcGxldGlvbiB0byBhdm9pZAotLSAKMi4zNC4xCg==

