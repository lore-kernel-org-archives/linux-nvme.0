Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7174606A335
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 15:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WswacYaZ;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=gGdxZjJp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uTigM1nFjhliEwhI81IUejKS9VP+NRffjhBZ9ZTWd+c=; b=WswacYaZ+p6aLN
	gL4lrXC+dFENyxwP4vIJ/fB9XLoeQUqGOryJSkYSREvxHDZNXYoef1iAEOvJ0MI+pGbUOqXP1S4ja
	5wD7CiZhqyvXbmjSX1OIqc9MTknR763dfOTpEdltZhOFtMfpNSz11t4i+kTWhW6W8f2ciB+3/eb7o
	L4NK2eHRcjgDeS19mB7S/X4V3WwEQc6VcGujAhJ4x1ZoAWTKicsLqEPLbgcw31Y4nZKGe44fL3amo
	1Z6ZkcoXQLqdajn9koRJmQL5n/fmUnuJoQnTzr1b9bcSdQC9H4S1EjOwa0E/5sBJ2yCHlJjO8nYvF
	RIj0wJ55QWeHNgb6J9zQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgHa-0000000Fo0K-1NW6;
	Thu, 10 Dec 2026 15:42:10 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgHY-0000000Fnyz-0b0F
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 15:42:09 +0000
Received: from pps.filterd (m0528005.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA46sih2895332
	for <linux-nvme@lists.infradead.org>; Thu, 10 Dec 2026 07:42:07 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=uTigM1nFjhliEwhI81IUejKS9VP+NRffjhBZ9
	ZTWd+c=; b=gGdxZjJpGdr9msVBXfHeW4TyO1O/vLn7SgJB8YNr9ViWjx9XPJovz
	+hKhlAebVoVIjr5NNQVi1POt88A8Llu3NgoDGwQx4iBXGuRJLmV2LZh016KNiePs
	R8+aVuUMAImP3tXy8Wb947L49gG459OAmbD7Sj28D26G9NtMsf9HOvCMIckixx8g
	ocy6w36n7TzmfRSHF7eeMLhJ/lvSSc40uNGtLIH6ug7EOCoAA/3PS3tYaZ/4eXe0
	ZsiVqbaAicdnP85k0irrM6fJtqCmmAO5TW20ASSAeOMPohsYkn+BX/I4SU+N3g3v
	Y7kmjCy6Kz6qb39R+fvtKAim1EjzDjHDA==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jer8m6p6e-7
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Thu, 10 Dec 2026 07:42:07 -0800 (PST)
Received: from twshared16294.02.snb1.facebook.com (2620:10d:c0a8:1b::8e35) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 15:42:05 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 4A7BA3078B58B;
	Thu, 10 Dec 2026 07:39:57 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Christoph
 Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Prabhakar Kushwaha
	<pkushwaha@marvell.com>,
        Omkar Kulkarni <okulkarni@marvell.com>,
        Shai Malin
	<smalin@marvell.com>, <linux-nvme@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>, Lee Jones <lee@kernel.org>
CC: <stable@vger.kernel.org>
In-Reply-To: <20261210113055.2110235-1-lee@kernel.org>
References: <20261210113055.2110235-1-lee@kernel.org>
Subject: Re: [PATCH v2] nvme-tcp: Use RCU-safe netdevice lookup in
 nvme_tcp_alloc_ctrl()
Message-ID: <179691719729.2441095.9874865780064450751.b4-ty@meta.com>
Date: Thu, 10 Dec 2026 07:39:57 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX1mPQxaPmLmtu
 wQWaOhts1voIyH6s39nX7/5xGhMTr4r2LKOUSjEP72eGwbT5eXQhQPeEX5UIreCyDxMVE9jZLEF
 OBk2OecK1AF6+GS04yMlfiGsMdUx6PU=
X-Proofpoint-GUID: i1MPFwCJGxi9HaNB5WmmNKziWPuEIwDB
X-Proofpoint-ORIG-GUID: i1MPFwCJGxi9HaNB5WmmNKziWPuEIwDB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX+NFBqjFcWuSv
 gKsFNfKS+MN6RL2lDKMTiuEQox9iTvTuCMRLE0Iw2YDVGjS3YyUc+5znz7/k8rY4GKDOc/2B1kK
 vKBHUlTZiLiVO787gtNYp6uKO34SbIc14uVKINB/zakAiBU8BI2yo0yqwwwlglvy4KtRxUR9jQX
 dvnMgZ/0Rzcy5r0/Jj20iiKWTRWBL1xK1dyTbzwdzYYFCZyNgorJZblKIAaKOsIRjYaa2DvIT6C
 iqx+XYtLXd4Zzb21DSUYC3H1SCnSHp3iAREWbKZXRz36GbHdsUIbi4hGKdrOj8vH7dhQNfkLE33
 sV66W93UDzPQzmJpYmYG5OCQGOaora1jmt/owX272wjoecgSxat+lsPrDPm5bw6+TVZ/0nug5N5
 Wr+KBKx60lIR+/cZDW1ASZo4swwxnuwE9gZN1HmV5aj305qmog0KP73ZXIn4JW17VNyWPih0BmG
 Nay+X6D3e/NNUdLoIcQ==
X-Authority-Analysis: v=2.4 cv=AI2nyfLt c=1 sm=1 tr=0 ts=6b1ac84f cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=jCddH8ec0KUNCymVuxII:22
 a=VwQbUJbxAAAA:8 a=YbhGEqFyHPiuPEVDjbsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_074208_302618_D379CA00 
X-CRM114-Status: UNSURE (   7.92  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 11:30:46 +0000, Lee Jones wrote:
> nvme_tcp_alloc_ctrl() calls __dev_get_by_name() without holding
> rtnl_lock(), racing with concurrent netdevice registration and removal
> and risking list corruption or use-after-free.
> 
> Use dev_get_by_name_rcu() under rcu_read_lock() instead.
> 
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme-tcp: Use RCU-safe netdevice lookup in nvme_tcp_alloc_ctrl()
      commit: aaed3d4e89ac6c485dc36cae38a0ff796578a956
--
Keith Busch <kbusch@kernel.org>



