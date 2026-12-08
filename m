Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C85606A336
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 16:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O8FIm8Cv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kBw87EV5YShxO40dTP72Quw838XcSB/Leplak7NeOio=; b=O8FIm8Cvx+zTQB
	SK5UuqSLEV1nVhB/hq1z2e5+Q2wxOwFum/Fo30l/R5HbwHQaC/LFoNEpOw1jBb7JyC9qu9Fbtlqqp
	m944iGCH2UExhIgbpV3Ar/HtLYdSoX58Ml5IJKJq5N4SLdnfKYtdNPoXfMUe3uty5jraV02NgJSTO
	Ug7L7+9jpYPGyKN4q2tDLzcRQpuWUWl2+ZMaW1Nej646Cc9n93lRbm+n6c5HIusdk580dAYBgJ58k
	r00ZFLj3c/7FXy6NCU3e5Eefsqch7foRFbXodDYvbhF90Hf26f6Y0JMwtagjLP8JyicnSIH5uRvU9
	n30J6f0RbelTUcezrXKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxpn-00000009YDK-0h16;
	Tue, 08 Dec 2026 16:14:31 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxph-00000009Y9n-1oKf
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 16:14:27 +0000
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EjoG93039955
	for <linux-nvme@lists.infradead.org>; Tue, 8 Dec 2026 08:14:24 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jch0fjn3t-4
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Tue, 08 Dec 2026 08:14:23 -0800 (PST)
Received: from twshared20028.01.snb2.facebook.com (2620:10d:c0a8:fe::f072) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Tue, 8 Dec 2026 16:14:22 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 94702305D689F;
	Tue,  8 Dec 2026 08:14:17 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: <linux-nvme@lists.infradead.org>,
        Stephane Thiell
	<sthiell@hudson-trading.com>
CC: <hch@lst.de>, <sagi@grimberg.me>, <axboe@kernel.dk>,
        <sgogte@purestorage.com>, <stable@vger.kernel.org>
In-Reply-To: <20261120233508.379363-1-sthiell@hudson-trading.com>
References: <20261120233508.379363-1-sthiell@hudson-trading.com>
Subject: Re: [PATCH] nvme-rdma: don't free I/O queues before cancelling
 requests
Message-ID: <179674645760.1809732.15467160772713059708.b4-ty@kernel.org>
Date: Tue, 8 Dec 2026 08:14:17 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Authority-Analysis: v=2.4 cv=MtjHeGae c=1 sm=1 tr=0 ts=6b182cdf cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=JnKecZnUtZousrUlYMGU:22
 a=VwQbUJbxAAAA:8 a=JSr4ExRfInaOOWpeRz4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NyBTYWx0ZWRfX/1/dE5OXsUz+
 CpAw+JKhlqKdvVo1h5rWmpY6LO4e+U4aL7dzh1UoiVc5YU7aY45QRyG2euhdhGi0NYTQLAXObIs
 WY6PHpG3uCcRuL279RjWA1/HfU8+yL75N5q/3dMe+wql6U2hZv9MG63riHyNcghi+83kUTSemQS
 8U4c/c4sEXPFDqefaydmLy7siYOR2YKz8M8AhPqdnr4W37IRB2WAVw9JS9wBNIK1ElZaiTdD/4m
 0UbIBO/1y9NFpcsgku11l2yN4NQ2BDWBZShKjyfIo/pvzEvyMabPhJY/H99ZsYJNXB9p7cdCVnO
 Z7JR9PBAwg3pxa0svwPEoe/P+7mNctC9lunqpY9zzEualYz2qHg101LST/xBSnsCeDxGz1Jf816
 X5nH2aox2a5aWJBEDTmzD4XtqUvuuyqdRLS0TIBfMUQ6Rao3pPk7T73kG1VQXW1MlJQDN0zA/DG
 dDN5ybAiJgA0onmAo1Q==
X-Proofpoint-GUID: alVPMJrlgfh10MrU8NdEBwcgOkevZJcx
X-Proofpoint-ORIG-GUID: alVPMJrlgfh10MrU8NdEBwcgOkevZJcx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NyBTYWx0ZWRfXwywXTob3Eu3Y
 2jCJmjAjWimn5R/z2SXx410sZV2QAUPb03nJv7hU4GaP0N2IOXacvwfs+uTHdYQ0oW5PPsitAvh
 j5y3rVH8znvPlqjFnjM3kl3ejFj/OAc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_081425_593829_3F8CA3FC 
X-CRM114-Status: UNSURE (   9.25  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.4 (-)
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 20 Nov 2026 18:35:08 -0500, Stephane Thiell wrote:
> Since commit 2a8513091d2f ("nvme-rdma: parallelize I/O queue allocation
> and startup"), the error path of nvme_rdma_setup_io_queues() frees the
> queues of the batch. The caller cancels the outstanding requests only
> afterwards.
> 
> This matters on a reconnect. Error recovery leaves the I/O queues
> unquiesced, so a queue that went live can have requests in flight when
> another queue of the same batch fails. The QP and the MR pools of the
> live queue are then freed under those requests. When
> nvme_cancel_tagset() completes them, each request with a registered MR
> ends up in ib_mr_pool_put() on the freed QP.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme-rdma: don't free I/O queues before cancelling requests
      commit: 8ebaa6e846f2a27edc99450d16f62f485f7fe68a
--
Keith Busch <kbusch@kernel.org>



