Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8FE6606A33A
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 15:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hQyiinQP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t+orAACW9AP1PKi0g3YVtedtf2uCbKgUhU9DHIdHxjU=; b=hQyiinQPkcSisaCj2qU/hKUg0z
	iwUO/yDeeIvYv/VDrVCw/7plmAlVg/yUxOXDZ+lrzTnEd327sAVo9oGSf8Vgm8PeIGYc+kAENjNfM
	pfCwpa3Ra/IMkhAUCl1q3UjUV/f15x+hhZUTVFjRzUe6u+5OzWNC36Es/PSObsGd7tUHR1DMWzTSM
	Xvqej3Af2KbZIU4z+4Jii96m3i7vew97IrYAnDLJFaOuhZt/CpDGVka4VuU0mTKUkI9r5C5Kzlari
	HHhSJ1ItF3k5c8MlHrM++2aX1fJe+iL1skI35gy6gk2P8LnDchmAlA7aRgYG2gUTcsIQ09TGC1Pq9
	yI1YfmbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfdu-0000000Ffcv-43RP;
	Thu, 10 Dec 2026 15:01:10 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfdr-0000000FfaL-0SeA
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 15:01:09 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 3666A68D0E; Thu, 10 Dec 2026 16:01:02 +0100 (CET)
Date: Thu, 10 Dec 2026 16:01:01 +0100
From: Christoph Hellwig <hch@lst.de>
To: Keith Busch <kbusch@meta.com>
Cc: linux-nvme@lists.infradead.org, paul.ely@broadcom.com,
	nareshgottumukkala83@gmail.com, hch@lst.de,
	Keith Busch <kbusch@kernel.org>
Subject: Re: [PATCH] MAINTAINERS: remove bounced email from nvme-fc
Message-ID: <20261210150101.GA7297@lst.de>
References: <20261209192927.3530591-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209192927.3530591-1-kbusch@meta.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_070107_880259_419103C1 
X-CRM114-Status: GOOD (  10.20  )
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

On Wed, Dec 09, 2026 at 11:29:27AM -0800, Keith Busch wrote:
> From: Keith Busch <kbusch@kernel.org>
> 
> The email address is bouncing. Remove the entry from the NVMe FC
> transport entry.

Yeah,

Reviewed-by: Christoph Hellwig <hch@lst.de>


