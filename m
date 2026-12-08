Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3698F606A31D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 09:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ljOgcrIP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=ljOgcrIPSFjh4lCnPrS8wJfV4K
	jCzSXej+FursNJ2Vw2DCx+Z8wNJNWJzAKkhy2hT/9irI/ySb22rRyaSk5oIZfujXe2v0FOnPOMph+
	LR+TgovV5Z3fQ/K3ohRsxkAgWBlMEG5qWpBBi/kc+FKiOTB7UIfkDzV048qY3DBOHio9tzR03CnX9
	tROxDQfG+y2IcizYxqivtD2XfFL1KAM+ci6gZhWgrveYF5fgypdP3bEoUv/ufdL0mvLjyPDV8Vpr7
	TsG6Lj2Ck4kSEY4QZFuEEb0zSGov9HjWh75aW5uL7Or1Kc905LmouMe1J3AyqXI26lz4dpHAPiY93
	lSGNbcyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarCJ-00000008a59-3KGp;
	Tue, 08 Dec 2026 09:09:19 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarCH-00000008a3S-0q6p
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 09:09:19 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id A261368CFE; Tue,  8 Dec 2026 10:09:07 +0100 (CET)
Date: Tue, 8 Dec 2026 10:09:07 +0100
From: Christoph Hellwig <hch@lst.de>
To: Li Youhong <dayou5941@163.com>
Cc: kbusch@kernel.org, axboe@kernel.dk, hch@lst.de, sagi@grimberg.me,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>
Subject: Re: [PATCH v2] nvme: round physical block size down to a power of
 two
Message-ID: <20261208090907.GA567@lst.de>
References: <20261207094206.3060084-1-dayou5941@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207094206.3060084-1-dayou5941@163.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_010917_381141_CD965D56 
X-CRM114-Status: UNSURE (   8.72  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>


