Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 198A6606A31C
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 16:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pb+Z1No4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ddwp/SN9By3TNJCRrH0kedlLA4EXBKKv6pn1tC4XSX0=; b=pb+Z1No4sXaqcS
	qzvoSEem0M5z9YsIrcMf8P5IyuuZ2vDZMUH4nZbOLh8fW/Yot2jwvMjZ/PylWTLv7Po8UGCXadegX
	7aFZmZBYGgTyJq/5CldG/t/+E+EdYcdqv6Xa0RBewjgtdEOP04hcNna4i8CW42OtEBEEBsMFZnF9e
	OmWmjnMrRhdZtvs4GXKDVL6/2wvBh5qU0iBGXm4TpOzjTGFtSOY+ECPWbxEDpnZ8l4ecVeNTjdM8X
	ny/e5/0oNgSHymDoPsM3pQ0UxZYUYyXaotG0kKTSvG131KGyHh3bxzI56vbJM01qVM/aVluEFAOSb
	dHvKgDxoJrKrAwac9jLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4Eq-00000005GAI-1aMV;
	Mon, 30 Nov 2026 16:28:24 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4En-00000005G9G-1Q2L
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 16:28:22 +0000
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUG1uWl1035712
	for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 08:28:20 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j7y4nh8bw-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 08:28:20 -0800 (PST)
Received: from twshared91143.16.frc2.facebook.com (2620:10d:c0a8:1b::2d) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Mon, 30 Nov 2026 16:28:17 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 0D7162FCE6264;
	Mon, 30 Nov 2026 08:28:02 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>,
        Seiji Nishikawa <snishika@redhat.com>
CC: Hannes Reinecke <hare@suse.de>, Chris Leech <cleech@redhat.com>,
        <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261126063255.3240292-1-snishika@redhat.com>
References: <20261126063255.3240292-1-snishika@redhat.com>
Subject: Re: [PATCH v2] nvme-tcp: limit the direct send path to poll queues
Message-ID: <179605608205.3038005.14726515835644746236.b4-ty@kernel.org>
Date: Mon, 30 Nov 2026 08:28:02 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-GUID: k9RyaCUnMW5vTbLZU7aqtaBengZLZjxT
X-Authority-Analysis: v=2.4 cv=cfhHPXDM c=1 sm=1 tr=0 ts=6b0da424 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=crHB47gyY4rKiduisYu9:22
 a=VwQbUJbxAAAA:8 a=OEIItuvFIkyOF8HMR4UA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: k9RyaCUnMW5vTbLZU7aqtaBengZLZjxT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfX2n8WpusjD624
 Tseqn8VgFhmdMRQzQMtgdnD3iEyeQovyillhJCmOLRFVjMZJnsSAkGeXq+XGsrfc8trZP+8bTFa
 RWxSCeNrG9rdjTJO3b9ES4Waa5TP6Xm6Yo8SbPWi7V0oFZGqNqpC4aIqwcgmg6BdwxZefpTZcLt
 4PLrsJAlnAhi6B2zWgm/L73nPnoe9QDwsa2beP3zzzR6VTXbYjtQkGSN+X/Td9YtpNGXi6LK208
 Wulf5JY/lbgRpWS+U8aLlrFpaejQie+ABrllX85LF67iZ9Z9jZNyCwvY9aQeZArDGTK+uBSxngf
 HaBymIGEOPfazJ4pD51O8DjRk24lk62RmY2UvOvLHe3Tw9Dr0Rm/TyzmezJqNV6JnnSxV/QCFFR
 he2eWWDDMJKTGLSmX2EJOSrsYB/Ov0QZMfuyUnkpA+1XWWOrDk3+z/Nt6MLZGwrLeku6pBDokVz
 Y7vt2FyHcUsQjS2qHiQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfX9wLh58y2bD6L
 E80QAITJwRLD15oMEqD1Khso24xmMmIQgLzjVi/qJKv5b2Jxu5HxxCbNn0veWtc6UtekUMEopjA
 gjrOTwDQs9j3YOEoDlZjIqk3SCtczTA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_082821_434775_7FF6D290 
X-CRM114-Status: GOOD (  14.18  )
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

On Thu, 26 Nov 2026 15:32:55 +0900, Seiji Nishikawa wrote:
> nvme_tcp_queue_request() sends the request directly from the submitting
> context when it runs on the io_cpu of the queue, the queue is empty and
> it can take send_mutex. Commit db5ad6b7f8cd ("nvme-tcp: try to send
> request in queue_rq context") added this so that an idle queue can send
> the request without waiting for io_work to run.
> 
> Since then this path has needed a series of fixes for races and
> priority inversions between it and io_work. These are
> commit 5c11f7d9f843 ("nvme-tcp: Fix possible race of io_work and direct
> send"), commit a0fdd1418007 ("nvme-tcp: rerun io_work if req_list is
> not empty"), commit 70f437fb4395 ("nvme-tcp: fix io_work priority
> inversion"), commit 08acb54b063a ("nvme-tcp: defer TLS inline send to
> io_work") and commit 5db358f3a7f9 ("nvme-tcp: fix io_work priority
> inversion when send_mutex is held").
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme-tcp: limit the direct send path to poll queues
      commit: 4a3c17566089abfcaba5eddd24cfb1f6e51f6236
--
Keith Busch <kbusch@kernel.org>


