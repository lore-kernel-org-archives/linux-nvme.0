Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91617606A32E
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 14:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CMZ0zBkb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=CMZ0zBkb1xu6OhhIW+S71TX0yq
	swCvBFUMGKw/bz4uN9R6w/ltYl2GLqV9go+/A2G7htkad4Ji4C9IP6redS2RmUT1MoxFX85BDVO3R
	6DQ3FwUkRI5UgXvWhn6HIkPCUGsbTHq4mtZcoZS5bhxX2PyfiQH1LbnVUBH6sq8dUfM4q/AGVrzIo
	fzyLc1tLgR5CapNdTg8zSx6g69Wo552srMWqergtPXxne2ghmq/ARfR5PSyQfb2qeo6tAaccqp+AM
	8BR85H+xAUg3Zz1oTQkj27OmHZGuad1xu7PzozimjpjOxxhK71ccfPBcOzpG0BKBUioKTCo4AKqJ8
	TW5k7tag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfTZ-0000000FabN-1JnA;
	Thu, 10 Dec 2026 14:50:29 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfTW-0000000Fab0-18w8
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 14:50:27 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 76AAA68D0E; Thu, 10 Dec 2026 15:50:22 +0100 (CET)
Date: Thu, 10 Dec 2026 15:50:22 +0100
From: Christoph Hellwig <hch@lst.de>
To: Kenta Akagi <kenta.akagi@linecorp.com>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
	Ibrahim Hashimov <security@auditcode.ai>,
	Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, gerencia@idkmanager.com,
	mlombard@arkamax.eu, stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] nvmet-tcp: fix stale comment on
 NVMET_TCP_MAXH2CDATA
Message-ID: <20261210145022.GA6507@lst.de>
References: <20261208164713.9536-1-kenta.akagi@linecorp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208164713.9536-1-kenta.akagi@linecorp.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_065026_453603_77350F9E 
X-CRM114-Status: UNSURE (   9.24  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>


