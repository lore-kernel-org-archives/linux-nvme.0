Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92713606A32D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 16:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XvzwLXgg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=y7OevLEV6MMwveUXJUBBZrpjXA4GWC+6EcLv5MAP+AQ=; b=XvzwLXggvaGsvf
	7Q+pw74KXEQr30bb/rkj4FlAcCTnPobF7CFTX+u/Ytk75zX5aYJ0H6fUTiQCpYUDp7PgH8WhW8lTG
	d/Q7KFBCgWEXtaXBdc3qh3HtvYR3zBqGsDPeSa3agYpVWrxTZISTyiggBhGGhnmslFAc4iuirAbGe
	X+GyKrLMBkAlgu48XfLQCWyvBcl2MDnWD5funnEeAk4+EwcW+uCDI68gGXGjiBAwFVqbw1a/tjKpm
	s62Im8HrwGC4UIrDLk3EisLkXZwk0UkJKOfS/SibvnIQPRb8BoBWDZiPOfzOMeaJTH57LCbUytE9k
	90oVHbflqzWT72ZUMKLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxpk-00000009YBX-08sq;
	Tue, 08 Dec 2026 16:14:28 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxpg-00000009Y9m-48lR
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 16:14:26 +0000
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Ejxhn520305
	for <linux-nvme@lists.infradead.org>; Tue, 8 Dec 2026 08:14:24 -0800
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jej9818hf-4
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Tue, 08 Dec 2026 08:14:23 -0800 (PST)
Received: from twshared25717.02.snb2.facebook.com (2620:10d:c085:108::4) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Tue, 8 Dec 2026 16:14:22 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id CCE73305D68A0;
	Tue,  8 Dec 2026 08:14:17 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Andrew
 Stellman <astellman@stellman-greene.com>
CC: Jens Axboe <axboe@kernel.dk>, Steve Wise <larrystevenwise@gmail.com>,
        <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261122233951.8912-1-astellman@stellman-greene.com>
References: <20261122233951.8912-1-astellman@stellman-greene.com>
Subject: Re: [PATCH] nvme-fabrics: limit nr_write_queues and nr_poll_queues
 when parsing
Message-ID: <179674645783.1809732.1881240144681452560.b4-ty@kernel.org>
Date: Tue, 8 Dec 2026 08:14:17 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NyBTYWx0ZWRfXyWqj/TGF1iSB
 ka4TN828X7qZyVEtiy8Ju8iwUl3Nz/SQeb5TJ7jc0sF+Mg389XyZkHUZbX28NC6XbULWcoSL3pu
 hYA0xgk6sPqQdaB45GGgA6Wui5uxA5k=
X-Proofpoint-ORIG-GUID: I4LhH8R1nYwrkX9dJaIInSAS0ADrXnqD
X-Proofpoint-GUID: I4LhH8R1nYwrkX9dJaIInSAS0ADrXnqD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NyBTYWx0ZWRfX3aIYYBer4ubp
 hZVoublcYDu8bB91CK5wKxFqsvdY7YokR4OKXAtVRDD2+yyvfUpjFwG8yv10jlfoVNQEKyErp+9
 /7u9TmwHnj1UkSM/T3vRj6mr8Qr1lhbLDDC8jSuumt90+s9xicwCjgSfXFEfRspE1Os/oNsx4F2
 V5MeH5Cm7h8lAQnwRcRkziwN3svPQbU94tR5x7+X0Deof+ozYDb0IgwslC+hAQc0AHvRIgOLrOf
 nwFSIU/vtaJgTSmr6Bufdw1BrucXbUTPjMmGquuflnH0xFy48WQV4BtAOqgcFk+TNdJ2qR0rXu7
 fD+LsWa1FzLnZTRmJOtq++gw1+kEoFM53cPjnSj7K2C+65YdN+8BCMbvJ4EGitlg9NumuXNMkRK
 qM5Bzrm96j4T7iPsR6ehkkDTS2bEB4igUm0mtA6nf2MpGNefbMGo/m6+4AV771B6Up6AkXVksa2
 mg/o3kiupzWJ/pR/pdw==
X-Authority-Analysis: v=2.4 cv=fZo4WEQF c=1 sm=1 tr=0 ts=6b182cdf cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=crHB47gyY4rKiduisYu9:22
 a=VwQbUJbxAAAA:8 a=fdhDoL_kFfNDt03xd_AA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_081425_029874_8270AC80 
X-CRM114-Status: UNSURE (   9.13  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.4 (-)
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 22 Nov 2026 18:39:51 -0500, Andrew Stellman wrote:
> nr_io_queues is limited to num_online_cpus() when the options are
> parsed, but nr_write_queues and nr_poll_queues are stored as given.
> nvme-tcp and nvme-rdma size the queue array with the unsigned int sum
> nr_io_queues + nr_write_queues + nr_poll_queues + 1, which wraps for
> large values, while nvmf_nr_io_queues() limits each term to the online
> CPUs and so asks for more I/O queues than were allocated.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme-fabrics: limit nr_write_queues and nr_poll_queues when parsing
      commit: 279e98da85361810b38b04f37f0918f5c75e69f0
--
Keith Busch <kbusch@kernel.org>



