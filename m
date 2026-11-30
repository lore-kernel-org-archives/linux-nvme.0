Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E013C606A31C
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 15:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=00i2gLlX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fGtvssr4ReG4+pdtirHh9BOMbNbZgKVntK2Ic+Yyw+s=; b=00i2gLlXrS0EAO
	FEE4cuIcvlkdwLXUZzCFtA7Q5w3r7ztSwklCDjWkBTFWlgXHMYp+LEjjFFgCnO+mV7+3wubB2vY+r
	biklvqfyR4K93FzICsJeG0vzZkXFq4w2X5P80xM0/PN39Ex2ZpCaC1gN15gN5exmMVIqqHBUy447F
	B2an+Rie3/EjGymTbZlnM5FP2CtPe3k9rAe6soD+acKT3pVKaN+DvY4Nf7ICBWAxAZUJijJrQQwoK
	u+7soQOBPm9bPKgU9hs3c6ftqhimcRAgdmDHFs1hxwD4dYGw+d/dsGweQ3EgqzF4TQW/o3Ag0dqnQ
	vsqGo8EkJ3k5sVwFJy7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3lT-000000058Sk-2otI;
	Mon, 30 Nov 2026 15:58:03 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3kf-000000056yR-2ZhA
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 15:57:19 +0000
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjrM92530009
	for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 07:57:13 -0800
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j7wh498f4-14
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 07:57:13 -0800 (PST)
Received: from twshared18199.01.snb2.facebook.com (2620:10d:c085:108::4) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Mon, 30 Nov 2026 15:57:09 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id CE07C2FCE29D4;
	Mon, 30 Nov 2026 07:56:52 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Hannes Reinecke <hare@suse.de>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>,
        Andrew Stellman <bugs@stellman-greene.com>
CC: Jens Axboe <axboe@kernel.dk>, <linux-nvme@lists.infradead.org>
In-Reply-To: <20261130130102.22839-1-bugs@stellman-greene.com>
References: <20261129135247.80697-1-bugs@stellman-greene.com>
 <20261130130102.22839-1-bugs@stellman-greene.com>
Subject: Re: [PATCH v2] nvme-auth: validate DH value length when reusing a
 group
Message-ID: <179605421284.2842583.12896367439553525640.b4-ty@kernel.org>
Date: Mon, 30 Nov 2026 07:56:52 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Authority-Analysis: v=2.4 cv=L9iI0OT8 c=1 sm=1 tr=0 ts=6b0d9cd9 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22
 a=VwQbUJbxAAAA:8 a=_uxlvlb-oofUrq88kQUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: B-Fw_sIFBuZgpwwHXfUAyNZrQMax25hu
X-Proofpoint-ORIG-GUID: B-Fw_sIFBuZgpwwHXfUAyNZrQMax25hu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX5OTSgvDVLNRr
 qw+C6gu3Fhwc0omRVDMzBPraxHy+Ya9aqI2nzct8Qop/ytN3Gd8LV/ksElR3XdY3BQNLVg54bij
 edZXPYSjlLjJqGBf5icwiCyRAmD9JsW2RWwz3lqt0CFZfMzRSJnooLymfp61DmTyl5dskEaHxrC
 wUOWzP/dli7nI7ijN+8pBvdF6mMYDhQ9G52iJ1vISRdXgfuiU/SbIt36SBAYVac+uDEg2AIE0lh
 uAJyTRGyDSnmu12IIs4mdU+dbWFDwdh9dvGN1JhD0GoIl5RviKIje86J3H0TcqMZRnJ/QV7Xitm
 jg1KCnWAGgCdZrS7XfAqUEm/A33WZJ9AxPN5mpNV7VbDnyqd5jo6OlhHtTdLRh+llpAlW/SS8GE
 20VHYBV/HEfIz+v5lG7WsLb8yCV96+q5uPGH2MiVjgaBDWgEZQa5IEqVnSaeVfVVvYdb+AqrPwc
 hNOhc5dRdpJBqTeDI2A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX+Dngzvsa92t2
 0B3YAmDIz1/juzYdEGG2cX66Xws7fY8AvSSaizWdYxUqH8MPsKdjMzok2jlPRPRopMOnALp1Ujp
 XJCC40B6/fCJRMKTpINE4k+hLOSv0TE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_075713_687808_589B77A0 
X-CRM114-Status: GOOD (  10.88  )
X-Spam-Score: -1.2 (-)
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 08:01:02 -0500, Andrew Stellman wrote:
> When a DH-HMAC-CHAP challenge names the DH group that's already in use,
> nvme_auth_process_dhchap_challenge() skips the DH value length checks.
> A challenge with an empty DH value for a non-NULL group, or with a DH
> value for the NULL group, then returns 0, even though the same
> challenge for a new group is rejected.
> 
> Run the same two checks before reusing the group.
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvme-auth: validate DH value length when reusing a group
      commit: 5cce12122887aec39b5b9d289cd058c8c5ca2d16
--
Keith Busch <kbusch@kernel.org>


