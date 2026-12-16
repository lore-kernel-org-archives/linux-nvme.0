Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA93F606A324
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 15:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yzdFWCCs;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=miSwKEyd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O9FO40NLGac6Dfff0YqShrgzg1Maq4/QCuUnfS5Zp9Y=; b=yzdFWCCsp9LDgt
	dFKX2FQGoP7KYORvtwv8My7wSChBICtg8aSqzjmLX95qhDuvmTjSWAJ1aDHq+epTBT+VsD8oui3D1
	WJU8ZjBo2iFlZ7QjH8FyqHL4Y3lybQ2yBtWitoeGes7C9nljATTEU5T1EQ2X44dXttJ1JvTFJ6A2o
	YX+SDah3BfG7+GlGJCAV3v5bOLqi0uOq0Wdlm2dB6O4XBd1miNZ04r7+IGhqBPCEeVmWMGArOn3di
	U/0M76MN0up50B+J2e50qq9ca+5dakSuQjWffaUd0N/QQDP/8wy4nk/ZjpPi4iYioAWrtLOtg25Pg
	0YtaKaDiBANiHmFJfvzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqV2-0000000E7qq-0w9d;
	Wed, 16 Dec 2026 15:01:00 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqUq-0000000E7on-1DS7
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 15:00:52 +0000
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBeuVc2539439
	for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 07:00:47 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=O9FO40NLGac6Dfff0YqShrgzg1Maq4/QCuUnf
	S5Zp9Y=; b=miSwKEydB6VoAtixLOJTUKi8x4kh5EzrdljCRpHrbUQU267AZOjwK
	kTjxOub1zP5/y9nmSIKFwzks9H+jfU/xhwVvUIpSAoYq9Xe5xS3j/BP78LUD7KD6
	C32oJm0VewV7ue0+5FaYYi2t5YmTXm0GhUXP952HY3qGgU0nkp3iHZ+G0fcEprmd
	3cd1MzuWadSc1udu0xSBcwJsbY1v67SGwCCfgR3ogum9FuBeEwpfdsyhvSTphwui
	tubE+1flSohcYT92kJ7K7DRhe5qpf8h4PSYxJSt1jQsiYFeTBPvANM+WVmntK3F5
	dYKbdBM16SbaZwindtL3Mr1sYejg7x/Ug==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jk5kxh6r4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 07:00:46 -0800 (PST)
Received: from twshared47110.34.frc3.facebook.com (2620:10d:c0a8:1b::30) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Wed, 16 Dec 2026 15:00:45 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 3DA1A30C84F18;
	Wed, 16 Dec 2026 07:00:34 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Christoph
 Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Nilay Shroff
	<nilay@linux.ibm.com>, Daniel Wagner <dwagner@suse.de>,
        Hannes Reinecke
	<hare@suse.de>, Guixin Liu <kanie@linux.alibaba.com>
CC: <linux-nvme@lists.infradead.org>
In-Reply-To: <20261215024142.1568429-1-kanie@linux.alibaba.com>
References: <20261215024142.1568429-1-kanie@linux.alibaba.com>
Subject: Re: [PATCH v4] nvme-auth: fix data race on ctrl->transaction
Message-ID: <179743323424.1641425.4446293086224642344.b4-ty@meta.com>
Date: Wed, 16 Dec 2026 07:00:34 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1OSBTYWx0ZWRfX5GkFTw8NCX0E
 Zd/AQUAsHbMv/KJzXzuUteHLo0YMp1KuhAQXhyoJS6Wha6q5vBMwzQnb8mdxxeEALOnloX56HCi
 LLpZDOdakVHUAinEi47wmouv73YExTA1vG+vzkQVaZcASA30lj7TtVsYa0BlRSsg2K8Of5od9k4
 Z5ckF/uFSTgtZQULl9X5lAg4F1ZeHQqn7yw0Kyg6xCGHbPjtS0lNszj71/aHSpMdJvIEcFUqqRF
 DhJTuixggp7kSYmqeMK9Na8U5LFtsNXFjLKOIsBTUArb0BSlv3gu35hcwY7/XwewZggmZBW3Pye
 4RVOCqzRw2c/faDfGP0PaMizVa6QjYipxu3M6W3RSw5VKhWUg3JrbZKMh/D8ez4D0wiZgVd2nIm
 Fl0MUABvYdVNgabtAEQsO415inLSX0EBh5MfvvtP8JlykwV07uQUHPDHkT8qxyVhTgPrFGjU9mt
 /DV/TP+hAYaE8pb6vkA==
X-Authority-Analysis: v=2.4 cv=Pd5qFShd c=1 sm=1 tr=0 ts=6b22a79e cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=crHB47gyY4rKiduisYu9:22
 a=VwQbUJbxAAAA:8 a=MwHSAv_mMm1umJyYopEA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
X-Proofpoint-ORIG-GUID: niEkt2ieI9jGO5KKnODaXZfrnCALW_n1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1OSBTYWx0ZWRfX/L7u+A4VFmAn
 3U7x4GJfdCUeeerKkfUulOwvlAGVTEXbQpYuIjb7Dfv1LrIEEjiw19RECk/RM8HPRqy0ubQ92cz
 +ZOpAppWN0SpMDgUYYjhfZ7GD5Dn6FU=
X-Proofpoint-GUID: niEkt2ieI9jGO5KKnODaXZfrnCALW_n1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_070048_369645_FA670720 
X-CRM114-Status: UNSURE (   8.97  )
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 10:41:42 +0800, Guixin Liu wrote:
> nvme_ctrl_auth_work() queues the DH-HMAC-CHAP exchange of every queue
> on nvme-auth-wq without waiting for them, so multiple
> nvme_queue_auth_work() instances run concurrently and all increment
> ctrl->transaction in nvme_queue_auth_work(). The plain increment is a
> data race, and the lost updates hand the same transaction id to
> concurrent queues.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme-auth: fix data race on ctrl->transaction
      commit: 1479d034b589bf260046fe9ab3e35909cc860d9d
--
Keith Busch <kbusch@kernel.org>



