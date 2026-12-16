Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F186606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 15:36:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BEgwqgsV;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=LJy/JKmy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EpjyVfebrq6p1OA4Hoxtih07NauHXrLQfEjNhYiJOU0=; b=BEgwqgsV0GBnsM
	y4nS9/5X74+meNh10PDAGP7k3578G1n4I3BXPD3vzApUfgKwDRFPBETEG4/1wZrkUCH1fZCFGHFf4
	OwNgk9P6kGXTF1C7k5LkBu6Q/f3ff5T91AlOrnh9iRwmzpeW/quYyybTNDFLXCiLPDLkp9a+EHcxf
	X/7mHQAPSglzvQ5o1G67QQRqq5zg2+COEDLMKfJ2x1YvrFV5FKsKS2whFFM83CGFAEXmuncg55cZB
	2qXa93MaueiuzT+gqLHiNFoUJEOOXewxb1xH3FHklQIeHzsLvRR4QlUEZ2+eiw62XtnmeAo3/5Fnx
	LuiNzGV+rFYZPQy+0QQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdr3k-0000000ECQZ-2FO2;
	Wed, 16 Dec 2026 15:36:52 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdr3g-0000000ECP1-0B0Q
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 15:36:49 +0000
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBdA6W1770283
	for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 07:36:47 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=EpjyVfebrq6p1OA4Hoxtih07NauHXrLQfEjNh
	YiJOU0=; b=LJy/JKmyAjXLyzSfGIKdFQRBV/09xdjWQuHWI0w+cZtnVSWMlBkK5
	aDj7JAQURL6aH5oaGZ5cCKr1vOTyO3QrSWEiqltjTmoLo3aV/sn9jzJpzGF1o5qX
	G0nWOCV4DCBdD8XnMi/3Pn+/syLmyDrVPA/Bc1NrbHJfumAObC0n1+U0aNzWsqBL
	oBezpIc1NBpeCWgEcK1YINSLER5WCqyiF+8aDnVN393+ku301z/5bkV0n02L3BIO
	I1RDsxIUp//QiCxVq1gI3YNX/8VZqz/NCEhNnJ2jibH+dZ/ojjatN7exeINB+5AC
	kZbWNQAbdy1dh3XBWo0Qqu5KBS2XbagFg==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jk59g1fse-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 07:36:47 -0800 (PST)
Received: from twshared11016.03.snb2.facebook.com (2620:10d:c0a8:1c::1b) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Wed, 16 Dec 2026 15:36:46 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 088D230C8A45D;
	Wed, 16 Dec 2026 07:36:40 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>, Chung-Wei Lan <zwwe1f@gmail.com>
CC: Hannes Reinecke <hare@suse.de>, Keith Busch <kbusch@kernel.org>,
        <linux-nvme@lists.infradead.org>, <stable@vger.kernel.org>
In-Reply-To: <20261215191826.110245-1-zwwe1f@gmail.com>
References: <20261215191826.110245-1-zwwe1f@gmail.com>
Subject: Re: [PATCH] nvmet-tcp: use an aligned buffer for the TLS record
 type
Message-ID: <179743540003.1990787.15002033304665616833.b4-ty@meta.com>
Date: Wed, 16 Dec 2026 07:36:40 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Authority-Analysis: v=2.4 cv=cdhHPXDM c=1 sm=1 tr=0 ts=6b22b00f cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=03ozwUkBphtHgyqjj1sw:22
 a=VwQbUJbxAAAA:8 a=P5PeRyHCSY0NnE5sMf4A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: gFifgg4Y7CRZEV2TkNTH_uEG4v4_FFyU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX9NMg9pp9sp0Z
 uCXIyIgNK7sJmkDHeibVwA93SV4nVG9n/DcxqlBF+6gG8SE9MODdEj5SgdEDnXqUfZpES442yOQ
 1rgoW/AqI80USLtR30kFPkXAnizRhyqJyvxdOXayUzZO+z8fkZZiGG38uvatGG4BKZcgEE8v2LR
 AmFvNDlbvJf/n5q/vBaTtSS4Hpv6CcGgsGnYlHsikSlxyBCSGjXZ61QnUmAjlTeuoMNnoqTytw4
 O0h2UeQ+VjdbzzKOvL+nt8Kbw3o/ykOKp/YFksyzk7ppRbi2p4flSU8w/BRvEFHtpxutivcTM7E
 ssP5vi8dayZPjacYkKVKrUDZgtDY3CuMyQBLuleHSPD0sJOlk9FX9S22e7vMzL2O7lb8affuLpu
 iZtJYqIag13iLQdKwaMc+ZppgNwSaoxHPXY2WKMWiSYhUYcbdltOZkd+hwQEZwKhVDJVtVaQeAJ
 2nRJnF+OJNgMUEJzPug==
X-Proofpoint-GUID: gFifgg4Y7CRZEV2TkNTH_uEG4v4_FFyU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfXzBpg0iuUWJ1h
 GveFiUnhJi/BhTlKLpo1ld8CZwYl6z69R7i43Vm+EWuSry+2wP5Pu0Yx4f5fwzxhhk7eQi/rvr3
 M6MAcZsd70xzgae6SCHuPiGqu8cc79E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_073648_208882_34F8E703 
X-CRM114-Status: GOOD (  10.18  )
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 03:18:26 +0800, Chung-Wei Lan wrote:
> The buffers that receive the TLS record type are char arrays.
> put_cmsg() and tls_get_record_type() access them as struct cmsghdr,
> which needs a stricter alignment than a char array has. The buffer in
> struct nvmet_tcp_cmd is misaligned in practice: recv_cbuf sits at
> offset 516 of the struct on arm64 and at 508 on x86_64 (defconfig), so
> every receive of command data on a TLS queue stores the 8-byte
> cmsg_len at an address that is 4 modulo 8.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet-tcp: use an aligned buffer for the TLS record type
      commit: edca518f8a5cdfd79dc0ee0052515006f582a42c
--
Keith Busch <kbusch@kernel.org>



