Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333A0606A31D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 09:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BJnMBV65
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=otG04C4GeWlHoRn3vCm6LKbTGFZFpRN5YG6oyPgtXmk=; b=BJnMBV656hVyWbuLg//fhBAE1l
	qrokN9VqBmwT8eoh5YhEqWdzqwYgXPIxob0ri+/xEfYC03hDpL9Km2AcgsCRTgUGkJrKQCTqcsCnc
	/MltRtk95JlOHAjxZzrU70Flfar4FfczkiB63pA4vzwIfkacN1FQWEuMDoBhgGLWG1bew/BqlH75+
	8N0Spk4hGV/zZlwon2XLyCl5Zy8zRjaRhaNyjlMQaTkzaxnKCn6sgMPZKjj0iDnMvW7cKCo5HaOSE
	FVl5ItdxlYVnMIRUjahu4jLvzTq905QAonZRtHc7Cf+eSYZfQ7z8Uosfwy+MjYHo4m1ORhLY24k3U
	9krRM3dQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarT1-00000008cF1-3ieI;
	Tue, 08 Dec 2026 09:26:35 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarSx-00000008cEJ-1wQj
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 09:26:34 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 24F2A68CFE; Tue,  8 Dec 2026 10:26:28 +0100 (CET)
Date: Tue, 8 Dec 2026 10:26:27 +0100
From: Christoph Hellwig <hch@lst.de>
To: Lee Seong Hyeon <ihopenre@gmail.com>
Cc: linux-nvme@lists.infradead.org, hare@kernel.org, hch@lst.de,
	sagi@grimberg.me, kch@nvidia.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND 0/2] nvmet-auth: fix use-after-free and
 out-of-bounds read across queues
Message-ID: <20261208092627.GB2267@lst.de>
References: <20261205004816.2017-1-ihopenre@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205004816.2017-1-ihopenre@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_012633_571656_9B8F26FE 
X-CRM114-Status: UNSURE (   8.00  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the resend!  Please take a look at the Sashiko warnings,
which look correct to me:

https://sashiko.dev/#/patchset/20261205004816.2017-1-ihopenre%40gmail.com

