Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC5C606A32A
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 17:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3YqPXNcV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nop8ZhI5GY+Ea1PAXNcSyhVw/N33D4Teetp5ySQxJh0=; b=3YqPXNcV0XKuns
	2r90hY++L9NuwPaJ/ag9RP6gCvlsXBqcHqP//IqeNFciAqlfC9b5xOmQtcCAIzzc0IMm8206st4a7
	NOSaDUWnoy4ixgNZLtMzO5a1y0FvilAJta0iWUNGBmn/W5tfQ/f1W5ZF2S5ATjI0IXlhQL4MGdxcH
	v39ezB8fEjIiDAbSbPV2nOuD9wuEr6AYW+l+vR9KXLBviDAvwL58xtkSij3gjJeCjQBeOX6g9mAU0
	a2JQVgHtAh7ShP8MkhXyfoDTsuK7KBGdR6EzGlP+VF/KATCvm7+BWFpCLlUUP/iKYo9Lw1w1x6tNH
	+D0BjtRkK7yWEwtGlnUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm3v-0000000BuVu-0eAc;
	Wed, 02 Dec 2026 15:16:03 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30] helo=mx0a-00082601.pphosted.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm3o-0000000BuTS-0J03
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 15:15:58 +0000
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQrLN352866
	for <linux-nvme@lists.infradead.org>; Wed, 2 Dec 2026 07:15:55 -0800
Received: from mail.thefacebook.com ([163.114.134.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4ja13wrj68-8
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 07:15:55 -0800 (PST)
Received: from twshared24494.03.snb2.facebook.com (2620:10d:c085:208::7cb7) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 2 Dec 2026 15:15:52 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 74E092FE84E8A;
	Wed,  2 Dec 2026 07:15:36 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>, Nilay Shroff <nilay@linux.ibm.com>,
        Daniel
 Wagner <dwagner@suse.de>, Hannes Reinecke <hare@suse.de>,
        Guixin Liu
	<kanie@linux.alibaba.com>
CC: <linux-nvme@lists.infradead.org>
In-Reply-To: <20261201115345.2349875-1-kanie@linux.alibaba.com>
References: <20261201115345.2349875-1-kanie@linux.alibaba.com>
Subject: Re: [PATCH 0/4] nvme: small fixes from a drivers/nvme audit
Message-ID: <179622453647.3405999.16331727008557131788.b4-ty@kernel.org>
Date: Wed, 2 Dec 2026 07:15:36 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfXyQ5oxIHPSn8T
 mRmlXrJYZvm2o+NNhtWQIAKF7uGl2/S8rZdwaRAn5aWsA5SRwP2E2V56sqxiJGugeT/9Xcv+vC9
 rTiG94IE/OQdGeUI8/xCzTMyqtfumB0c0OAUlaE3fbE3SAlmrS45fawaXUgoF2U5a89Hf7JYnWA
 KDd08r6wmGjb1jsHlwGHxEreF43/d4c9DYEYr+C40H7j6/uNypRwRYnLLrWVYzK7JyPkKrMsX8q
 u2e7jgagclFjLeSxf2+E5RWir60HUtYFjSh7A2v+OOdWvSfX3TEyExW/vIbc7wX/yBJBTPuPmK1
 aHHUlOyucKdtCeW74d0gT+w3mhUZuCELj1mLG6V/VgEXXsNHeMe6gCOgH0DnByHv8vicD7tM5Fs
 UrwnZphKViC7mzcGLUxxeXfGuAb9bj95omMZRejff6Cr71Iex14EIYclx6bDYWka93rCamifT+x
 8L4umeU3YYKiIy674gQ==
X-Proofpoint-GUID: kA2G3tYbDp_WWyd0Qb-gOE19H_Y4eziP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfXznwXuiv6zt4g
 1XRUS9Ng92hDagXJx7GnoquQPBGJqzsckBHURJkNdp75VM2h83S4xMHgaKFimYmY3kQJkEOdEfV
 db+AmwcGze5IhKgVPH4qAbp4LJYOwds=
X-Authority-Analysis: v=2.4 cv=N9K8hG9B c=1 sm=1 tr=0 ts=6b10362b cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22
 a=VwQbUJbxAAAA:8 a=BK25f8zoUHlA0M1TdXEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: kA2G3tYbDp_WWyd0Qb-gOE19H_Y4eziP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_071557_943679_6887F2DF 
X-CRM114-Status: GOOD (  11.22  )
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

On Tue, 1 Dec 2026 19:53:41 +0800, Guixin Liu wrote:
> A static audit of drivers/nvme turned up a set of small, independent
> bugs. This series collects four of them; each patch has its own
> reproducer and regression run, described below the --- line.
> 
>   nvme: guard nvme_strlen() against all-space strings
>     An all-space Identify field drives the length negative and reads
>     before the buffer.
> 
> [...]

Thanks, applied to nvme-7.4.

[1/4] nvme: guard nvme_strlen() against all-space strings
      commit: 5819086dff9a5662425f45997fc95ca0e62379be
[2/4] nvme: trace the Set Features Save bit from the right position
      commit: 14524b11b49ff2e9154491a415f78b9f313a94de
[3/4] nvmet-fc: clear the DMA address of the fod that failed mapping
      commit: 735f59e7de3499858d434c92a941a95dfc16dba4
[4/4] nvme-fcloop: initialize port structures before publishing them
      commit: d2590da0412eef1b0d625651303bfbc117d06a3c
--
Keith Busch <kbusch@kernel.org>


