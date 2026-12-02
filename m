Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96DB9606A335
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 17:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0+uw8k4r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rSEFbCu0G1ZfSlu7ssHwPoG8XvAyoIJ/mXKvj8hyamo=; b=0+uw8k4rOfnwGz
	ul/BGFAwJ2IF3ZlzN6VSo4mVxybmHpYLIGtX21X+X1QXhXOlb6th5BztTClgVyjeY/FVCfNAptXYa
	sZ7gQ/Z21r4h9SDaNcEw2ZmpjcKUWj9De6tqjbb9Ck9+qt661w2rUWLI2RLEzwE1lpAg6TnLiBHrB
	+EQsB6wNcEiNgEkgbauRXFW3e0J8pfK76/4aRCZhyA+770BEgLJgD0RIhme/KijrXZEKFLiU1yfhr
	mgeWMJCfP2fIS9H9OtQgTaH+PewQuoplkPq+ttWrjx15zWU//5YY01YtLhvu9mNq8wtn3hhzptg8A
	bIt4rZXgMwXFdDAdu18g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm3v-0000000BuW0-15ZR;
	Wed, 02 Dec 2026 15:16:03 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30] helo=mx0a-00082601.pphosted.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm3p-0000000BuTX-0i3B
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 15:15:59 +0000
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQrLP352866
	for <linux-nvme@lists.infradead.org>; Wed, 2 Dec 2026 07:15:56 -0800
Received: from mail.thefacebook.com ([163.114.134.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4ja13wrj68-10
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 07:15:56 -0800 (PST)
Received: from twshared0678.02.snb2.facebook.com (2620:10d:c085:108::150d) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 2 Dec 2026 15:15:52 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 00DCE2FE84E84;
	Wed,  2 Dec 2026 07:15:36 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>, Nilay Shroff <nilay@linux.ibm.com>,
        Daniel
 Wagner <dwagner@suse.de>, Hannes Reinecke <hare@suse.de>,
        Guixin Liu
	<kanie@linux.alibaba.com>
CC: <linux-nvme@lists.infradead.org>
In-Reply-To: <20261201083456.1221724-1-kanie@linux.alibaba.com>
References: <20261201083456.1221724-1-kanie@linux.alibaba.com>
Subject: Re: [PATCH] nvmet: bound zone append to BIO_MAX_VECS segments
Message-ID: <179622453600.3405999.4413407805654371680.b4-ty@kernel.org>
Date: Wed, 2 Dec 2026 07:15:36 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX4urm72Lyq6yh
 rz2jn3Y3s1OZOgeaayCq1pvbiylAe2QuCTiaOgOLQxV1qPZ+lX2xOC535tzHN56sSsZE4n37AeS
 J5h4Ys0mBNNtc5PIqt+anyUiT0y9QRwCmVEY2O+NB02vwMSfgXukX3viuy9SwSEbB55jSliukEB
 /XObTayWMi08eK03DUBJ35b2ym1eiI0oKDKOl3/DTtSFNwJ4wdUpOeFeHALoS7f0uJ/YHJMaehG
 7va1rWU0ae9t62Or7kuufw3vhaHIkW27qPG2hG6kSUknlSAHHPF/xRF9TiclgkC3ZQagmNrZDH6
 XznngSHNh9b85WAgO23veEz6F7H4KUDLg2QO0tYNyCWb0xg2cZ7Bw178rf+Lygs2y19D/j0G/tZ
 dpMKmH4rlb7aXqS7Eg7NwEjdQKdRKQF79SkJc+c3RVStXKG/UvHOacBW0+xFrXnH4KZC1AxgRfb
 BdL3gpgBZqeQOBvc56g==
X-Proofpoint-GUID: kSGPyXpwXizzqpRv2_hAhdBkzPoKdOMe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfXwDqU477U9Xs9
 bVMAWa/XHggzVmuKPqdf05Du/g4xGxTgYmPYZiI9Ak3M2PelHt6+jUW0Bb23zpK0hm8TwAuKgov
 MUzZNrzAnwNaGK0KeILp7N5t3RmfQsk=
X-Authority-Analysis: v=2.4 cv=N9K8hG9B c=1 sm=1 tr=0 ts=6b10362c cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22
 a=VwQbUJbxAAAA:8 a=54DzxffdP8eL9cW7s7MA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: kSGPyXpwXizzqpRv2_hAhdBkzPoKdOMe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_071557_958376_20C9F621 
X-CRM114-Status: GOOD (  11.07  )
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

On Tue, 1 Dec 2026 16:34:55 +0800, Guixin Liu wrote:
> nvmet_bdev_execute_zone_append() builds a single bio with req->sg_cnt
> entries. A fabric host can submit a zone append whose data length
> exceeds BIO_MAX_VECS pages, and bio_alloc() then hits the BUG() in
> biovec_slab(), killing the target. Unlike the read/write path, zone
> append cannot be split into multiple bios.
> 
> The ZASL advertised to the host is derived from the backend device
> limit without accounting for this, so even a host that respects the
> advertised limit can trigger the BUG.
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvmet: bound zone append to BIO_MAX_VECS segments
      commit: 7c1b4ba4988fb8c2f28a8d3ddc92686f25c24225
--
Keith Busch <kbusch@kernel.org>


