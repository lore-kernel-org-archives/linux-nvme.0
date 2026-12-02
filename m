Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42327606A329
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 16:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3US08U+/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8mb9RYah8pUVMvbZvg3p/aGZi5FhHjzrF3YAJHQ4N/4=; b=3US08U+/VGx8tL
	KKn9mnoDqHIJHhfKyjKdWJrER1Xigm9j+9VAg7kc57SP8bOyzBUFNQ/aEw3lJlARapFHYrfpAseDT
	gB0Zv5n1eeAPf19NhKwGTAbw9S6OS4PTbAChbHHsbDYjWxfONZlUNho7bkUYo6Kr336OgUBBtqj+a
	/1KIzad+CAIqrDgs407N1nclr1RWm2bu7QkaJahrBedXl6IF1eao3VATI5PtSFkZGb6s6IQOQO3Io
	ens3b+cvfpSNNfORDrBq7baRoyWDdZmp+EcitE3GTkgKJF6HwDiuT4wVn50hXZf/QBwnJZNcVcgQ2
	e+aiwpnJKwwByhicXVMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm4b-0000000BuxJ-08bn;
	Wed, 02 Dec 2026 15:16:45 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm4Y-0000000BuvN-47ll
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 15:16:44 +0000
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQ4Bn4077670
	for <linux-nvme@lists.infradead.org>; Wed, 2 Dec 2026 07:16:42 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j9qxfu88n-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 07:16:42 -0800 (PST)
Received: from twshared36151.31.frc3.facebook.com (2620:10d:c0a8:1c::1b) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Wed, 2 Dec 2026 15:16:40 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 354852FE850C5;
	Wed,  2 Dec 2026 07:16:35 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>, Nilay Shroff <nilay@linux.ibm.com>,
        Daniel
 Wagner <dwagner@suse.de>, Hannes Reinecke <hare@suse.de>,
        Guixin Liu
	<kanie@linux.alibaba.com>
CC: <linux-nvme@lists.infradead.org>
In-Reply-To: <20261116114208.2226472-1-kanie@linux.alibaba.com>
References: <20261116114208.2226472-1-kanie@linux.alibaba.com>
Subject: Re: [PATCH] nvme: document the per-subsystem iopolicy sysfs
 attributes
Message-ID: <179622459521.3412479.1163577260167304888.b4-ty@kernel.org>
Date: Wed, 2 Dec 2026 07:16:35 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Authority-Analysis: v=2.4 cv=M/HYuCws c=1 sm=1 tr=0 ts=6b10365a cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=crHB47gyY4rKiduisYu9:22
 a=VwQbUJbxAAAA:8 a=54us63YHYWHqKNPbwcYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX8sdT9vV/CNeN
 WwOma2hf9r35as2hpUAYkH2WaELFGMRF2QlJ4dFv7G7p/HkMMFFdAPF1KQVwPTQQO/vr/p+G2sX
 cat0pRRE8VzgMr6BbzqeSAMCR4RWC5w=
X-Proofpoint-GUID: 1GEztd2UpfTZtG1yn5T3Gkf4D_wU8dYO
X-Proofpoint-ORIG-GUID: 1GEztd2UpfTZtG1yn5T3Gkf4D_wU8dYO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX5zJhGL1/p4TJ
 C8F6MIC/cXmIGhnIFxtcRZbqVR4fl0N9gL0VWrxBgqUTECrTL3gSVV4lCzGsntq+WgfrgNMAkDE
 S6dNHhtIUneAyryZoR6NGPihqxiIMtnPjjPPX+Eheyvma7UBbf2ofTmBVKSAAFeRuKLvw1fjyIM
 co3cfRxGOv44J177o6T3/AUATBjkOlo6Hir4jeOCiLcdHLZ2ZFc7FZK4NFwN/ML6MH2dj3Eulwq
 fma7/PIoF/NSF61RJeE9b44bHwtuQx4a41C6VZqW0roE2OhqCLtv7ZsDnYCvp79Kli8+JSYPVZL
 kz+cKY3FTmUZaxe1A6B7zNpwy3YWXNe7dsNzKdIGPb0NS7KCbNXZLAGJa3C+Ab2VC8baaZt4Ed2
 mHvual0P7CRa99WBJAbFwI7QC2RsJnBlXefl5yFzNWpt/OASEsNHUrsdb1WNd8m9Dvhhm+1nppc
 eeQ8nJL0bSBjezbBH5Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_071643_036824_F9A9947E 
X-CRM114-Status: GOOD (  11.18  )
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

On Mon, 16 Nov 2026 19:42:08 +0800, Guixin Liu wrote:
> nvme-multipath.rst only mentions the global nvme_core.iopolicy module
> parameter. That value is only picked up when a subsystem is created;
> changing it does not affect subsystems that already exist. The runtime
> interface is the per-subsystem iopolicy attribute, which applies the
> new policy to a single subsystem immediately, plus the read-only
> iopolicies attribute listing the supported policies. Document both,
> and note that discovery subsystems report "none" and reject writes.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme: document the per-subsystem iopolicy sysfs attributes
      commit: 3e5d633110b4a95b8cfffbcf6b8745ba73c952ec
--
Keith Busch <kbusch@kernel.org>


