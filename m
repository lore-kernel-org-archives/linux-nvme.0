Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428CC606A31D
	for <linux-nvme@archiver.kernel.org>; Sun, 13 Dec 2026 05:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uy19QcwX;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=yz1zVfVk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Subject:Cc:To:
	From:Mime-Version:Date:References:In-Reply-To:Message-ID:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5Au7ynarzjbGWsaR37cEwTPCKujtGhddFlYv9ditf0c=; b=uy19QcwX6zZJIrzws82cdlJTTu
	p34qqX9cif8bvA9TW94mUnY2+kHBHKQYH3aOUNW0PQGwuXqNtDQbJvOnYKF2tO1RKNku+cRFJ1yBQ
	ge6JvA0o/c5WKeobi9PUPPqBo9wBc4lamDsuKND0kna4N2VPUTO1QS5bimJP45Lfx8ld/9sosWLIF
	TROrF54yxFpazvViB+8x0fmtlRrzpEE4RaJqrYJPXZ35PQuScVRhNvGY5On7NpMCuEiSK9OYFuVfV
	19RFqOU/kS4veqFKNaCbpOjyfaPXUjsj3EcRptQCOI+I6drUV7EyaPQAgVyS5tNyIukVgXwKxcnSX
	iVxPle4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xccGd-00000003z6T-3GmK;
	Sun, 13 Dec 2026 05:37:03 +0000
Received: from mxct.zte.com.cn ([183.62.165.209])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcHu5-00000002et4-3Et0
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 07:52:27 +0000
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jmdv36R9Mz4xNt6;
	Sat, 12 Dec 2026 15:51:59 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797061919;
	bh=7fe1DrlUH9RDZJGqg14RPok/gr4Ubi43th3LJ9UuW4s=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=yz1zVfVkXPn/WqSWYxqYFPW+eMUgZsiPN0onHqxeeqHtShC4MqiPsgtGGCf94+dvT
	 nyY2ZdB4/1ePSIe3zujmAL9jIXc5tkexUqV39Qtrt2uvxsuyRLDvLzCZwmPfbMQ4UG
	 CvMet7NHOeJjb1lxC8f1Q5oVVMMOKIAFTeV6wDVNsemhDPZY1ztFHp6jflRoYaNBHp
	 GnAISxiXLIo+PVT5tWcY6Q1gYno7WUPDaro0qd43ajH2flgder7Pg50Z3F0xYCEIOG
	 DNxYFXQAiPtOVkyGtmzPMd0DNvmJdThSAGRp1f3/gTfMb+tv1tFxabfYYp1V1q4Vr/
	 LSk/A++dA3vIQ==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl2.zte.com.cn with SMTP id 6BC7pw1N016445;
	Sat, 12 Dec 2026 15:51:58 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Sat, 12 Dec 2026 15:52:00 +0800 (CST)
X-Zmail-TransId: 2afc6b1cfd207ad-51888
X-Mailer: Zmail v1.0
Message-ID: <20261212155200487YqHSQJytuKvQ6ZltWQ4NA@zte.com.cn>
In-Reply-To: <20261210144924.GD6070@lst.de>
References: 20261209221813508XoToKpfkxOEERQV7rRXNq@zte.com.cn,20261210144924.GD6070@lst.de
Date: Sat, 12 Dec 2026 15:52:00 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <hch@lst.de>
Cc: <kbusch@kernel.org>, <axboe@kernel.dk>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
        <stable@kernel.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSF0gbnZtZXQ6IHJlamVjdCBhbiBvdmVyZmxvd2luZyBTTEJBIGluIHRoZSBiZGV2IEkvTyBjb21tYW5kcw==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL: mse-fl2.zte.com.cn 6BC7pw1N016445
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Sat, 12 Dec 2026 15:52:00 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1CFD1F.000/4jmdv36R9Mz4xNt6
X-Bad-Reply: References and In-Reply-To but no 'Re:' in Subject.
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_235225_987429_53BBDE39 
X-CRM114-Status: UNSURE (   4.68  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
X-Mailman-Approved-At: Sat, 12 Dec 2026 21:37:00 -0800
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The first one is real, the second one probably doesnt matter, but it
> might not hurt to explain why in the commit log.

Both will be addressed in v2.  I'll drop the ineffective error_slba
assignment from the discard path, and explain in the commit log why the
ZNS paths check only the starting LBA, so an unaligned SLBA in the last
zone will keep returning NVME_SC_INVALID_FIELD rather than
NVME_SC_LBA_RANGE.

Thanks,
Shao

