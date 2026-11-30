Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90806606A31C
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 15:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=blCsNlcw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XnPz9NmEgrDBInvNfJXb7O/zvu2xbzh7Saq3rCDK6EE=; b=blCsNlcw+Xm+Bl
	nkEI2kkx6sPavCdt1RvsC5oD6e0RhRaWik/20hAFxht0iTOmPt2F2J/Qq12mYZTwTu2JFprf2o9NU
	HGY2nZrZxszfYzzkF14rGTVNxOUAfoXU55aV8ozctuAL5blLYWIWlbNjb4JyOWRl7mjkJ3jUaeRFm
	JTfHNq8w0rTVLwws3VxkciESPjZ6CtS6nIsue+e1BXoZLhR7UP5fhcYu88cXtDEwApxqfLjV3lhdX
	qb0Rcq1ynxkmzYiqMzwNc5TEZ+0jAy4SmA7V0pxhqV7FXaCY9oib16+NmgRr3BZ7qjCQ9yw7UtSZ/
	BlHjY8/Hv+eVi5gFLs6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3lO-000000058GA-2Nh0;
	Mon, 30 Nov 2026 15:57:59 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3ke-000000056wt-2Hyg
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 15:57:18 +0000
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjSn11784712
	for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 07:57:11 -0800
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j7vx9sbv6-6
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 07:57:11 -0800 (PST)
Received: from twshared25295.01.snb2.facebook.com (2620:10d:c085:208::f) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Mon, 30 Nov 2026 15:57:08 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id A550A2FCE29CE;
	Mon, 30 Nov 2026 07:56:52 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>, Nilay Shroff <nilay@linux.ibm.com>,
        Daniel
 Wagner <dwagner@suse.de>, Hannes Reinecke <hare@suse.de>,
        Guixin Liu
	<kanie@linux.alibaba.com>
CC: <linux-nvme@lists.infradead.org>
In-Reply-To: <20261125061453.230238-1-kanie@linux.alibaba.com>
References: <20261125061453.230238-1-kanie@linux.alibaba.com>
Subject: Re: [PATCH] nvmet: zero the reservation report tail beyond NUMD
Message-ID: <179605421267.2842583.6292571403871478422.b4-ty@kernel.org>
Date: Mon, 30 Nov 2026 07:56:52 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-GUID: 5isSHK-xvI02YBjjEImCCOCib7QDyjzk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX95MWEULunLmI
 cq/PyNEINFGOes5x58zi5qJlPEADN455s7jPgVp3fvc2N4onMcgM2MYRHDkh8kDStXUgJN8S9Bm
 tO3xttRTjtkisCdgHZvK/kPKSNDpVaW/BmnJqsFrtTU+Gt8/z9Eq+7Pe6RUVx2BpU8UVMSGfSLe
 EkC5ZkGLoI+Cg04lZbJfKLbw/82Vy/vFBaQMN5OlX+ZYafKFBWEiIBd5AHywMP8D6XtFkYyOlPr
 dW8Z9i6IhjdcJEJL2lwN9SDfalwGwtX/icQ6uu2M8sA1eTpwSlSWV+kDzF7tDw4bn9abexbS08v
 n2SEj5MTpFUBlLK3GG4BlKx9cZXHRRjGHhhaTDz8GEGbSX1SraxQ7prxhOMIEtDmzKmBnTA1EGL
 HnRJLo4MFOLcfwhxLPoNOpj/crw8HGgDe7qPEoLQs41Wi6NETj8Hkh8jE4IDgEauFJVmLM2WLM8
 wT/+GlRwlFM8L5iTsjw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX4D6shvWHYJON
 vVwt+tmkXEr/4mLmkFI8ABesK3DZeFneFTUoVhyVcnbcSh6TmAvY7Moety+9g8hU42xzU+QvTTM
 jOGG0+2uucoWiM7Omdk5GBOz7xpDS/k=
X-Authority-Analysis: v=2.4 cv=Eald0/mC c=1 sm=1 tr=0 ts=6b0d9cd7 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=03ozwUkBphtHgyqjj1sw:22
 a=VwQbUJbxAAAA:8 a=Dmi5jDSdWvzgvQnAcyMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 5isSHK-xvI02YBjjEImCCOCib7QDyjzk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_075712_637613_4ABCE561 
X-CRM114-Status: GOOD (  12.91  )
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

On Wed, 25 Nov 2026 14:14:52 +0800, Guixin Liu wrote:
> The reservation report handler allocates a buffer of 4 * (NUMD + 1)
> bytes and copies it to the command SGL, but the data is sent back to
> the host using the SGL length, which is independent of NUMD. When the
> host supplies a buffer larger than NUMD, the tail beyond the copied
> data is returned uninitialised, leaking kernel heap contents to a
> fabric host.
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvmet: zero the reservation report tail beyond NUMD
      commit: 781066b4224d6fab8523720e0689b224c54d3887
--
Keith Busch <kbusch@kernel.org>


