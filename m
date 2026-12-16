Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B930F606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 15:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GCpqbffg;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=lWg+TDvA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pmT9cNEl/kx6uPD9ycvwvt2QlGj4SgP3JNjD+4pb4AA=; b=GCpqbffgg78yZR
	5x8VZlHudOidbor9rWqSYs1DJwUjpNobk4Wcd7bE+fHogz+VXRvVDzJ+NzIrXHDAXGqv0nBVv9mp7
	cYKN33m6dNzE21q62UzOVrIpftXg+1+CMg3KEw13PEIAPPM71AmXfCrhrb+LsVuZZ4uZ9wR08HYsP
	mFSry0LUDh+TiZ1wFK662H+8WeSDKbGShiFQ6xcOTzOYO6nl6RkXotAq25VaW7LUv2bolnPmhOgGe
	f81bQziy+YJPqd9WyEgU++fAMhCWoTPQv4omuFFACnVKjlSX/9oqJUunE6VaFWHVYgXr8M91C5GJ0
	oRNDKTDv5fDnRERIGG3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqV2-0000000E7sO-1q2S;
	Wed, 16 Dec 2026 15:01:00 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqUq-0000000E7oi-0Z1M
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 15:00:53 +0000
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBcUG11769097
	for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 07:00:46 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=pmT9cNEl/kx6uPD9ycvwvt2QlGj4SgP3JNjD+
	4pb4AA=; b=lWg+TDvALVaPKZ7NeMAolHm5v1/u1nhGXvpS6IpGjl/+Q730a+Gt+
	nujwScdVB8rU3gskAzgYudjgZwVWt9XnGDtODmJCl8CsFnncQYI4ZCiCL988wWzT
	Cn+ZYm1XBmB1D/JLpq7Fx89ftBGOWdDaO1V+R1pRH2cKAymGsUBV4q7VKEivrt1Y
	yqCk6UJ0qhQGJMRu36mVu622eX+72aIB0TyGHWzp6EKx1U1nLW9fRg+gWAOkD4Xp
	uF/kmycMpJR3dPhxKJ1kax/Vte1pgbav69YGmzDHo3UOi2Bb8GiGwWOWFnSBXrVa
	Z5aPC7/zziradSPQOVeygn4X5USuPz5TA==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jk59g17hm-3
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 07:00:43 -0800 (PST)
Received: from twshared71505.17.frc2.facebook.com (2620:10d:c085:208::f) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Wed, 16 Dec 2026 15:00:40 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 69FEA30C84F19;
	Wed, 16 Dec 2026 07:00:34 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <ming.lei@redhat.com>, <cachen@purestorage.com>,
        Diangang Li
	<diangangli@gmail.com>
CC: <linux-nvme@lists.infradead.org>, Diangang Li <lidiangang@bytedance.com>
In-Reply-To: <20261214123347.1199519-1-diangangli@gmail.com>
References: <20261214123347.1199519-1-diangangli@gmail.com>
Subject: Re: [PATCH] nvme-pci: serialize retry queue deletion with
 shutdown_lock
Message-ID: <179743323443.1641425.7308155571270364780.b4-ty@meta.com>
Date: Wed, 16 Dec 2026 07:00:34 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Authority-Analysis: v=2.4 cv=cdhHPXDM c=1 sm=1 tr=0 ts=6b22a79b cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=03ozwUkBphtHgyqjj1sw:22
 a=VwQbUJbxAAAA:8 a=7O9wRa_15cG7kNo_8_oA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
X-Proofpoint-ORIG-GUID: OVZFclaXolwAkcwFwEj-t8sPRnDHJQtr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1OSBTYWx0ZWRfX6PxLQZFwo9dE
 H4MGMPq40v18W7sN8xUGsSoezMGdXatkhChn72HQ4CAJ9DsVZfjpDxJhGtjt4AfFzGUSSuHwd+5
 od3xGu5m9+fLFF61HdY3PzR4w35Xfw4kFlqWiYx9Eo9BvtP/FZelnBjHN1Qpo6QdNx412g07fED
 UTiVznX7dwo8wlJr7Ot86bVBw/xXkNJj1CyUnL/GDyWvU3mXUz8Hb+A3Gl5e9Cu28Z/+HFbiW4R
 ZaaiQf4Jbf/Fe5t3ymy93dIJiDQurNBX7NIukSr93LyX1uNwTBUBb13e/Wn/4jKma3Bl4cIBfMo
 YtdZfiJoBeW6Ye10GblNVH9/qmRJdiTU2MKL/fw1mPuBXjhF3b7HCemjRlyEvrm8gTunpYHSmG8
 sKGQNSL5tEcbDlwZVKJf6ngJvvEhbQy4GsuL1DtdQRVqr3nhbabUNpsiFH6B4YMrlpghXqCo7Hz
 pxxHSf/Yroqs2WliwPA==
X-Proofpoint-GUID: OVZFclaXolwAkcwFwEj-t8sPRnDHJQtr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1OSBTYWx0ZWRfXxhvXZ5w096C+
 SNvT+bT+rYMa5QQWIuOqwEP5dAVfhIzkE6w7Z/B0pVkVhV726F/lbA9AVk973m8tOu2Yc6XjSI1
 ETUC8uUResdFWqy8phsyNfg2/HhjgSQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_070048_369220_83DDC0E4 
X-CRM114-Status: UNSURE (   8.38  )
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 20:33:47 +0800, Diangang Li wrote:
> If nvme_create_io_queues() creates fewer I/O queues than requested,
> nvme_setup_io_queues() deletes the created ones and retries with the
> smaller count. It calls nvme_delete_io_queues() before taking
> dev->shutdown_lock, which can race with nvme_dev_disable() from
> nvme_timeout(). Both paths call init_completion(&nvmeq->delete_done) on
> the same queue and reset delete_done.wait.task_list while the other
> caller is sleeping on it.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme-pci: serialize retry queue deletion with shutdown_lock
      commit: bc3920d3710fb435e7dc036550558e8dfd61afb1
--
Keith Busch <kbusch@kernel.org>



