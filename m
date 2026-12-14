Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D2F606A327
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 16:52:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2/laah35;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=NZbLMUDd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6xGSe8pQLtlf26a5B7wrRuQL5YyhppVuXyNG/lsFYhE=; b=2/laah35R44pFK
	84j0Ao9SdGwqya4R5ztHqPv4uNENMZOdwW/Gzwxcw6DkcBTUNE1G6x9G0rjePnBL81GH3qhVuA6Lf
	k8cAD5T7qm7awdyzW/YJ36SGWIFVcT/cBUqR6KLr/kE5b1EPYblEnHloix8YrXOzFUvEYymzOAKpq
	Ms8xaEFLuXk1wYveWQT4x2aQHbcGX2XjYZJVIPbRQaXWvG0+gvTcUFk0taygzDlVxZR0gI01ocMAS
	/lElshyUU+FHdtnhLVbVUyuVz1Fz8jXdlOP0vMiq+7/fCYHyb47BmuQlyE9fB7xeTvyYSOBoDEZgC
	+u3kQ5+VNUgUABILsObA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9IA-00000008HAo-3pkw;
	Mon, 14 Dec 2026 16:52:50 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9I9-00000008HAB-0Tc3
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 16:52:50 +0000
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEG9jIk476979
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 08:52:48 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=6xGSe8pQLtlf26a5B7wrRuQL5YyhppVuXyNG/
	lsFYhE=; b=NZbLMUDddLhUenTyAV9a+6iaFJhLOYYTCxj5HnRnSPSn0/8GVLM4Q
	N/GgbPU8lxGP8MD7yEzbi0+mQRgQra+aCOdjG3WFOo3hYuqsQ0zHL/P6qKWQifUM
	TiKD/O9keRPNbO9W1cccJDp0cOsdQQ0WdGWSQcBT7K0/IJgDS6sBFZjeVhxOnv2L
	Y6LZPRZwOsqWWKYbM8ySUYUR9SbAFpr17hFx3kf2fDlPALzMtNvixqLHN2e5heKL
	fbqDRzSJkAiyl+I88N1qyptJYIn+RCxJRIjrmhwAC+md0GoUclo38ThNUDy4x06w
	RSlDlz5Fjbk7HBUrnQnjiVyzv2L5SA05w==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh4u1hxn5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 08:52:48 -0800 (PST)
Received: from twshared16294.02.snb1.facebook.com (2620:10d:c0a8:1b::30) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 16:52:46 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 433E830AA4AF6;
	Mon, 14 Dec 2026 08:33:51 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Andrew Stellman
	<bugs@stellman-greene.com>
CC: Keith Busch <kbusch@kernel.org>, <linux-nvme@lists.infradead.org>,
        <linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261212032435.8982-1-bugs@stellman-greene.com>
References: <20261212032435.8982-1-bugs@stellman-greene.com>
Subject: Re: [PATCH] nvmet-rdma: reject inline data on admin queues
Message-ID: <179726603127.2108814.2219013430460443772.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:33:51 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-ORIG-GUID: xJyhNxgVILxcBXIr4dF0CPPSVu0ARvlT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfX+/KfxhKNb53A
 WU2xW06SXRBqKeM9Zu5Duv5PInXjH62VR9lKIfA+p/MRMOxYrb3Gph6sXPTVx3HcTQ3SJF7oLHx
 I4RWfqh0A3cmJ/PIgarpD/V6bnswQ3E=
X-Proofpoint-GUID: xJyhNxgVILxcBXIr4dF0CPPSVu0ARvlT
X-Authority-Analysis: v=2.4 cv=Uqv2pOwB c=1 sm=1 tr=0 ts=6b201ee0 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22
 a=VwQbUJbxAAAA:8 a=8AdAlcKCrR0SRqr1kKgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfX1ORoZNZbuCXY
 BdBkJxvliQsXtkxVV9sfnKwf7FumdwTNhciFZYI5t7PzyfqeUVVT8Gm+1tbpo0d1ByLDYQP5UW/
 1bjIZ7N/8SzNQeISAV2qcywBQenQSyWZtcePSyT7TDap3Bll1XOanFLMFO5ajAi8bWMwRKjjnl8
 EHXfaZ6FKsLBSsbDNH+dd7MrBKDfJCbn64EaD+OObiYewCt7xFjVX1GGfqYeDU8reWjTuNQbMG9
 oxo84LsZwz6N05diuQGMjf6BQIAfVZesdJfTUZekPLh0mNz0q/aY2Z8Msw2/sJQCciwSGEudoWk
 zdtZv53S4MIb4c88vZ/zD2DR09o9byxokPqU9sS7fDIudGanOL4gVXB694Fovg48lO+rdjklZOp
 446JGf3iIxQdlBhSz83NNP3lTbwsRKHQU9dRq+/b2WuxygM1spGCT3vf1/ZNEq0/gQvlwe6UMKe
 q4sZBo09sFBnqA5xxew==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_085249_189713_ABFE5A8D 
X-CRM114-Status: GOOD (  10.06  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 22:24:35 -0500, Andrew Stellman wrote:
> Admin queues don't have inline pages, but nvmet_rdma_map_sgl_inline()
> doesn't check whether the command is on an admin queue before mapping
> inline data. In testing, this caused a kernel Oops in
> nvmet_copy_from_sgl():
> 
> [   37.875755] Unable to handle kernel paging request at virtual address ffff700200000000
> [   37.875758] KASAN: probably wild-memory-access in range [0xffff801000000000-0xffff801000000007]
> [   37.875760] Mem abort info:
> [   37.875760]   ESR = 0x0000000096000005
> [   37.875761]   EC = 0x25: DABT (current EL), IL = 32 bits
> [   37.875763]   SET = 0, FnV = 0
> [   37.875763]   EA = 0, S1PTW = 0
> [   37.875764]   FSC = 0x05: level 1 translation fault
> [   37.875765] Data abort info:
> [   37.875766]   ISV = 0, ISS = 0x00000005, ISS2 = 0x00000000
> [   37.875766]   CM = 0, WnR = 0, TnD = 0, TagAccess = 0
> [   37.875767]   GCS = 0, Overlay = 0, DirtyBit = 0
> [   37.875768] swapper pgtable: 4k pages, 48-bit VAs, pgdp=0000000044d58000
> [   37.875770] [ffff700200000000] pgd=0000000000000000, p4d=10000001000b6403, pud=0000000000000000
> [   37.875774] Internal error: Oops: 0000000096000005 [#1]  SMP
> [   37.884829] Modules linked in:
> [   37.885258] CPU: 4 UID: 0 PID: 119 Comm: kworker/4:1H Not tainted 7.4.0-rc6 #1 PREEMPT(full)
> [   37.886350] Hardware name: linux,dummy-virt (DT)
> [   37.886723] Workqueue: ib-comp-wq ib_cq_poll_work
> [   37.887293] pstate: 21400005 (nzCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
> [   37.888171] pc : kasan_check_range+0x98/0x1a8
> [   37.888711] lr : __asan_memcpy+0x3c/0xa0
> [   37.889124] sp : ffff800080eb7710
> [   37.889537] x29: ffff800080eb7710 x28: dfff800000000000 x27: ffff0000ecc2b230
> [   37.890260] x26: 1ffff000101d6ee8 x25: 0000000000000001 x24: ffff0000ed244800
> [   37.890897] x23: 0000000000000400 x22: ffff0000ed244800 x21: ffff801000000000
> [   37.891690] x20: ffffde780dbc7320 x19: 0000000000000400 x18: 1fffe0001c096d48
> [   37.892199] x17: ffffde780e8cb6a8 x16: ffffde780e8c926c x15: ffffde780e8b53c8
> [   37.892702] x14: ffffde780d432dbc x13: 0000000000000000 x12: ffff700200000080
> [   37.893130] x11: 1ffff0020000007f x10: ffff70020000007f x9 : dfff800000000000
> [   37.893560] x8 : ffff8010000003ff x7 : 0000000000000080 x6 : ffff700200000000
> [   37.893990] x5 : ffff801000000000 x4 : ffff700200000000 x3 : ffffde780dbc7320
> [   37.894426] x2 : 0000000000000000 x1 : 0000000000000400 x0 : ffff700200000080
> [   37.894883] Call trace:
> [   37.895045]  kasan_check_range+0x98/0x1a8 (P)
> [   37.895315]  sg_copy_buffer+0xf0/0x1b8
> [   37.895548]  sg_pcopy_to_buffer+0x14/0x20
> [   37.895791]  nvmet_copy_from_sgl+0x70/0x104
> [   37.896052]  nvmet_execute_admin_connect+0x204/0x544
> [   37.896350]  nvmet_rdma_execute_command+0x1e0/0x334
> [   37.896647]  nvmet_rdma_handle_command+0x378/0x9e0
> [   37.896937]  nvmet_rdma_recv_done+0x288/0x794
> [   37.897201]  __ib_process_cq+0xc8/0x1a0
> [   37.897434]  ib_cq_poll_work+0x48/0x148
> [   37.897667]  process_one_work+0x5f0/0xcb8
> [   37.897912]  worker_thread+0x3ac/0xaa0
> [   37.898147]  kthread+0x36c/0x41c
> [   37.898345]  ret_from_fork+0x10/0x20
> [   37.898566] Code: 14000004 91002084 eb04001f 540006e0 (f9400086)
> [   37.898930] ---[ end trace 0000000000000000 ]---
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet-rdma: reject inline data on admin queues
      commit: 103bc807651218dfc831b096c7fca3b34d358ace
--
Keith Busch <kbusch@kernel.org>



