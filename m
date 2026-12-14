Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE84B606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 16:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m23GABbT;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FjWlIQ2H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KtEexPAgY6ovF1tV2CjEHIdwznCh9RlmH52WQ5c6GIw=; b=m23GABbTcHeUHt
	jons4ZAyXIY9+ERsxo1Xrp17WmcNoUT8cXXm258DLhc9JtEYiaAQKyFsQ1myMx07vt2B9bn4to4D7
	6TXGagTqUKuv7ES5p8Ye23UFmRGOZdJz9gWVRHHPpglnOsNmK3FE+67VoW/DxhEqZ7YO4EcR1zjTP
	4i8BTeLn+eurGF1vxNHL1YpiR2WGRL1CS21x2YQc4M0EcKS4wO/svqf2mMbN+wFGiI1d1TR/rXaep
	haYYTu1MnQPhTiHfdZ2WpNMFOi76CtT+wFNPRs74jaKHkFeyCDagJ5qBMZ14hc6tkussL7dNPGuER
	+UGy0e+ilGO6z+swV6wQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd90E-00000008ClY-2OrF;
	Mon, 14 Dec 2026 16:34:18 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd909-00000008CfO-4BZZ
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 16:34:16 +0000
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGACpI3981944
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 08:34:13 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=KtEexPAgY6ovF1tV2CjEHIdwznCh9RlmH52WQ
	5c6GIw=; b=FjWlIQ2HaiHhMGPV0FXWw34UIULwvWPCKGzdqCMmnZEOss/uhRDuX
	uB8Buq0NQvajTzVt1lQXd2xlq2eZ4IdulP4lWnxdTLay9/zoWggqoilpi8HS1LNT
	xzndCPT97bHw8cPKZDId3Z+pURR6187csLmvcvcV3QzLj7pB7ZLnz1ClytinD1Qf
	WvYmZCYoFx8Ki0ootWfr4Jqt86yy9NySvKOK9kJSKBP3dK7qOYsj5GNUxOWaz3oT
	xJmxofAM1fDYWQylgRu/KlS9askCXe0jgzUZiyODF5SHndLMm6WQG704bhna3I2T
	shHDpUoGm4N+JJSWDVhVVbn2lsaS/Vu0g==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh4nfhx1e-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 08:34:12 -0800 (PST)
Received: from twshared39890.34.frc3.facebook.com (2620:10d:c085:208::7cb7) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 16:34:11 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 9AF7130AA4AA2;
	Mon, 14 Dec 2026 08:33:46 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-nvme@lists.infradead.org>,
        jingtao.liang
	<jingtao.liang@easystack.cn>
CC: <hch@lst.de>, <sagi@grimberg.me>, <kch@nvidia.com>,
        <stable@vger.kernel.org>
In-Reply-To: <20261211081148.1726460-1-jingtao.liang@easystack.cn>
References: <20261211081148.1726460-1-jingtao.liang@easystack.cn>
Subject: Re: [PATCH] nvmet-rdma: avoid use-after-free in discovery address
 lookup
Message-ID: <179726602663.2108814.875231213658152918.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:33:46 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX++DaHSka/q80
 cW+Mfx5/Neym3l+lWzjd2v+BeC4xOjY+mqCEI8Wm2qRq+2W7kSlSxydWn8eRITcTF8maneL3ia6
 kPwcWE9D7FV9qYDod4wVdS6b/lLqyCs=
X-Authority-Analysis: v=2.4 cv=d+xgWhjE c=1 sm=1 tr=0 ts=6b201a84 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=JnKecZnUtZousrUlYMGU:22
 a=VwQbUJbxAAAA:8 a=PH407EuKhPcQsCQTZAcA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: Z6Z91pyJMWhNA1FmTHoYq7JEgZA6qlI6
X-Proofpoint-GUID: Z6Z91pyJMWhNA1FmTHoYq7JEgZA6qlI6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX4dM7encqxfgo
 5PvdnTFWeFSIGA8tQcus6rL0CF8waFO1s/6i8n2AqVGe7idQICsNBJuA3XR8k5p1/hCS3uVVfVi
 f6D/+Y0GEGYCxKKvWolJqOCIZ0UjvfTHuf8KZQoWgLYw7Yg8gOXbTGhgY7+NHvMg0aZyVTaG3ic
 PB/Qh5Ui+KiXfOCYsOGnrekT8Hj8QgkftmAnD2RVyYFCgD/p6B4naAwpJ5TEXT65AAr4zxxCqWl
 LQaHHDtoT0FAWKdfLSqvc+hI9tJWmK4J2vbD2elr3ZVxMnlyvrgtNLk2LxV/VHLoDA63P7kFcy/
 D1Vp9ZXCdtXzkNUBpn5/3wfS7aBihzWeKakpIVWWRWsmepPZiHlRLYVqxwJBNl1xYBE3WBSZMaz
 WO/Bh62Ed1nwiPVK+nQ18KIS83fTEJw30kfp2eJMKl1/IEqDoY4/09Sw7QEhSYjHEVm3k1ZaBsI
 P6irTGTGtlHAYavYswg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_083414_163759_3EA2C35C 
X-CRM114-Status: UNSURE (   9.08  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 16:11:48 +0800, jingtao.liang wrote:
> Removing a listening RDMA port disconnects its queues asynchronously and
> frees the transport-private port without waiting for outstanding
> requests. A Discovery Get Log Page request can still be executing on one
> of those queues after nport->priv has been freed.
> 
> nvmet_rdma_disc_port_addr() dereferences that private port and its
> listening CM ID to check whether the listener uses a wildcard address.
> This can access freed memory or a cleared CM ID while building the
> discovery log.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet-rdma: avoid use-after-free in discovery address lookup
      commit: 378c9b623aa08cfdb22f80261ea8440471c3261e
--
Keith Busch <kbusch@kernel.org>



