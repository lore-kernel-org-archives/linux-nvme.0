Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56AA4606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 15:24:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jNPtHNGq;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=EiVIfB3V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=y87+psBHSJV9yBvkVyBKItDkNIdKuMY+rm//6dRKwTk=; b=jNPtHNGqXEAPJl
	tKNuQH9Mx+xg0A/Dn+fmJqHet0QdaAD4pVqMV/9YRf7a2GDGFD9QF5jqCAQ3DwiNMQIQU2PUJY8kr
	9VUgSYo+bNCim8ZWV8iFh0Xro+vpPUlFCdvFg9LHgLMPqcngvmjDrRRpm1qGQUbqwHpXEy2GJdTJE
	4HOFI+0LFI5hYU4m2HaUWQqSSZQM+KdxBJUjEEvasW5/iDmSKK0cWYF3tCrxUJU0wuxw9IwtG+QKw
	Zk8JkE56Y43k0ASszUD6/C+3IAB2MVuVS8dGEIbpYxQTBkuRLjhk6MWSqoBDC4Pr+H14M0sQsykQW
	399Zo4ky4XdZN167Sp5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDLF-0000000HCZ7-115y;
	Thu, 17 Dec 2026 15:24:25 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30] helo=mx0a-00082601.pphosted.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDL6-0000000HCXd-2mpE
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 15:24:20 +0000
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BHF9Jg11415612
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 07:24:14 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=y87+psBHSJV9yBvkVyBKItDkNIdKuMY+rm//6
	dRKwTk=; b=EiVIfB3Via8w9Vwmwb2OrQYAGshYOgdZkbXS9I2yoh6+iFimO3+KL
	0G5OH5z7Kqxo/DL63waDNp9mic+gaepYmS1SBvtHyR6FwY+Cat/f8ueXnO9uxUOu
	JYGYjiswiZhzJaxu9/pZVueBBskqMklMyxYadPH1T/T7sJjR0xX44HlTLKafwzi2
	2dBb3C72nSx9Hgd/xSbnty0/8h4A4zhRohFum3n5qZS7tlzxUKwqiKLxIebQqT/E
	Q8xPGhj14BrkPuaW/zE7u+iRrrV/88GulYYUfJSnsmj2VjPGPSPF3IXUPGtEmr/s
	QeM/X1KV4JTtNG8bTso8CHIp50AYHmtvQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jkd55nr7t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 07:24:14 -0800 (PST)
Received: from twshared14484.01.snb2.facebook.com (2620:10d:c08b:7f::c847) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 15:24:13 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id B43BE30D6BA13;
	Thu, 17 Dec 2026 07:24:11 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Christoph
 Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Nilay Shroff
	<nilay@linux.ibm.com>, Daniel Wagner <dwagner@suse.de>,
        Hannes Reinecke
	<hare@suse.de>, Guixin Liu <kanie@linux.alibaba.com>
CC: <linux-nvme@lists.infradead.org>
In-Reply-To: <20261215023339.1547944-1-kanie@linux.alibaba.com>
References: <20261215023339.1547944-1-kanie@linux.alibaba.com>
Subject: Re: [PATCH v4] nvmet: Synchronize the TLS key debugfs read with
 admin queue teardown
Message-ID: <179752105172.2694140.18109671206470424220.b4-ty@meta.com>
Date: Thu, 17 Dec 2026 07:24:11 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-GUID: RlD09yy10JiCF2XiDDr11Jt53uD-azVk
X-Proofpoint-ORIG-GUID: RlD09yy10JiCF2XiDDr11Jt53uD-azVk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MSBTYWx0ZWRfX0y/56WIFLhfi
 VqocGZ2UIPH94Ts/sChwCHDKg02f8OsfVYWIkZyUu0gvt55ROjZcu7fGNFe1rz5Sy4p5QqCLKO7
 VE0IHUG/qmAhYPxQ4U5ZJ3F9ZcrCuwQ=
X-Authority-Analysis: v=2.4 cv=KaxHIgYD c=1 sm=1 tr=0 ts=6b23fe9e cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22
 a=VwQbUJbxAAAA:8 a=opyjJ54lDxaurE9Lnf0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MSBTYWx0ZWRfX4bGbwKDwayvK
 qoZUwlClUCTS3FxLzH+pA6Z2aZLohYkv1gPhuib6hAZefJezCUh4gN0d5nbnbnN6euqzlqpbiB4
 FkrgtsGM+meiPrauDPTJmqdNsS0cIBv68Cqo5rqfQYmkFD5BhIwWEDP/yaiuX1A07IucB+kmQmH
 vS6Y+Cvl2TiNf7AvUUUft6a2R/598NVr+lkwkmhL3nlLPo9dUf0YIekBd67O4cFZYUkyhBwC+iP
 ZYRUsVd2ZSiFMncpEhWj8neAdl064Z1qbS7En28OOx6hzeZJQ3EfXtZsgGwaEHsn85TMzCrI2pM
 T8SMZVEFgsKdGWOIZnRtkUCKH2ovDExPfuHdS+xIB2wyPBSxemRSx1Ik4jJLcOxYFxx4SNQc10d
 E/m/+sIIN2eYc12SN9//mD2Me1pQhSPEJjDtMsKaNbx6uDwJldHu/knS0HxFYSE/SXjJZSjAnzI
 WQ2gHPHgSLnfKkj74Mw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_072416_828112_D5CAFED1 
X-CRM114-Status: GOOD (  11.05  )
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

On Tue, 15 Dec 2026 10:33:39 +0800, Guixin Liu wrote:
> nvmet_ctrl_tls_key_show() dereferences ctrl->sqs[0] and its tls_key
> without any synchronization.  The admin queue may not be installed
> yet or be destroyed concurrently, and nvmet_sq_put_tls_key() can drop
> the key reference while a reader is looking at it, leading to NULL or
> use-after-free dereferences.
> 
> Take the admin queue's percpu reference for the duration of the read
> so the queue cannot be torn down, and use ctrl->lock to serialize with
> nvmet_sq_put_tls_key() so the key cannot be dropped mid-read.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet: Synchronize the TLS key debugfs read with admin queue teardown
      commit: 440d7e467b98df9f310277a1f26cafb52758f681
--
Keith Busch <kbusch@kernel.org>



