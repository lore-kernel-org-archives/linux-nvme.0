Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A508D606A322
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 15:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XFNyymYd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=EGWcK7+8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IPzSv4XuZ2p2Y+CKTWKzTzgXJhfd5I6lyDUHbEyVo7o=; b=XFNyymYdIMpi7t
	lB1G9oXlAHkLwNmz/s7dJcI1gL1HCPTaX/myrDwahlTEwUWHdojAPsqJpxj92CH2YI5VuizYbYEEh
	z4vkVCT3/ytdPrkCtVm9RmUPqyLAtq2L7g7PtpeKBkmrQeJ0Ewk3ZQmqOQXTAU2jmJWpf7UED4HhA
	96fXpiCV3RSF3Zghs0Z/oVB/2VSdVxgClbwA8pFmsljYgGYU0RM2BtoZelSRBYsAL68RPYBa9TSY/
	RodtykgfEgEcAMpF7KJXOPaLVAD2ug4Kd42VuomMMs6aNw3JwqjFQWFGxKTfx3ByswxrtfjAb3BDY
	tJ2k7QAXnEpSEE03MecA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVMS-00000000n8X-1Xux;
	Fri, 04 Dec 2026 15:38:12 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVKv-00000000mso-1Lqy
	for linux-nvme@bombadil.infradead.org;
	Fri, 04 Dec 2026 15:36:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=IPzSv4XuZ2p2Y+CKTWKzTzgXJhfd5I6lyDUHbEyVo7o=; b=EGWcK7+89zu2dGkK3gYNboN7Lq
	/R53MhV362hObgqUeHY/DljIamDDR6MYZty97S4+BskWB3mw7A1opnE7aBfp/BTWRPdxAGPvqzqg1
	yPeM/eg/VN9z0iU+G4kAucq+A+6Lft3soNgVpEGKwduVFoavrIAeRbPKX6L9AQ6bvNwJ6eyI3t9u0
	SMvmm8vR9RlzdMejHiJ0vUBATSHSnxpVZvpnExVSuRaOseLNFdSdOeRq+kIB9pjI84W0B3vPr1Hia
	mz2GgojRYXtNfsgTz8QZIHriVHaUOP2W6rmHkJoDteKpxAuV4RFe+YLwd1U12h6Tx0sO1bIYgrS1X
	r6acSKpQ==;
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVKs-0000000EXFP-1EXw
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 15:36:36 +0000
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4FVZOA1049202
	for <linux-nvme@lists.infradead.org>; Fri, 4 Dec 2026 07:36:29 -0800
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jbq7gu0bk-5
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Fri, 04 Dec 2026 07:36:28 -0800 (PST)
Received: from twshared23513.03.snb1.facebook.com (2620:10d:c085:108::4) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 4 Dec 2026 15:36:26 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id F1AD6300D158E;
	Fri,  4 Dec 2026 07:36:01 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>, Nilay Shroff <nilay@linux.ibm.com>,
        Daniel
 Wagner <dwagner@suse.de>, Hannes Reinecke <hare@suse.de>,
        Guixin Liu
	<kanie@linux.alibaba.com>
CC: <linux-nvme@lists.infradead.org>
In-Reply-To: <20261202115856.2235187-1-kanie@linux.alibaba.com>
References: <20261202115856.2235187-1-kanie@linux.alibaba.com>
Subject: Re: (subset) [PATCH v2 0/5] nvme: target and host fixes from a
 drivers/nvme audit
Message-ID: <179639856197.1243276.13786251964662491553.b4-ty@kernel.org>
Date: Fri, 4 Dec 2026 07:36:01 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MiBTYWx0ZWRfX/vrRdgceKDLV
 g51BNKebgrl1v9XtAlXXWlz41dDcDN5vToPX/Kunh1tob7pqAI7GH7QG1eSdfE6CWKAUcAqV+q8
 oYUfIjgDgQo51/oZOgATQFXuuRhvGJGz6cs8EHrap4BNe/w3rRWF/hNzGkjXe7Z5MMhl1Ie9IEY
 8yY5AQMw7Zs5sFSjWlI/nV97tkphfSpJ0KbKZUVvXoO0zh+aSiWz9LqKMapIl8RChmrF8hZGZ19
 S+7pDvz3zgH4SOPB0MI12dV8w2ce3wzCRBaT8bHf7FLI9YeB1zBALrLTtEGZSxuS2dHiowqre7q
 W9lx2CHnEmNsnWTc3Mtx9V09aRXY2A+5jf1/wk8S563gO4J0+VGfD6EoKIJ+sqx+ESlAzdfsk7a
 d9AqE2kW37vwGaUJQCbA+QSLA8ERZ6BonR0nY1p1R29YaqWo7wJsJ7zkPzc+yEioekPP0b4oAQD
 N66kf9KxJ5yycpqw1Lg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MiBTYWx0ZWRfX5NRMLkT2PudS
 kW1c39dshcG1b8ZDztXybQE7tbEvVE8NhjEoyhpS4F8+nLsIw8ifPszH9OD6lgCK9aEoWqLla3p
 FnA0GZwTGCZWNbPMxQY26tnJBY+xs3g=
X-Proofpoint-ORIG-GUID: jC5RrIeQc1U0zDPAZjMALd_My_TPtssz
X-Proofpoint-GUID: jC5RrIeQc1U0zDPAZjMALd_My_TPtssz
X-Authority-Analysis: v=2.4 cv=AYUkjHXG c=1 sm=1 tr=0 ts=6b12ddfc cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=03ozwUkBphtHgyqjj1sw:22
 a=VwQbUJbxAAAA:8 a=7A3aPl_fWbJgq0f8dyMA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_153634_597298_3B23431C 
X-CRM114-Status: GOOD (  11.97  )
X-Spam-Score: 0.5 (/)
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

On Wed, 2 Dec 2026 19:58:51 +0800, Guixin Liu wrote:
> A static audit of drivers/nvme turned up these independent bugs. Each
> patch has its own reproducer and regression run, described in the notes
> below its diff.
> 
>   nvme: mask the status before checking for Host Identifier Inconsistent
>     The EDS->legacy reservation report fallback never triggers when the
>     controller sets DNR.
> 
> [...]

Thanks, applied to nvme-7.5.

[3/5] nvmet: complete the passthru request after applying command effects
      commit: 5e6831c147e6dc2c0afe4763ba5730078d053429
[4/5] nvmet-auth: reject negotiation when the configured DH group is not offered
      commit: 2b8fe4f292ccc1420d1caa2e3acfa65da93b1da0
[5/5] nvmet-auth: require a DH value when a DH group was negotiated
      commit: d10573cff8d58421096816bf95ce50eb09c2ee6b
--
Keith Busch <kbusch@kernel.org>


