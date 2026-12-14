Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB202606A32E
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 16:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1Sl6iJG+;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=MUORseVI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SXYnDomoMZh5REn8wN/zqIxXXjtMaUguwq1ZiAMuYkk=; b=1Sl6iJG+SzVC4y
	1aw71xacCcnwAmac6FgI/owMed5eQz5za73pqsQguyzZx8P5V4FP6xA/DQpw3acgJgcxq3Y67Skqz
	jH5dpFmOA4TtPM4hukzSVSHJpwvQL+51ShBJsy7dHhnruhBpzjbENBsi3YxOM+PIei1aIMSsIZVd4
	hi47+ctyNxFJ5Y3nh5U9BQV/ZSj2BdztCOo2Xi/FZOEO6Ik9fLRk/ytQ62jl97uVbwjDZRtZ4IGH/
	51p9/tfRUowNlQCZZ+/8dU0oEa7Y9BXXfOr5tp9KcQMb0I+UjodHJUrXWWi6Xyxo7h2caeSl9vUtm
	EapSuLwXKMLPmBg//WWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd906-00000008CbT-1YSc;
	Mon, 14 Dec 2026 16:34:10 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30] helo=mx0a-00082601.pphosted.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd903-00000008CYC-31Sr
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 16:34:08 +0000
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAPHH2027372
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 08:34:06 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=SXYnDomoMZh5REn8wN/zqIxXXjtMaUguwq1Zi
	AMuYkk=; b=MUORseVI8XlvJEZFkRuoMezAOApC1RPPFfzMMyat0OaeifmippzHe
	btupDsH9iXM6L+ZnAadUqWTnceMBgKAiXkWrL2FG1U3p/IaXUrHSJLnhEqnFfrhz
	kvPgqQeFJFd5wPcrrNWiWK48Hi2mLHwdgIWWhwAs57+FFHiB61dkCoN68JNrAw6b
	KH6Fv2jspJKW9sKUp/DgFBeU0ZVRYJUEOdsvYhdNRyBUuVwSp/yl5wDjs28idUTZ
	/m/w+Vk468NZyrSSFfM9nFQYqEo50uMB4Ny+z5BmXgj7l0gaXQrbQjuUsU4ILX4W
	9kHIERQ/sXM4lbRfPE/xLPEq0E15DUWmg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jh2msa8g0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 08:34:06 -0800 (PST)
Received: from twshared39890.34.frc3.facebook.com (2620:10d:c085:208::f) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 16:34:05 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 227FF30AA4A9F;
	Mon, 14 Dec 2026 08:33:46 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Weidong Wang <weidongw@illinois.edu>
CC: Jens Axboe <axboe@kernel.dk>, <linux-nvme@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261210-kbug-l2563-v1-1-74034b0a3e56@illinois.edu>
References: <20261210-kbug-l2563-v1-1-74034b0a3e56@illinois.edu>
Subject: Re: [PATCH] nvmet: read the subsystem pointer before dropping
 nvmet_config_sem
Message-ID: <179726602613.2108814.12975741725909121615.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:33:46 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Authority-Analysis: v=2.4 cv=GuPXaU1C c=1 sm=1 tr=0 ts=6b201a7e cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22
 a=VwQbUJbxAAAA:8 a=FZkZM2evt9gJDU4wo3UA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: tvrOTPCuCHkNWO-MWeWMW3yiLL4p7Oss
X-Proofpoint-ORIG-GUID: tvrOTPCuCHkNWO-MWeWMW3yiLL4p7Oss
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfXyWX0SMLXfCw2
 Ns8XU2elkf2s/dp8C1XEkiu89J4Xz40ZUL/FZSqb6shONuvYYcb65Vh0OGjU22/sqe62P2+jIFb
 6BYaOh+vVtn5S8u6OcmwdIbfAb5kDIU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX1ZSo2y3JzeRR
 XzWVXpl34REgU5UuSLBoijf0cu9P2QN+mpwdsBsjk7g6CRH3qahZ4L/0ZeOPIAS1Jq936NrKpt+
 gaRvXEFQMTMP4YdkDrdQwn3F+Ki33AvoV70x/6YdmaSTQxF+9ooumHJzXYdBvp/OHwAB8mM0Vwu
 lHxU4l49KAy9a5In6mIzLq8fswzWIUrzKmTc9jFxXQQ0HtY6mL3XTRoCRABsZERNa/Jo4kWGQqA
 7rtBjYvnlNdcyUB3/x9x6SeO1j3b+5P+6q0uDbAFPd7PTAzMj7D1kOFShsTM6JWpbztNePPcqfa
 s5paIO+mpl27S5kuDmOhJfHjXZE8iPob+4Cg9CL5GduPFuVO2u0uqUzGDaH0Ht3jZGlb8awCb5/
 deGmHqd/pEFDWLMBtu4oBWoAsjypeUCtt0HC8LhU0FPTBLmTBDYH2k4onW3Q3vsaUpX5fnBE29P
 PTFxKeJxJtgbL3eg5qg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_083407_893393_EDEF342B 
X-CRM114-Status: GOOD (  10.17  )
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

On Thu, 10 Dec 2026 19:17:53 -0600, Weidong Wang wrote:
> nvmet_find_get_subsys() takes a reference on the subsystem, drops
> nvmet_config_sem and then returns p->subsys, which reads the
> nvmet_subsys_link again. nvmet_port_subsys_drop_link() can free that
> link as soon as the semaphore is released, so a host connect racing
> with removal of the port's subsystem link reads freed memory. Save the
> pointer while the semaphore is held.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet: read the subsystem pointer before dropping nvmet_config_sem
      commit: 7adefb8156e8e3879e868c6c320070fd01c1fe50
--
Keith Busch <kbusch@kernel.org>



