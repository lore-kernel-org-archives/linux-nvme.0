Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFC0606A322
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 15:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zk3YvUng
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9zG+cjIgr5GDWQQo/H5a6du3PQEkyKbrHWqkGkxB4to=; b=Zk3YvUngnhrp2g
	Dvz/+Hf/8N+Ve7TZPs2zHqH6+/n1hFtxG32V3N1dmqXUxqV1d/mcZjgXIc0f9b2h0IUvhckPSWGD2
	p82W83+16l2aT3o45gzYo+E/+0+huNFNSxiRbKAxuQW6SlcJ1iqVGSfK+RKhXH4fUXRuzgdTbUmHB
	5BsYHqK8i1tjhAI+/ZwpMSKSNQpic1tBzLbVsrccTZWh9cWvE9K30XAcfAKn7+gXyr2Sz+zKbmFoT
	c4V1jY6OU8vV/is7gFPnkEJhHfp9vTEsbqwgo3Pgcts/tKTJ7A+855zuu0VK2QUO046lxbdXt/CLa
	dmMoFdJ0JThyWbgQNDOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVMW-00000000nDl-3Hfn;
	Fri, 04 Dec 2026 15:38:16 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVKq-00000000msN-38IN
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 15:36:47 +0000
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4FVZOJ1049202
	for <linux-nvme@lists.infradead.org>; Fri, 4 Dec 2026 07:36:32 -0800
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jbq7gu0bk-14
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Fri, 04 Dec 2026 07:36:32 -0800 (PST)
Received: from twshared121089.14.frc2.facebook.com (2620:10d:c085:208::f) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 4 Dec 2026 15:36:27 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 8A6F9300D1590;
	Fri,  4 Dec 2026 07:36:02 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>, Nilay Shroff <nilay@linux.ibm.com>,
        Daniel
 Wagner <dwagner@suse.de>, Hannes Reinecke <hare@suse.de>,
        Guixin Liu
	<kanie@linux.alibaba.com>
CC: <linux-nvme@lists.infradead.org>
In-Reply-To: <20261204062530.3499466-1-kanie@linux.alibaba.com>
References: <20261204062530.3499466-1-kanie@linux.alibaba.com>
Subject: Re: [PATCH] nvme: document the per-path multipath sysfs attributes
Message-ID: <179639856256.1243276.12070388204662183245.b4-ty@kernel.org>
Date: Fri, 4 Dec 2026 07:36:02 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MiBTYWx0ZWRfX8Q6minm5j0gi
 q+1083ixPOFCg0/uVtHy1xMoS0mX2znYsGh9q8xKO6xpsde8DS4kpnOAOiL22xL+/ZuXt+EvjsJ
 5M80bHzRnMbRUkxl0fmDySX2vE5xuMKz+xEQS1cJQKBDzaqigL5E0hRzdNKpB+PToYaiTLDBmJn
 tQ4oUpWOTkStNUsaCrl8g++txdif9CRD9D/jJYkJKX6VPBPU8c84IlVr+Bl6PfVp7DmnDDBx+OS
 xDnl/HWA3UfWQPMOmgNz3vESmKwILonx6unFZfudazxypp/+822rfhoXBExnKEGTh+yYd6YQ4zZ
 +N6Nk7Mejg1E7uecscSERvci7TGM9s8V9Olmj+UOpHNJq0Ihe6UKrlmUMykhD+LO5VcsItH5iBL
 1QUv4i24QFoNnO6x1K5bu1LCH4IUP+VIEoohiyNDXZuzpF+z2iBYrTskCcgUst7YZCXG0lHJT1L
 xksdS4a3Kz84e9/Lreg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MiBTYWx0ZWRfX6G/5yjq4f/Rv
 /+zq0Hcum7U79hULjMtUkZT7Xdf4mlqNVaEoPlUeC2VIo4PVl0VqqlYO9O5waz55QfC0eKsqawV
 iW/pVGRMHLYCZJFTsj9V2LGsq5TO5o0=
X-Proofpoint-ORIG-GUID: dXGjPyQQAaJMWCE_zSc9JBiPwxa8psoC
X-Proofpoint-GUID: dXGjPyQQAaJMWCE_zSc9JBiPwxa8psoC
X-Authority-Analysis: v=2.4 cv=AYUkjHXG c=1 sm=1 tr=0 ts=6b12de00 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=03ozwUkBphtHgyqjj1sw:22
 a=VwQbUJbxAAAA:8 a=jVPWyKEvDs-zv_3neGAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_073646_744237_25B155ED 
X-CRM114-Status: GOOD (  11.05  )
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 14:25:30 +0800, Guixin Liu wrote:
> nvme-multipath.rst documents how to set the iopolicy but does not
> mention the per-path sysfs attributes that observe the result of the
> path selection: numa_nodes for the numa policy, queue_depth for the
> queue-depth policy, and path_state, which is available regardless of
> the configured policy. Document all three, following the same style
> used for the per-path attributes of the queue-depth policy in
> Documentation/ABI/stable/sysfs-nvme.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme: document the per-path multipath sysfs attributes
      commit: fb2e7547f00c428b45d6c9006f023be0bb7073e6
--
Keith Busch <kbusch@kernel.org>


