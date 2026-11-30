Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14E0606A31C
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 15:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rDoa1rel;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=DAFA0C0t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lun+dOU401l6PEH6Ada2/63dacdWV2wI0RLflBWrTiM=; b=rDoa1relzctnEZ
	GNb+KytM5cxmYB3ZO4jP7p6s3SBJTTU40ZWWNvLLi78pOSitqFPWYkaq3mCwFLH0oG41I10Wp6vgl
	PifXlzbtMFUXFYCLQtuRIyPncz66SvJERuY9vPa9acjbO70xFZptcb/y7g/tTYxivB4kMnh6/ZAWb
	3mvSt+s2+291T6/uio1eKLxmkKSaCQGfw/okdIKsZ5IGni2HyrsMpgnMQT6Kb64HB0meYl8NEVK4F
	njmxggBVbXwYq9MpfvxGSpiiwyIfFL6FP0dFQ77lYSIfKzDlNPkBr5PaXFCsVBEIiu/mudCRnPpyI
	1p09BKq5VYaKsFV6M/NA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3lX-000000058eU-38zc;
	Mon, 30 Nov 2026 15:58:07 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3kl-0000000570S-268B
	for linux-nvme@bombadil.infradead.org;
	Mon, 30 Nov 2026 15:57:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=lun+dOU401l6PEH6Ada2/63dacdWV2wI0RLflBWrTiM=; b=DAFA0C0t1btDkeeeuudXjO05LJ
	CVAuTAZA8jGdyzG5c609CJWsk/LNZsk8KmBukAhVhNOd7EBEAwFEm4a683GTGNzaGGOZmyId/hGmV
	COqQHOyztv2FPiqCXjdR1LtAxZifDeUZcX6c+EU04rr9vUl+zv9C2qeK1S8k4xmHH08iR1jSubE2s
	3AR3H4sS1rv9p8osjV0pgFz4Ae011LIZm4szgwtQJ6rdOjNmrhYCv3eUNuvZTsK1E0nQbiSHEHPw2
	LT63pXwKV25Sht1RM87I3eE5XTlY4r1Ki5urs4AO4R9PXGR4VFUwBcgKsNFgZAy9oCenRZNpWiqk1
	88kebBOQ==;
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3ki-0000000A69t-0rAI
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 15:57:18 +0000
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjUco2528988
	for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 07:57:11 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j7wh498ey-8
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 07:57:11 -0800 (PST)
Received: from twshared83988.15.frc2.facebook.com (2620:10d:c0a8:fe::f072) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Mon, 30 Nov 2026 15:57:05 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id B5B8E2FCE29D0;
	Mon, 30 Nov 2026 07:56:52 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>, Weiming Shi <bestswngs@gmail.com>
CC: <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
        Xiang
 Mei <xmei5@asu.edu>, <co+018500376d4b835e@bugs.sh>,
        <stable@vger.kernel.org>
In-Reply-To: <20261125160418.1518007-3-bestswngs@gmail.com>
References: <20261125160418.1518007-3-bestswngs@gmail.com>
Subject: Re: [PATCH] nvmet-tcp: reserve connect header digest and align
 PDUs
Message-ID: <179605421274.2842583.3103974109744726177.b4-ty@kernel.org>
Date: Mon, 30 Nov 2026 07:56:52 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Authority-Analysis: v=2.4 cv=L9iI0OT8 c=1 sm=1 tr=0 ts=6b0d9cd7 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22
 a=VwQbUJbxAAAA:8 a=tMflFmxbIHpO58c918IA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 7q7ZlqaIZoTcfXz2pvwz3Qqt3ACA95xb
X-Proofpoint-ORIG-GUID: 7q7ZlqaIZoTcfXz2pvwz3Qqt3ACA95xb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX0GaFZ4BLUg6T
 oBkWi00PLc67KkKdg0sxkMwVWB6/mEcpa7t1jZsi4YuEXsTtEoSvtOLbcYRHWkHAw8JvBIEBeuV
 yKfR+Rj/hhrNYhgN6LAo+RgLggOuaHW8ZxJpMGZR4QoyJ0poKWFwQLr+aqgWEKLskPJcuDCFIlx
 NUhBOjngN9C2oUu97rCo5N5/1aEO6/YcPw4ktx34sR3mTYeLBR2ruKLRKHOAtmMtLgwU8W2OZ+6
 7rab5GUw7eEGK/mBYT/5CisBswq7nBx2bgr3T2QILcs3fy5szJL7cQWrhgeOSTKnr4VDAaNGGYw
 4MK+Lu35fFWilX8tk6c57qnuStwvBjNNLCHA4a5B1wJkKl8rqbRcoJPj7qU+tPM0e5/94UBY2x1
 A9uMwdwtp4TPRhI9afUHphtI22MvogDvBoUTZBr7phcOvPwY86BGGXU0RYPfrLhd+1RtULrHf44
 HYpa/BR4Ukg7JwJRTMg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX+B9xKvM+Z+5Y
 /3FCRdh5asrPcTqNJaWVaSyAqO3+fJByv5sLZbFFzzG2uhtqm+uBABZWWfgWVDczY0C4qk+NuJq
 WaZLvpwP6FT7rKI5yDQDYSPebyr2bkM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_155716_642519_07CCA0F4 
X-CRM114-Status: UNSURE (   9.54  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 0.7 (/)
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

On Wed, 25 Nov 2026 08:04:20 -0800, Weiming Shi wrote:
> With CONFIG_NVME_TARGET and CONFIG_NVME_TARGET_TCP enabled and a listening
> TCP target port configured by an administrator via configfs,
> nvmet_tcp_alloc_queue() calls nvmet_tcp_alloc_cmd(queue, &queue->connect)
> on accept before any socket read. At that point queue->hdr_digest is
> false and nvmet_tcp_hdgst_len() returns 0, so the response, data, and
> R2T PDU buffers on queue->connect are allocated at 24 bytes each.
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvmet-tcp: reserve connect header digest and align PDUs
      commit: 04dcdfc5a636ae63f5674dc03703c2bf7b8b027d
--
Keith Busch <kbusch@kernel.org>


