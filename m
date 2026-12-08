Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 529F2606A31D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 09:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cKxSzhHx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6EyIoDgweGMXutXD7Kr+abU0JnvEC3nqUXO5LCA1nVA=; b=cKxSzhHx5jsPoy6TuholJHQkFq
	YrxV06wzSQqSdMEr3sdI5upoUPAtIPIm3kIGHm6GByq694zYRkoNNOC8UN94j2qy8E3QOJJKVlt12
	NXCU2MEYL/3Ktw9ucMePxcz0PW8pEbUSz5KM4vg2Q+eny29tbfHq1DfMtiV5k5kI3HK/RuGDet5G1
	vd1tSRaxVrxYK33TUpDC+tqwhPcFD7mkVZ0r9/+PowBp+lc8jN3Q+C8fke8Umsd8pJayOScRDlq5O
	hcLkPjXHfqqCus3z8MKCnDSLh1SQ9WZGXWE1HEClxTJs/P1wHwM8jPw+VWu6Z0z6/vTLtgQHylK/W
	RdcaThkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarg9-00000008de8-040m;
	Tue, 08 Dec 2026 09:40:09 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarg6-00000008ddF-2o49
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 09:40:07 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 5332E68D07; Tue,  8 Dec 2026 10:40:03 +0100 (CET)
Date: Tue, 8 Dec 2026 10:40:02 +0100
From: Christoph Hellwig <hch@lst.de>
To: Lee Jones <lee@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Logan Gunthorpe <logang@deltatee.com>,
	Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 07/10] nvmet-passthru: Free request and run effects
 before completing
Message-ID: <20261208094002.GF2592@lst.de>
References: <20261207145416.3697979-1-lee@kernel.org> <20261207145416.3697979-8-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207145416.3697979-8-lee@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_014006_857128_ECB43797 
X-CRM114-Status: UNSURE (   8.63  )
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

This is basically a duplicate of:

5e6831c147e6 ("nvmet: complete the passthru request after applying command effects")


