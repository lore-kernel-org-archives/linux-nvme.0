Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052DC606A31F
	for <linux-nvme@archiver.kernel.org>; Sat,  2 Jan 2027 15:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qIhIjIC6;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=pom0+cDZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:Message-ID:Date:Subject:CC:
	To:From:Reply-To:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kgOpGhZ8f92jBOTQdCYV8WzvsdT/zoxED6AG79Delhk=; b=qIhIjIC62xsipnCdv8I70HTX+i
	vni7pn96SCkjZZv6tY+/KL9zqgK47yaBXW1/qydzxwnPC9rA9EwyhkgBmmXkFaaGUJuTffTGhz3rd
	4oPO7LdEp6/pJOAwviG6wfA2QrIIokvA26i8sHrntR3sFmmrPi/bbFnpb+QSREmm0Tsif3cW95gRk
	5sKOnjQNTOCOC0G9H4uiUZN9kIqa1CYrSzS40qKtjy58pPFPeFlxsR6s5AKttuzK+2cahQIzE+wuZ
	JZh9cJQP+4W+KsVcE3TLD2y9Ys1iIeH9e4NGETQbxP8SdALFOQAbW5pLQoILgvk729uL9Ow2MPfqJ
	oN+z71Vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk1Ep-00000002gL8-0exx;
	Sat, 02 Jan 2027 15:41:47 +0000
Received: from mail-northeuropeazolkn190110001.outbound.protection.outlook.com ([2a01:111:f403:d200::1] helo=DU2PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk1Ei-00000002gKG-2W2n
	for linux-nvme@lists.infradead.org;
	Sat, 02 Jan 2027 15:41:41 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b1d2+HQbHU8pmAFW7TfE1XdsN21+NkI1tKfX7aOeahwIlifBlCekWjsKge8smWA+5bjgnm+IolKmsnrVQMWmpIawPHPziitWpUZ7UwBfSe7uSbt+IVxn8Z/I2SlW+H2v3gSrVIdrQo3I/donhDvzMBojvQFRewyEr55jCf9UgW0w/kZchaFFul8Kb7pUDrznIIU+SrClopbV8sRdc1eoxtYRKE6JIa4uaVHeWN+3ZB5uQAAe+VAR4qC0GgLIB9T/nyCY61O8QQftJkaQqX1zsnfcOaaPq9tlLNGvPMob5VusZAEBjpfBJumPTtHg4tnI9M9LnXgkJYh3u1A9Ig/hbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kgOpGhZ8f92jBOTQdCYV8WzvsdT/zoxED6AG79Delhk=;
 b=JD9JzEfxX8NYscFh6iP990wVr6v4cO/KugJ+PX/r1ONpKtg7Ec78U3RT1Px9n1LgtEbDtcN+/ehpSHT08LfbDyCDFIdpuy4MiXoiGy6g5+IroJ84SLMkDGXAuDGAdRLjvRTRgFP6DJjlRFzvQRyPMuifY/WOpY58KyrqgIyrzT2oZBEu9pMoHAlGzqlAJB6cWi9/gemcrrwIxKyHiU6VRmJSatsKvlinQJmHOAOsl0KaHN3otmhXq62xX3Jy/sxzUEz7U4i4mb2Hy6y/wr9ODa4VBFP9W7mkhpNpG0Pgi4yxIE1szkslH3/7GegNb1c5bhVS8sXf1Oom8fyDPg4EeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kgOpGhZ8f92jBOTQdCYV8WzvsdT/zoxED6AG79Delhk=;
 b=pom0+cDZuFe691Z4NLQYW3qHbhzklbacBJjvpEyL5vws3wtZsn5aJEFJ4MeF5Jemp7eicFyRm9X+iYCUHA4J37+3zlpq7hHURwMPHVoGDsMMwuhtv0fFL8Ozi86z8clUHFBrxbIiiLOAyKgb1PcxYixnoGK7KDZs1wXYhzve/htF7X7uAOKA7T+QT4VuqI/mDYPLZxKU1VQgbVL8X0UaTOs8KZdSg9CQqDgc4izAFe9BeFfpGf+MjvzJEPSD3KjSdOAtfztb8ppciZmolmM9RMVMmgXlkx9by2Sw8z1Cdvdl46bYREUPVichbEDMwK+jSRzFUoIovLa3uEk65IsHXQ==
Received: from BESP191MB2872.EURP191.PROD.OUTLOOK.COM (2603:10a6:b10:f4::13)
 by GVXP191MB2675.EURP191.PROD.OUTLOOK.COM with HTTP via P2P; Sat, 2 Jan 2027
 15:41:34 +0000
Received: from BESP191MB2872.EURP191.PROD.OUTLOOK.COM
 ([fe80::ed7b:51dd:e043:627c]) by BESP191MB2872.EURP191.PROD.OUTLOOK.COM
 ([fe80::ed7b:51dd:e043:627c%6]) with mapi id 15.21.0779.012; Sat, 2 Jan 2027
 15:41:34 +0000
From: "waltuh ." <Petv11@hotmail.com>
To: Keith Busch <kbusch@kernel.org>
CC: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, Sagi
 Grimberg <sagi@grimberg.me>, "linux-nvme@lists.infradead.org"
	<linux-nvme@lists.infradead.org>
Subject: [PATCH 0/1] nvme-pci: don't reap completion queues of a cancelled
 tagset
Thread-Topic: [PATCH 0/1] nvme-pci: don't reap completion queues of a
 cancelled tagset
Thread-Index: AQHdms+/zu1hxaEyUki2kzhqTzmSeA==
Date: Sat, 2 Jan 2027 15:41:34 +0000
Message-ID: <1798903348.3107.882317465@petv11.hotmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-traffictypediagnostic: BESP191MB2872:EE_|GVXP191MB2675:EE_
x-ms-publictraffictype: Email
client-request-id: dc9a36d9-b8f8-4c3d-903a-dfe63d288e24
request-id: 5ef96b4f-5041-4f87-e4b8-08df68e6e1a5
x-ms-office365-filtering-correlation-id: 5ef96b4f-5041-4f87-e4b8-08df68e6e1a5
x-microsoft-antispam: BCL:0;ARA:14566002|25031999004|12121999013|15080799012|22091999003|24021099003|24121999003|38102599003|5040399003|31061999003|8062599012|8060799015|19110799012|51005399006|261223233016899003|40105399003|1602099012|26121999007|3430499035|102099032|3412199025|4302099013|440099028|26104999009|10035399007;
x-microsoft-antispam-message-info: =?utf-8?B?d3o1TUFhMlo2bjNZOGVaYlVtR3U4MTgzN1RLaVVXRTRJU3VQYlJ3em50dXlx?=
 =?utf-8?B?eUFVRVFnWmg2TCtPM3ZOd1I1UWlUa1FsTTNUL3o4alVBcTRVL2YvQ1dTbE9V?=
 =?utf-8?B?dkIvTEwwU2FHVUR6Z0tIMmlVUWVmcS9VNUhZb3ZiYXpWalI3MllMdzd3N1Ry?=
 =?utf-8?B?OTRRd3lGaEo3VWliWWlDcUhRT0pEWStsT09zOFlFOFg2Yk1Rcld2d1FrcUtW?=
 =?utf-8?B?dXBwc3Jxa3NMR0IvU05PU2VqN0l2ZkdzSWZqaGg1V1Z6cGdwMFl2c1pTeXJo?=
 =?utf-8?B?YU5uYlFvUDBsQ3VZTW9adWRmZG15SkJyS3hqWGdYNzZQaHlpa01zRXJEUlMz?=
 =?utf-8?B?K25Pem5YYkV2dG92UlFoWmZYQXR2MlRWRWxsMjgvZEFiUjVoaitTcEh2YjFR?=
 =?utf-8?B?V05oak01QjFKNVhmcXQ1MTdMSlF5dGxlOE5RR0dlU2Z3SmdGRXBwTm41UUM1?=
 =?utf-8?B?NHZTbU95NjlybnNaSjVyekE2bGxDKzYvMlRlb0hQeTBFQ3dsSG0xRWpKRnQy?=
 =?utf-8?B?Zm85VXdkeG1WVXp5ZStKU0JrNzhTRWhvMklXVmFpdGlmODk0cU5XMGs5RjFU?=
 =?utf-8?B?K3gyWk9aMVhNQ1NpT3YxRTZjMXpOZWtJRCtPZUpuYTNhc0NpVE5KeStmRW1w?=
 =?utf-8?B?bUVrNlFCVDhsMjg3b0J4VTY2QXpna1B1N21Kc05LOENab2J6Yjg3WlhiOGR1?=
 =?utf-8?B?STg4R2dZYmZLaXF0dTliNjFDMjBpajZFd1d5QnluUzdYVHVDbE5vZjlFUDEr?=
 =?utf-8?B?blZyREF5WlNXV3dSdmh3QmtpSWRJQUlDN2RCblFsSTY1Vk1NbENxbWxTVGdD?=
 =?utf-8?B?L2VTVDNYb0I1YjBNQ2NXSlVkTmEza0Q2VEtiK1dnWFc3SWUvUklFWFNnTmJX?=
 =?utf-8?B?L25Lb1ZHOFRIYWpjQnE1cFdLbkdQMDhGUG9GLy9WaGc4RjFKdUNLTzBLZnl3?=
 =?utf-8?B?YWRIV3l6MzYyV25SbUFQZlJBeDZrOG1tcXVOK1I4cVlVUHJ5bFJSTVJUN3VE?=
 =?utf-8?B?bDlaN2o5Um0yc3g0YVc5SVJhb25FNmhScmpOenFCWjExRGRzRjBpNVVJaW0x?=
 =?utf-8?B?N0I3UWhrNDNtUWFyR0pQNHBya1R1ampHaStIbGIzYTdiWFAxMHpQV2dSamZp?=
 =?utf-8?B?OG83RU5FTUlqM09sOWJ5WVBzRFI1QkNNRmlydWpPMEI2ZHN5V0VraG1uUlEy?=
 =?utf-8?B?VnI5Z3YzNmJSR2Nlanl4ZERabWVzRjNOd29ac2IrYmdjdVdzN3Vsc0REd24y?=
 =?utf-8?B?c3ZoVy9hMTNCVThLY0RSVjV2MXhFMEc1TUVvcXpkV1YvaE9DZSttUTFSZUp1?=
 =?utf-8?B?WHpQeXQ5RXhpVDZDS0w2aSttR0VvSk5wanhFRXdPYzFhSjNLUHN3Mmd5NU8r?=
 =?utf-8?B?d1QzNkkvQUJxR1F2UzdrZksxeUJ0NkNNSXkvajg4SFJKcm5iR0x0S04ySGUz?=
 =?utf-8?B?dkRjK1lyTXJCSzZQRzV3TU0vREVxZmd5dHM4RE94QmU5bW1wc2F2VGRYb3gy?=
 =?utf-8?B?Z29Ka1BTUEVjQ3NHU1RvcWJVSXVqQm9Ba0tsb2x3cGs1Z01ydi9HclJHUGFX?=
 =?utf-8?Q?MmgrPR2NihytYwazSvGkgxt4I=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NThYMm0zMTZKeHBrTkxoOTMxUmpuaXZmRTFLM0orekNPcmhVcS9ObS9vVFZt?=
 =?utf-8?B?RFc3WDZkTjJLcWErV3BwVTVXWGhRZE1BTVErd0hIajUwcEl3endoNUZZdWlW?=
 =?utf-8?B?QUsrNDhyTUtPQm5MYWNqaUNwbHVQTmpVVzJpejYzSzhTTiswbmJVM3pyUWtu?=
 =?utf-8?B?Qk16cXBmTzVOMk5NeDFEekhGQzNMMnc0QWlNcWFPZUY3aEgzWjk1U0dOUzUw?=
 =?utf-8?B?Z3ZWYWZqc09DbFNoOTNHNXlaZm5rbGIzMGRXV3FRbGFFSWlLWEpzeTIzSVd0?=
 =?utf-8?B?TnIvK3FHaXVERWF5WjZWNE5QbGxzWFFSditnOXg0RnAyT1YzMy9WanBMNVA2?=
 =?utf-8?B?NDd5a2dTcWRzUDZORmFPTzZJYWpOcE9DWWJNcHlZMC95YjdBdjJuU0tTTnhu?=
 =?utf-8?B?S1FIUW5Vd0FyMkhqY1VOamJqbnNPRmxuSzZRQ0IzMHlFNWxpbFdlOTJIUW04?=
 =?utf-8?B?Uk5XNHJESlZtRWZyMmVnVXBZOWo4MGJzbjBzcWI1MnRIa0dkbEJOSWU0Ullr?=
 =?utf-8?B?LzhycnlrOUZxN2RnM0xYcEM4cU5XNVcva1VvS2RYU1lUeThNckorQXZSM1Iv?=
 =?utf-8?B?YldOR0ZwOHM4Vzk0VE0wSGk5bFVZcWRoenJ2cjVNVFAvZzdZYWErelNlNDMz?=
 =?utf-8?B?UmgwMnBtL281ditYZDZiT0dkTS9uUEtmcjE1ay9uME5IbTBsTVp6MkhxSGtt?=
 =?utf-8?B?T3BKSUhOWmtmMjFrdUh2Q1JvSGptcEdwQ0tXRkZjV0IybjhXQVIzTlYyeFlr?=
 =?utf-8?B?K1hUSElhWFQwQlI3eVZZVXNvdGxUZUpHS0JSVEFtTVlBRUhUR2lYeFNVQlVi?=
 =?utf-8?B?RnNDVWUzTUNMNE5ZclV3RXRxTi9lMVBhaTlvTnZNMm82elhweU04SGtyR0Qr?=
 =?utf-8?B?VVRsUWFUaWJsVXJWblhkZDh1UkJjUnVnN25Ra1o4bFJrb0dRTnEwT3J6LzV5?=
 =?utf-8?B?ZDg4OEFHdHJ4RmVqYUo0L3JOa1IvMU94dmZaVjg3MmN0QjBLMkFHaDAvZlFL?=
 =?utf-8?B?TWx2MzJBb1dZRWE0QUhuMFFwdERJMjN4QjB3c3FYei9nSmZpTnpNdy9hazhS?=
 =?utf-8?B?NmNQMGZtUldrdE9FMUJHcjV6Yk9oZEdiQzBVQkpKbmczbmRkSWE5OUY4YU5x?=
 =?utf-8?B?SWhackdpZkExaU5QNGhOclNwaEU0clVjT21aZnF4eU5XRDZMVENOeDVRWDc3?=
 =?utf-8?B?bkFpK3hnNnpjUktpeGhOaHd2MkFCSVUybnpuMzRMWjZzanlIYWo3OTZPYUY3?=
 =?utf-8?B?WDFkT3lRYkdUVjdDaWtHOWxzMWdVb2U0Tmc1L01rNi9INy9QdTFNa2xXbVhl?=
 =?utf-8?B?SVQ5cmVGU1kzT0xGRUhjaW9EUnoyYnI1TEJkSnMzT1Yva0d2ZlFtUnI1NEpZ?=
 =?utf-8?B?Qm9Nd1lYaFpwU05nMmNyT25ISnd5UWZNbUFKREJYRExsTDRRQzZCcXI4bTdy?=
 =?utf-8?B?aHpkb3FwYVEzNHZUK1MxL0pjNWQvSkdhK3VIWEpmSGdZM0ZSRWZqMDdjUG9Y?=
 =?utf-8?B?UnVOZ3M0Rmg3L0tRN2V1ZjB1NXM0Nm1qbU5BWkEvQ2ptRHR4a1F5R2tQSDk5?=
 =?utf-8?B?V3V0QmJMLys1MnhtYTVHMTZuTWdPcjhaTnNGa09BS2djZVBibUladWhsR2VH?=
 =?utf-8?B?UkRJUDlqWExGUEVRenlBRjBOOGdpQjNhSVg4Z2VsazdHOEpHdlV1STN0cTh4?=
 =?utf-8?B?S1hEemVmdFBabVIrN1FDSGY3OWZQMkxVT0pUTVVtOTZxK3lrblI3b20vUk9W?=
 =?utf-8?B?K3JJblhKVVFKRG1zRTZ1cjZQbkFmOE5QWTJiQUt6SjJ0ZjBZMEpTSzNQenRv?=
 =?utf-8?Q?EpBHlFvSVVBDY7g8aBl86O7u6hQ6uR78/CJ7E=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <592B128C8CBE0C43A9775763FFCDDCDC@EURP191.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-061ba.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BESP191MB2872.EURP191.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ef96b4f-5041-4f87-e4b8-08df68e6e1a5
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Jan 2027 15:41:34.7074
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXP191MB2675
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_074140_649407_C2FECB91 
X-CRM114-Status: GOOD (  13.91  )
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgS2VpdGgsIEplbnMsIENocmlzdG9waCwgU2FnaSwKClRoaXMgaXMgdGhlIG90aGVyIGhhbGYg
b2Ygd2hhdCBLZWl0aCBkZXNjcmliZWQgb24gMTQgU2VwLCByZXBseWluZyB0bwpNYXRldXN6J3Mg
Im52bWU6IGJ1bXAgZ2VuY3RyIHdoZW4gY2FuY2VsbGluZyBhIHJlcXVlc3QiOgoKICAicGVyaGFw
cyB0aGUgY2FsbCB0byBudm1lX2Rpc2FibGVfY3RybCBzaG91bGQgYmUgY2FsbGVkIHVuY29uZGl0
aW9uYWxseQogICBpbnN0ZWFkIG9mIG9ubHkgb24gYSBsaXZlIGNvbnRyb2xsZXIiCgpFZHVhcmQg
WmF0ZWV2J3MgIm52bWUtcGNpOiBkaXNhYmxlIGFjY2Vzc2libGUgY29udHJvbGxlciBvbiBlcnJv
ciBwYXRocyIKZnJvbSAyMyBPY3QgZG9lcyB0aGF0IGZvciBhIGNvbnRyb2xsZXIgdGhhdCBpcyBy
ZWFjaGFibGUgYnV0IHJlcG9ydHMgZmF0YWwKc3RhdHVzLiAgVGhpcyBwYXRjaCBjb3ZlcnMgdGhl
IGNvbnRyb2xsZXIgdGhhdCBpcyBub3QgcmVhY2hhYmxlIGF0IGFsbC4gIEluCnRoZSBzeXpib3Qg
dHJhY2UgbnZtZV9wY2lfZW5hYmxlKCkgZmFpbHMsIGFuZCBpdHMgZmFpbHVyZSBwYXRoIGhhcyBh
bHJlYWR5CmNhbGxlZCBwY2lfZGlzYWJsZV9kZXZpY2UoKSwgc28gYW4gYWNjZXNzaWJpbGl0eSB0
ZXN0IGlzIGZhbHNlIGFzIHdlbGwsCm52bWVfZGlzYWJsZV9jdHJsKCkgaXMgc3RpbGwgc2tpcHBl
ZCBhbmQgbnZtZV9yZWFwX3BlbmRpbmdfY3FlcygpIHN0aWxsCnJ1bnMuICBUaGUgdHdvIGNvbXBv
c2U6IGhpcyBjaGFuZ2UgY292ZXJzIHRoZSBjb250cm9sbGVyIHRoYXQgYW5zd2VycyBhbmQKaXMg
dW5oYXBweSwgdGhpcyBvbmUgY292ZXJzIHRoZSBjb250cm9sbGVyIHRoYXQgZG9lcyBub3QgYW5z
d2VyIGF0IGFsbC4KClRoZSBwYXRjaCBkb2VzIG5vdCBjaGVjayByZXF1ZXN0IHN0YXRlIGFuZCBu
ZXZlciBjb21wbGV0ZXMgYW55dGhpbmcuICBJdApvbmx5IHNraXBzIHJlYXBpbmcgYSBxdWV1ZSB3
aG9zZSB0YWdzZXQgaGFzIGFscmVhZHkgYmVlbiBjYW5jZWxsZWQsIHNvIGl0CmNhbm5vdCBjb21w
bGV0ZSBhIGNvbW1hbmQgdGhlIGhhcmR3YXJlIG5ldmVyIHNhdy4KCkJ1aWx0IGFuZCBjaGVja3Bh
dGNoIGNsZWFuLCBidXQgbm90IHRlc3RlZCBhZ2FpbnN0IHJlYWwgaGFyZHdhcmUuICBUaGUKc2Vx
dWVuY2UgY2FuIGJlIHJlcHJvZHVjZWQgaW4gUUVNVSB3aXRoIHZudm1lCihnaXRodWIuY29tL01h
dGV1c3otTm93aWNraS1FbWJlZGRlZC92bnZtZSksIHdoaWNoIGhvbGRzIGNvbXBsZXRpb25zIGJh
Y2sKYW5kIHJlbGVhc2VzIHRoZW0gYWZ0ZXIgdGhlIHRhZ3NldCBpcyBjYW5jZWxsZWQuCgpUaGFu
a3MsCk1haG1vdWQKCk1haG1vdWQgQWhtZWQgKDEpOgogIG52bWUtcGNpOiBkb24ndCByZWFwIGNv
bXBsZXRpb24gcXVldWVzIG9mIGEgY2FuY2VsbGVkIHRhZ3NldAoKIGRyaXZlcnMvbnZtZS9ob3N0
L3BjaS5jIHwgMjYgKysrKysrKysrKysrKysrKysrKysrKystLS0KIDEgZmlsZSBjaGFuZ2VkLCAy
MyBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQoKLS0gCjIuMzQuMQ==

