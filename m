Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C2F606A688
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 07:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wcm9Gm2z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6/Cx9tWisPKV9dFDVceqr4ZUEn0lHLYuPUGg8zJctWA=; b=Wcm9Gm2zHBpQej4oPuWynSoBWp
	aK7wgxFfJZ4+3wR6l3Xf68CC4WEv5YKfRNul2/IVpnHtWHMwZqbHGYFRStwfBbq1OUMf91Jv9Hiy5
	S7ZXwuAVGEx+mJDVO1+/0p53I4vhC9YIlDS1mI+HgSvmPvsdqcyOA7Hi0Bg1NmC0BZl5O9YWMQ72O
	N4QQko4Et527L9uH9wZpjg9ErwnuPwbrIBCiyytIdAcNSsYt5xNokXomKn8pqLcfIkaVuFdG+z79Y
	XJrKhFR+FHLMQO5jzp1W9Q/JoiSY28tXRCaSrxcK7w0VGzubhcHZ5hVFt+0SQuSzTQflvYspvEoD/
	tfPN4tPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfuEJ-00000009wcz-1pvp;
	Tue, 22 Dec 2026 07:24:15 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfuEH-00000009wch-1aJw
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 07:24:14 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 9019668D1C; Tue, 22 Dec 2026 08:24:10 +0100 (CET)
Date: Tue, 22 Dec 2026 08:24:10 +0100
From: Christoph Hellwig <hch@lst.de>
To: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Cc: hch@lst.de, sagi@grimberg.me, kch@nvidia.com,
	linux-nvme@lists.infradead.org, brauner@kernel.org
Subject: Re: [PATCH v2] nvmet: don't export a zero lba_shift for
 file-backed namespaces
Message-ID: <20261222072410.GB8812@lst.de>
References: <20261218093959.48196-1-soumyadipsaha1990@gmail.com> <20261218173443.58263-1-soumyadipsaha1990@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218173443.58263-1-soumyadipsaha1990@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_232413_563295_5E67B5D3 
X-CRM114-Status: UNSURE (   8.26  )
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
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Chung-Wei Lan posted a similar patch before, and is working on the
proper fix now.


