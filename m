Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AECD606A697
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 15:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=49PquSm0;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=fWEkvNYk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uoagnuoIXVnNPK5nN6hP6idsvzPzmyukrcIZECbexTE=; b=49PquSm0wEEXiI
	W4AaBNvwHwjLRK8my71h/PBbW+Po9uXUsU0tOqDM9JO319T7sNxLembYGJCqd/MItC9OGm1LX+Mig
	C0o8degB6oiqTw5RCLFW0Fz/Qy2aD6ulNgn7YH1An//ZNDLlmRdcWz0AAjZ0ShOuUxdFb610S+vqA
	J5GPXck3Hw7kUf+Tw2DjLuJ1tPVHBtTJuZO83QswPA4sJLiHKZpCz1wxl+spl/mmQZMz8duaSxxpv
	r1BPAS9nIYaTSfn1BXRgMjTwaMy9YDVgS6uuj52vEl0JShmNYlJ4Uq5aHLE4QFv9jNOkJE3E4QAYW
	oY5TzaczYQ4/V5R3P36g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgFe-0000000FnJ9-0Rlr;
	Thu, 10 Dec 2026 15:40:10 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30] helo=mx0a-00082601.pphosted.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgFb-0000000FnH1-2D6c
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 15:40:08 +0000
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BA47RGS1029936
	for <linux-nvme@lists.infradead.org>; Thu, 10 Dec 2026 07:40:06 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=uoagnuoIXVnNPK5nN6hP6idsvzPzmyukrcIZE
	CbexTE=; b=fWEkvNYkdvl1ZZ4n3ZhXsL+cZySYbRZ0iymYPhvQm7/rVV11NqIvg
	Gn02IG6QDGF2O40Nx+yTESQp7DKLJsfDWWgkE3C3aTpkKgjgqQjEUT2S65SuBG23
	AGYkE4j5dK4eRAxMfDbRUyJegL4WHzqu63Amt5y61qX4X5iv92RuH/RzSC1DLO28
	sQ80fmOczCWmuDLR40X7sArLpjckoVaKuFYBSsic9bF4v4r0BCeceMQ8nWSxh8tO
	Me+mCoUAxLv+DifxiX7as2EvirACNRgQ9gS0N9ApmJRmCUCFKKadkRrGlT+z86Ds
	x1NQXbouGl1WjWFk2aW59AOv0K7VkVwzg==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jfm25kbah-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Thu, 10 Dec 2026 07:40:06 -0800 (PST)
Received: from twshared116698.16.frc2.facebook.com (2620:10d:c0a8:1c::1b) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 15:40:05 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 77B373078B5D5;
	Thu, 10 Dec 2026 07:40:05 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Christoph
 Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Nilay Shroff
	<nilay@linux.ibm.com>, Daniel Wagner <dwagner@suse.de>,
        Hannes Reinecke
	<hare@suse.de>, Guixin Liu <kanie@linux.alibaba.com>
CC: <linux-nvme@lists.infradead.org>
In-Reply-To: <20261204070041.3602839-1-kanie@linux.alibaba.com>
References: <20261204070041.3602839-1-kanie@linux.alibaba.com>
Subject: Re: [PATCH v5] nvme-multipath: serialize ana_log_buf lifecycle
 with ana_lock
Message-ID: <179691720548.2442132.4828675401240522399.b4-ty@meta.com>
Date: Thu, 10 Dec 2026 07:40:05 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX5ntfev9pB6Sm
 l3kS350Ho8RyvANMsZYwO1ZCmnAb+rU6sLLZfY/yS5Kl9z6m6ERSYCx9Fcj2nsC3+hcXIzzPGTO
 s7MbYT95SMyBqkVoi09drEoj9YbXXogI13Z0WUPp+aKDnsKmjYbkvhIVIJJy/R80bQb3x7zv9lx
 k0AQF8r9WhNoxZwCayFnYT9MnvaSkP6hlip9aYfu6fTkGfhdxS2vxEgrNoNSLGFgbeAkM70RIP1
 O0KXFuZSVZmtfb5ikWbC7BX0mmepXuSyApq3ZVhFmQ5y86XCOo5u4Q3u29HXP61qSCnVAYU1rCq
 6bATWRP/7qMAxrzIxbDQxzBwr+TxooAVqKIcuYyV+v3SpYRIRuxCFkMZXV9zXzJTcxvsLC4CYrx
 UfXYNXFcZ46Uc+WAIU59+z6FTmNe3E+RoPAeEt6wb0ow19sq7TtwOzOe6q924fv0RZWh1fW9wLA
 6yEnmd8qhTR1pQvbMIA==
X-Proofpoint-ORIG-GUID: H0nnQ8l1WRMv1agaUd5PNAh9dAE0sdbZ
X-Authority-Analysis: v=2.4 cv=WN3qzXsR c=1 sm=1 tr=0 ts=6b1ac7d6 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22
 a=VwQbUJbxAAAA:8 a=WSn7eAsHZMAZOkEpMmYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: H0nnQ8l1WRMv1agaUd5PNAh9dAE0sdbZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX1moJbPLL5rf7
 n/gR91qtD4NqpkDZcBzJ4Ay1MLklJAw7Vum3QXFMH8F5G9V7aw3VbwVKuPUMCNXHq40ADh4M+6C
 ZPqYGVQ3QATFZEtjm+LoEiemS9tR9DY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_074007_889560_1CCF5212 
X-CRM114-Status: GOOD (  10.61  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 15:00:41 +0800, Guixin Liu wrote:
> nvme_parse_ana_log() reads ana_log_buf and ana_log_size under ana_lock,
> but the buffer is freed in nvme_mpath_uninit() and reallocated in
> nvme_mpath_init_identify() outside the lock. A concurrent parser in
> nvme_mpath_add_disk() can then use freed memory, dereference a NULL
> buffer, read a freshly allocated buffer before nvme_read_ana_log()
> populates it, or validate stale descriptors against shrunk limits
> (WARN_ON_ONCE). Once the buffer is NULL, nvme_read_ana_log() calls
> nvme_get_log() with size 0, where nvme_bytes_to_numd(0) underflows to
> 0xffffffff, and the NULL-buffer bail in nvme_parse_ana_log() leaves
> desc.state == 0 so the namespace is stuck NVME_NS_ANA_PENDING and never
> goes live.
> 
> [...]

Thanks, applied to nvme-7.5-staging.

[1/1] nvme-multipath: serialize ana_log_buf lifecycle with ana_lock
      commit: bee041922cf88c9ad0bfa893464c8810fa7c8668
--
Keith Busch <kbusch@kernel.org>



