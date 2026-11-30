Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEBF6606A31C
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 15:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WyDD79+g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NWOWuVnCkM2nxM8CBJmGOB99MB2SgiR406IQlT8TEtw=; b=WyDD79+gpyWA1s
	23ZmjC/qEQWaMi+ISFz4/kWuP4TRmWWB0U+ddV+kRf5BHmtzi2gALz35KkQdqMHTMMqx2ziEJ/ixZ
	iIqAenOzcEyDv5AC7S02glSd30bLEIdQtbSEXyVKaShVXcYkN7WZD9Km0IRyXWnzZ7QLVcVUsGCkc
	1GZmgdwRnnAraPb1gbkV9KxV6fKCOlocjPPuSR3Sjk1/QS9Lk9/TlgRKPZIAdsvifL7xm5OZnV+Zy
	R7fM5zqEC94Pg+inZmA3UrfM3ZEnnE3SzyaXIDGzcciQ1DCOEZqkDg7igWSqmhPWsao7Nfhbk4ZSK
	G8BnZUtKD4uX3J0ivDWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3lY-000000058gv-1v9I;
	Mon, 30 Nov 2026 15:58:08 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3kg-000000056yh-1nij
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 15:57:23 +0000
Received: from pps.filterd (m0109332.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjX9D696256
	for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 07:57:13 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j7wjhhrqh-17
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 07:57:13 -0800 (PST)
Received: from twshared91143.16.frc2.facebook.com (2620:10d:c0a8:1b::8e35) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Mon, 30 Nov 2026 15:57:09 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id C397B2FCE29D2;
	Mon, 30 Nov 2026 07:56:52 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>,
        Seiji Nishikawa <snishika@redhat.com>
CC: Hannes Reinecke <hare@suse.de>, Chris Leech <cleech@redhat.com>,
        <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261126085653.3339227-1-snishika@redhat.com>
References: <20261126085653.3339227-1-snishika@redhat.com>
Subject: Re: [PATCH] nvme-tcp: fix use of a released socket in
 nvme_tcp_poll()
Message-ID: <179605421279.2842583.2818877266317621905.b4-ty@kernel.org>
Date: Mon, 30 Nov 2026 07:56:52 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX1YwHVSYY/3qT
 SIPAtKDW1bRtqXrh5ta0A+NrpWBaQPJtE+PeTEtOi1UQwHojvFtyT4+ZHG2tDEf18w2QQY3Qzhn
 g5bfKV+ozRV4fyKwTE3PPFph/yqzcMU=
X-Proofpoint-GUID: TiKxB9eto__HKKIhBxhdXUKo00iRhk4y
X-Proofpoint-ORIG-GUID: TiKxB9eto__HKKIhBxhdXUKo00iRhk4y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX96IDOtU0OgTc
 iI6xLXgq7mq0rqVSfzehzNpqcL4yLy9efOnxxBp3qP/vwXOdFiFUcF1IMbB5p482Q+sHFifySQU
 KXsHNnBnnRBuOvS8WtijXSAXEzYIkjZfV40vw6IU1YVjnyCHVO6eS+1NVYQI8jUfyy1exFCoXa/
 N3o6E68NX4AmSV9qF7LrXVJKX/vkoML8SzZ0uGhXqjZIZuK2jCrleOQyy1GHCxBTYt5rWNvlWx7
 47ky0ozUfqkCq8NHKMcSclCB1diDBg5HgKtTGi+opTf4H3dMBv2QN1/I+zNMECfpCgK9w2Vh+N+
 4hcgbOPe/9OnpUJ1HfuuG6FAS8s6QZj2W1qWWQo+7A5y2VLgLlRc/pO07djPXjU/SvOFER4M2Gm
 oEg+NPncu2H80HwBxz0bksJKQckuW7VPPiHrBceOwktKKVTrCYHI7GYAoofQVpnS/E5S11woeNM
 4kfvJFEtv1cGFjj8YfQ==
X-Authority-Analysis: v=2.4 cv=Kv7YSmWN c=1 sm=1 tr=0 ts=6b0d9cd9 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=xtH7KyWI9dI7BmFOsl-x:22
 a=VwQbUJbxAAAA:8 a=tslUfFTmkTDvcz0DdHcA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_075714_600781_DE475DC1 
X-CRM114-Status: UNSURE (   9.98  )
X-CRM114-Notice: Please train this message.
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

On Thu, 26 Nov 2026 17:56:53 +0900, Seiji Nishikawa wrote:
> A controller reset while polled I/O is running crashes the kernel:
> 
>   BUG: kernel NULL pointer dereference, address: 0000000000000018
>   #PF: supervisor read access in kernel mode
>   #PF: error_code(0x0000) - not-present page
>   Oops: Oops: 0000 [#1] SMP PTI
>   CPU: 2 UID: 0 PID: 2585 Comm: fio
>   RIP: 0010:nvme_tcp_poll+0x14/0xd0 [nvme_tcp]
>   Call Trace:
>    <TASK>
>    blk_mq_poll+0x6e/0xc0
>    bio_poll+0x8e/0x140
>    iocb_bio_iopoll+0x2e/0x50
>    io_do_iopoll+0xda/0x470
>    __se_sys_io_uring_enter+0x43f/0x7a0
>    do_syscall_64+0xe9/0x340
>    entry_SYSCALL_64_after_hwframe+0x76/0x7e
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvme-tcp: fix use of a released socket in nvme_tcp_poll()
      commit: dec3191a73935e2ed7eadffaa0bd3b723a7122a8
--
Keith Busch <kbusch@kernel.org>


