Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D0DF606A325
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 15:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vEeQHkPQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bVNs+kSOJlszBGQFzafQWueIheMGl94pX+0s55G082w=; b=vEeQHkPQs0QF3g
	TJNCb2VeQz1ff5v9MTmlPxEUiUQBhFl0lGOzjXl0QFQ9yEWGuZJCNFviaBu/ktx8ggTi7cPgfG8tv
	FLRxKkG8hnKwH0QLa0w5S8aL9ocNOVHZnHV12GweKtBydzPr35clKCUStPnIPMRG57v/QDFEqA82o
	40ti/gTwoFDdoIaM4c6J6n4wWSurgKc7zQkXyewFrRGT4zV4Tf/lYLnkRELk2RjO36BMbuXvUCKRx
	RHsEt9tGsie1Hww1HJs4odZdWDfkv+pWK/xrCdP+pWjy3ZJTTyjz7YdkBgIJS5t3NKNGkKnsSBD4B
	b3PSdjsOkLDyJ1XhPDCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3lP-000000058Ka-3od1;
	Mon, 30 Nov 2026 15:58:00 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3ke-000000056wp-2U72
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 15:57:18 +0000
Received: from pps.filterd (m0109332.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjX93696256
	for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 07:57:09 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j7wjhhrqh-8
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 07:57:09 -0800 (PST)
Received: from twshared83988.15.frc2.facebook.com (2620:10d:c0a8:fe::f072) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Mon, 30 Nov 2026 15:57:05 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id A11952FCE29CD;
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
In-Reply-To: <20261124121349.1861269-1-kanie@linux.alibaba.com>
References: <20261124121349.1861269-1-kanie@linux.alibaba.com>
Subject: Re: [PATCH] nvme-multipath: delete the ANATT timer after draining
 ana_work
Message-ID: <179605421264.2842583.3459163619490175385.b4-ty@kernel.org>
Date: Mon, 30 Nov 2026 07:56:52 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX3ij4OUx06TS2
 yd90msxR6lqvUZnnCc4me9PbEGduLABT04OmqTShY6yaYn/bfxCn64/vE2VBOWvdkx0GoYe5NrV
 6QBLnS/XC3uc75iJQfmQmydpzQWx6GU=
X-Proofpoint-GUID: NSAzWCmc9bOUY0NHNbyFVW04OZ8kMso7
X-Proofpoint-ORIG-GUID: NSAzWCmc9bOUY0NHNbyFVW04OZ8kMso7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX/q8wgC50Y4Dy
 DeNy86IXOJCsN3XcCC52kfYRhRC7IKx2U43SbH5GSBtE4nVv+I4UxHp50JpP59hfMnmWalTzjXK
 zS4Tp8mN1OJ4bX5enJ2d8WqcjWIb7kc+FtATA4CJetNHTmK0+fDITaiwANLYCK1UyksZqWIj5qR
 52p6hm3hwFS1fHoF9Q3Smnaaj/+VGfU4cM79mEOjotluamiSRwa8j75hHIFhZKoHvW7bsz+pAkU
 YuwQLxIx6ohyXywpG0yzVFtKgB7WiQGE0rwQSsR8fMmT4lbP4JxeOnfT7XqP2FefB4Ow0Kqg0Nk
 05CSX+YRsW0JtX0Qm5sk5mJgaOoW0vngV3ca99KxY5zH0Lk7KQ42lN9GhqZLU99OON9F9DoRjxN
 EnTF8TbTLgs09+wX0Z2FnwX67F3rEhwqRZIJKaLBszj/JkQaMCJPQw900O9z7UWrd3GfuzXR3Qm
 ZqCCzctVjrzU5AJX0+Q==
X-Authority-Analysis: v=2.4 cv=Kv7YSmWN c=1 sm=1 tr=0 ts=6b0d9cd5 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=xtH7KyWI9dI7BmFOsl-x:22
 a=VwQbUJbxAAAA:8 a=yYhY4O993KcR_y-9NQMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_075712_774745_0F4B5CA3 
X-CRM114-Status: GOOD (  13.51  )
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

On Tue, 24 Nov 2026 20:13:49 +0800, Guixin Liu wrote:
> nvme_mpath_stop() deletes the ANATT timer before cancelling ana_work.
> An ana_work that is already past its controller state check can still
> read the ANA log and arm the timer after the timer was deleted. The
> controller is then freed with the timer armed, and nvme_anatt_timeout()
> dereferences the freed controller when it fires.
> 
> Cancel ana_work before deleting the timer so it cannot be armed again.
> Also delete the timer in nvme_mpath_uninit() after draining ana_work:
> commit 9b657c565984 ("nvme: stop asynchronous event work before ANA
> teardown") added the work drain there because ana_work has multiple
> producers and nvme_mpath_stop() is skipped once ana_log_buf is NULL.
> The timer needs the same treatment before the ANA resources are freed.
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvme-multipath: delete the ANATT timer after draining ana_work
      commit: 083775310ce4fa21fa80f82b852f85de05f30329
--
Keith Busch <kbusch@kernel.org>


