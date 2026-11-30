Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC321606A320
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 16:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E00P9uHi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ybGGMtV+dfG89KiKnAP+4qgN+vweaEj77ngvDu/rCs4=; b=E00P9uHi065MmT
	eYF2294altCBzgnsoD4r+QIkj353lP6R+03Za1j7zUKw/S+zSVQ23W+plIl8mLkTFd71gN7v9N+ZR
	B8r06UjcQEHbGMpHgHnflbF853VBSVEGr3KIu0rxCBtlz8/HwI2ylieyZgMH7t5HFIuFu5MJbXXoL
	CTOM4/Q6JDBydNXwu6SF3wsC2kREzxmDEE+lTPjkAeFHQc4G1fmpGxLgiBBfPaqR8zc7DIpzVX+3a
	r5lo1hm8Yr+cWhl0GLjZ+Ub/fBjxXljscuXmLIGthT62AdKCc7nAFEXvLg7QlpXUlH9yeg5Qf7lx8
	pfaxn/m/lnwcKZUjLHOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4Eq-00000005GAB-16vS;
	Mon, 30 Nov 2026 16:28:24 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4Em-00000005G8i-3AIe
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 16:28:21 +0000
Received: from pps.filterd (m0528004.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUG1egh866788
	for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 08:28:19 -0800
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j8hfhxs6k-5
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 08:28:19 -0800 (PST)
Received: from twshared98463.15.frc2.facebook.com (2620:10d:c085:108::4) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Mon, 30 Nov 2026 16:28:16 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 36E5D2FCE625C;
	Mon, 30 Nov 2026 08:28:00 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>, Nilay Shroff <nilay@linux.ibm.com>,
        Daniel
 Wagner <dwagner@suse.de>, Hannes Reinecke <hare@suse.de>,
        Guixin Liu
	<kanie@linux.alibaba.com>
CC: <linux-nvme@lists.infradead.org>
In-Reply-To: <20261125061522.231591-1-kanie@linux.alibaba.com>
References: <20261125061522.231591-1-kanie@linux.alibaba.com>
Subject: Re: [PATCH v5 0/3] nvme: make SMART / Health Status AENs reach
 hwmon alarms
Message-ID: <179605608022.3038005.16374480507857072254.b4-ty@kernel.org>
Date: Mon, 30 Nov 2026 08:28:00 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfXycTnyeo5Nr00
 mpWA/8tUOY67kmIL+ydLpmEjFlKBe96RCNW+5D01xDnA9aupHltf0Qn3uR1pxMBUwKVxC4wt7Xw
 rEGbEpcDTNH5D/GErRl93fF06AHwyBw=
X-Proofpoint-ORIG-GUID: D583ML03csDHvDU1roCQlbTT4Bp1txml
X-Authority-Analysis: v=2.4 cv=Es9HPicA c=1 sm=1 tr=0 ts=6b0da423 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=GbPsI2Ihf5RTnMjR_gZv:22
 a=VwQbUJbxAAAA:8 a=weazlnxSHZKdGP-HVdMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfX1fF7X/nAYnOD
 ciBqv0/IrY9rSjV64l9InrMvn1wEoX7aAUjidWlRv9RMR5FTwuPDN7rvN0UqOyX7xaBgegEKrfn
 t8WleAjcIVKl/b/eIb3XgWaKDrk+8KJALFixJU7hwNKumA7G4P66FbEht9Mp/en7l5zdJCwvx90
 YhmNWELTxwVoEYGfqMVQj8dyCHO2D0NMaUdvGIAclruSU+endbJNfWsejQEDPDmdcXcSgoU+V+L
 hQ4mlqlYPAkAvU7loGgN4WcSEapvaK9qEHQwUnaMRBKEUJ/iJFDsaFi9uehOTRG9HgACAkmGIS7
 pCb+BCtNRPBMVuNx22pnmSBpVS0xsNRNVeH9lqSZ5codUsbxKohd+9aRlHn9Km+q8327n7mj5gE
 PybDjsrJm2C+4/NUEOlmsdNirXWi++hAZd6KzRKT/TSiYl69TawTqwRYxKlpMAxYgs2coa4XhUv
 gCmnpHMoEzXlb4sB7DQ==
X-Proofpoint-GUID: D583ML03csDHvDU1roCQlbTT4Bp1txml
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_082820_911782_6B6909DE 
X-CRM114-Status: GOOD (  11.32  )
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

On Wed, 25 Nov 2026 14:15:19 +0800, Guixin Liu wrote:
> The NVMe hwmon support exposes the temperature alarm as a plain sysfs
> attribute, so monitoring tools have to poll temp1_alarm to learn about
> a critical temperature condition. The device does send a SMART / Health
> Status asynchronous event when a critical warning is raised, but the
> host never enables it in the Asynchronous Event Configuration, and the
> completion path silently drops the event.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/3] nvme: define an event bit enum for nvme_ctrl::events
      commit: b16c7a8ba3d1578b635f1658519143e11d3d1cab
[2/3] nvme: define the SMART / Health Status async event subtypes
      commit: 08e375d6271c146126306e704f15e871d63a65c5
[3/3] nvme-hwmon: notify hwmon alarms on the SMART / Health Status AEN
      commit: 1c2ff060b8144fa816e7db751a8ed47c86032c92
--
Keith Busch <kbusch@kernel.org>


