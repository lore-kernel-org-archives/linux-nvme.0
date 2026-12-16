Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D782606A324
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 15:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dbj7Hi5T;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=AR7LJoIW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A1D3GiFSsrZX6AqMmPH1WUCwVgtFhVl8kv7Eo3HT2qQ=; b=Dbj7Hi5T1zPJvF
	2U+7aUgdnO13Kdd+r/QzPGA9Bi4cPGrUgJIGWSDZu9/YBthJ121kkhyO3Sft3wiwkfbXryQ4Gyzew
	vKJrieWZoGxJB7a1n6D3wAyZPqygEyz7Izyjcy3xWUcf9qoHRjMc40nLM1Jzy4LKsy8/IhVur4qr8
	5fB5E2djW2FAHUTykA2IPoSXX3X4jooQBvwSlOV+ZlUa4NzfbpBX5NmYKo7MWwPEY+1hgi03li2Tt
	MLJ2Umw55hh5JshsfJJfOIJMNf546YnGIUDlzVlFdunVC3YpYz+6cd/5u6Z6NeMPvbWx6Hqv8WyqI
	DvanXUO204kVdQvCf9Ww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdr3h-0000000ECPS-3ZOf;
	Wed, 16 Dec 2026 15:36:49 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdr3e-0000000ECOn-4Ae5
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 15:36:48 +0000
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBclgm2535082
	for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 07:36:46 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=A1D3GiFSsrZX6AqMmPH1WUCwVgtFhVl8kv7Eo
	3HT2qQ=; b=AR7LJoIW6irVy5fyMkNrawaNQrTS2cs6lMAVnU5xuDPHKPG3f3gFW
	dbxI3As/TS7AgKlN/vW6suLBNLs/TJXbMCtmwHitUc3/DRzMB8+rjDPRlUg4McGF
	+XoXU6Rtq4SpL/ew9LI5JkJ2fNKOHGkJfp75UEvIaZqzD8UuC9gcRbCwaLc7fhHR
	oOc1yXokjjCOQITLrxTJi3BxC0VnXhGPLP2E8PMAMYAXim2syjKvOMp3a+qazPQ8
	pqZCdrZ8rVwlj6i9Q+5PH7Mzjad1JWFIGK4+S2RaDQokBDCQCjXq8dtxXDgwgZcR
	rjUqkn3SmTtuaUCKiww8vN49r951SnFHA==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jk5kxhexk-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 07:36:45 -0800 (PST)
Received: from twshared16294.02.snb1.facebook.com (2620:10d:c085:208::7cb7) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Wed, 16 Dec 2026 15:36:45 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 0180A30C8A45C;
	Wed, 16 Dec 2026 07:36:40 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Qiliang Yuan <qiliang.yuan@linux.dev>
CC: <linux-nvme@lists.infradead.org>
In-Reply-To: <20261215-feat-nvme-loop-sq-kill-v2-1-23e6a209b99a@linux.dev>
References: <20261215-feat-nvme-loop-sq-kill-v2-1-23e6a209b99a@linux.dev>
Subject: Re: [PATCH v2] nvme-loop: overlap the grace periods of the I/O
 queue teardown
Message-ID: <179743539999.1990787.11129046403101471760.b4-ty@meta.com>
Date: Wed, 16 Dec 2026 07:36:39 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX+aFKOyk9h/pM
 +xCnBotJPOc7FnNpXFo9OD/qAYc3RPmTItRR7B4LlZGnxFoMgWrNHJP9OpxawGyxdFkngQQWYkS
 uLeM2V37QvwuCBZsah27wSEbOqZmbURYNmXpGTJE/PNus7tlN1QAPV8U3q6cQOGxZATRJTDdDQX
 ZfJ2OrpwMFrzovCNOD8izPo55MbIRllACLC5pxhYw6+F+Pew/gH7yE9H+wvpbxTAc1C6IdUad/i
 1jVQkR+dLNzvpjeSKLh4R2HPU1GIN1WFVC1Y++WuCO+3Ltn8NxQfoGCB56v8vBQzCm0D3o3zdTn
 C7GMfoyw5kNOL446JfA8lhkdS1RBGDkjHecTQozEIPJQ7rnYMqQwNL8Wih1bB5y8uO9pC9wNouA
 Tu1PJWQOu/rZnopUzs9nbG3tuMXF/GOP72RhTyXix8YcTGy6UCZYAxp832ANNMkI4qtiNi93W77
 ORjRKFc/EsjvChI59mw==
X-Authority-Analysis: v=2.4 cv=Pd5qFShd c=1 sm=1 tr=0 ts=6b22b00d cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=crHB47gyY4rKiduisYu9:22
 a=VwQbUJbxAAAA:8 a=A4ZkFdun8j8Vph5MEaQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: oUM5TP4q0LrXVlDBPlsnFvsJOoSK3ZcZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX5fA7OsWLJKNR
 pif5fF/RNSQ0J1yh/uua5vDUy9kaNd/cpgebHUY1uEcrXzAHzRgn4WURetNqAQBEtSX/RtTcJuS
 agZWs18hSzq78QMur/rNWfoxZPjOpCI=
X-Proofpoint-GUID: oUM5TP4q0LrXVlDBPlsnFvsJOoSK3ZcZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_073647_045691_7E51B1E4 
X-CRM114-Status: UNSURE (   9.55  )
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

On Tue, 15 Dec 2026 09:57:03 -0500, Qiliang Yuan wrote:
> Deleting an nvme-loop controller tears down its I/O queues one at a
> time in nvme_loop_destroy_io_queues().  For each queue,
> nvmet_sq_destroy() kills the queue's percpu_ref and waits for the
> switch to atomic mode to be confirmed, which takes an RCU grace period.
> 
> With one I/O queue per CPU, a disconnect therefore waits for as many
> grace periods in a row as there are CPUs.  On a 32-CPU guest this is
> most of the time "nvme disconnect" takes.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme-loop: overlap the grace periods of the I/O queue teardown
      commit: 7fbfa0feb7bfc33f0b2f124aad5c9f4da63e6eb4
--
Keith Busch <kbusch@kernel.org>



