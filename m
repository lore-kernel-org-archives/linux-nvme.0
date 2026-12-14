Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E26606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 06:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s1Ii66AZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=b4zhqQqk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=s1Ii66AZhFl11rzfp3Z3cFD9bg
	pHTikmuw7n1VW1PfkUdEO4YFgxEQXrHm32cjoO3uFc0CEc2lfVX7roeUO8/wdJL4rg/at4YtNZBHn
	MR9O0fdRUZW0isRGEZONCa2BdFr6faIZQ0zDeqrUFGo3+0C3ZDaASZWu2UtjT/Nn3iUs8z08PfCPh
	InpCs+5kdinOeHYQweWLR6skNcoxZRyxpTaHj7T6VMwi9QJrdkONAqv15NjI1xv8r93PB1RHOEtjn
	3yHunY9EN9l6faW/CkDy5f6IDODulIYRm161HgHqohmoCAGpI71+8yuBsG6KUu/XuaUhD9HHkl0XD
	TthxslLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczsj-00000006NY8-457e;
	Mon, 14 Dec 2026 06:49:57 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczsi-00000006NXq-2N1P
	for linux-nvme@bombadil.infradead.org;
	Mon, 14 Dec 2026 06:49:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=b4zhqQqkTpX6lWnURi5tstnUgk
	3QHm3uEBCNLEfhnrVxBO4Enbr0flC1iqAJxkgh81N1CNWvV45hMKDwBgmx4SJFeiKc8uy0RMm+mbD
	rddyGzjZTbo2YCOXD/+NpUNpRXMSywuRb1yg7t2ubGc6Swilh6vLCajwLvgNWZb1zg6Mq8OoXEVGj
	1baUiXiKMio9TWNFr+ES8ZNnN8dxgG0AauWEUodTAuth+7lB3JynZ5804GG1HbQAydvkvifrKSLsW
	h7yEzOhsfJovurFqRhkz6apZrYjUOIQNnmcKxHASLkXDO1LVEN6sP+2k11yPdwnWPh01f8EJlq3iG
	xEgsYVPw==;
Received: from verein.lst.de ([213.95.11.211])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczsf-00000004LVs-3bdc
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 06:49:55 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 8766A68BEB; Mon, 14 Dec 2026 07:49:48 +0100 (CET)
Date: Mon, 14 Dec 2026 07:49:48 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
	Hannes Reinecke <hare@suse.de>, Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvmet: reject TCP ports with TREQ required and no TLS
Message-ID: <20261214064948.GD7653@lst.de>
References: <20261212032433.8960-1-bugs@stellman-greene.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212032433.8960-1-bugs@stellman-greene.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_064953_833080_217B124C 
X-CRM114-Status: UNSURE (   9.71  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.0 (/)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

