Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A553606A329
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 16:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nxH1XGTP;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=RbuvO75d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jkDMIu/TpYIxSIw0IAMsgS1rAzGJRUvNVosVHJa5CPU=; b=nxH1XGTPf02976
	JkLdyLdwbsx8kzyeJExrFHbo/1QipyDrkbtLH6cDSVteEZvpyNN8xVYXeSJ1VjU0Xb7aAsFc6JRBC
	HfjvIP92IVNuzbHQveiuR8NHXRRozwLY+JLG2dIdCW50WlP+dcpsn3bpB6xItjW1kXSlQWtMYVP4M
	4ki44NXgIvXvCXCu+e1SeY2/ZA4EBzPSKjBq8ndPuc3Evp3s3j+O5RVbr9d8n5KKS6ihadjwryxcg
	m5bIhhHshdAc7wudPV2vWpbwxi0spRm2wYHDaB0JqBSK7VVeu6lkoPK2uol+gf+USIUoQXp9JLt6v
	kMdooZzEdYu3Kq6xinjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd90E-00000008CmG-3Yi6;
	Mon, 14 Dec 2026 16:34:18 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd90A-00000008Cfy-1qAC
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 16:34:17 +0000
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGACpJ3981944
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 08:34:13 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=jkDMIu/TpYIxSIw0IAMsgS1rAzGJRUvNVosVH
	Ja5CPU=; b=RbuvO75dWDf/mdqF9H2bU2EbMJdQ7/gwhjCjF4nC3z8YBcoCAfqe8
	HWNn6v3XydSiV9X8ktCOCWqy3b7hPpQMJOd1TJvRa+oylGvQ1zWlyEzBONA2ogz2
	Rvol/Jc8jc/jkvEwhV2TIMjt9E6K07ZN6kR+P934uWuTG8iKKzBtn7qJz9hpp3q7
	I0+gF9FnA9pmfK6Oubw8yS1Mq1AuwhToPBEg3Kma2/GVkPDj3VNs/K6+1gf/wnB3
	b16r/1csehixnwghrXFf6MYvGu71v6YeUHgHJwxpSuCKobN0szI6O1fo5pWTbnLP
	UD/ypln4OsoJ1NuerLL0UZiNbtrfS1lnA==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh4nfhx1e-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 08:34:13 -0800 (PST)
Received: from twshared39890.34.frc3.facebook.com (2620:10d:c085:208::7cb7) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 16:34:11 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id BDE6C30AA4AAA;
	Mon, 14 Dec 2026 08:33:47 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Andrew Stellman
	<bugs@stellman-greene.com>
CC: Keith Busch <kbusch@kernel.org>, Guixin Liu <kanie@linux.alibaba.com>,
        <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261212032427.8896-1-bugs@stellman-greene.com>
References: <20261212032427.8896-1-bugs@stellman-greene.com>
Subject: Re: [PATCH] nvmet: check Flush data length before skipping
 write-through flush
Message-ID: <179726602777.2108814.8883665517583194372.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:33:47 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX4pqnDnWa0/ql
 xVfM6XiplPpD0fooQfTTuEmukn0FpcpotDuRN1fdiyapUHTFJHEL9wYTIA2KM0KzOp6kku80c9O
 iwG6tEupHy6IQbulhCpuKpT7bFhS45A=
X-Authority-Analysis: v=2.4 cv=d+xgWhjE c=1 sm=1 tr=0 ts=6b201a85 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=JnKecZnUtZousrUlYMGU:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=6j1U_tJzJ_zlZldcvqgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: zA4h4LPUGl6lZe8c1UVWGMdHDstCEKTh
X-Proofpoint-GUID: zA4h4LPUGl6lZe8c1UVWGMdHDstCEKTh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfXyzEIhw/UB2iI
 KfparKLhkLdzlrXFh3787NOGH3ZtVpTe9H0pWk26jWLLgDVVjYtBLExmstVjU0QLhz7r/F2NbEu
 3KJ0rsP45LikvdAFHkJiRlN3VNrXMp8vr9fjeiWzx7PM42R7f7aR8Bp5gCmnvizLs6TTY6fv0jE
 ybYEo4Rkx4WbPy+IjpsbDT1vDdqd0k4NH2QbfhonGV4CYSVxTxGk8ZKrUkratCvjzCsTq8alvSm
 B7fA2syD0t5/u/ey0QVPhIUjVQAmPFN/snxM5I7zXEsRp3GirQsxN8UIK+SFcsIgk94i7LItAhB
 tosWN5n4RCOuaojk7lBR5VSRUxlUb6juQKAYFUyxVbbL0it9viG+lxeeN3ptJ/NuGZifLmNhYHc
 4ar0e3a5aHgf//CcaDrwLKOM1t/PRj51n2QCiLBF7AdQ+w7uMuhPa7ZJvzu2HHLfdlMMrlrOi7B
 5Fr3imGA46wOer92fOg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_083414_619419_74D0C5A5 
X-CRM114-Status: GOOD (  11.68  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 22:24:27 -0500, Andrew Stellman wrote:
> nvmet_bdev_execute_flush() returns success if the bdev doesn't have a
> write cache, skipping the call to nvmet_check_transfer_len(). In
> testing, the target returned 4 KiB of unexpected data to the host. Move
> the length check before the write cache check so the target rejects an
> invalid Flush regardless of whether the bdev has a write cache.
> 
> The issue was found by Claude Opus 5.5 running Quality Playbook, an
> LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet: check Flush data length before skipping write-through flush
      commit: 1a8e04f78021234d75d85f6688f96a1f0e74cf6b
--
Keith Busch <kbusch@kernel.org>



