Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A51A3606A32D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 09:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QDTpCtWb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UUhyYpeH6aTNdB1HUXh+IBOZUFmCme8drhW7+2RAPqs=; b=QDTpCtWbAUv0AcjyGTyVyQaoxU
	zqwE34cxrx4Va4coz3j69J7i1eLJovGCxCcsuvIAi3v6VRkA/27zzZbLspysfrghh1jLA+ZWpw1rL
	R8vws3fdKSBYJXh6EOhGKC6seAG+ED9SUTNrAHzd7qHEh4kmqYgHQQtzH0ZIzZMBim0Im8bnIQmu+
	JrJFgc9q9tqUfqnTLoIZhycwOrB73wa1MU3NRQHaieQmT+ZnFQ1zD59CnX4lxqd8pyil2a53aWzzZ
	/IhHEa9Sh1J3VZv4553q+Hreu+OGtEh/PHnHVB0JKGFRivj2UCoWC4D091oAbMRFxE53zGj1Rt7HE
	bCYyEp1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xareM-00000008dII-1wFW;
	Tue, 08 Dec 2026 09:38:18 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xareG-00000008dH0-1WQn
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 09:38:17 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 179D068D05; Tue,  8 Dec 2026 10:38:09 +0100 (CET)
Date: Tue, 8 Dec 2026 10:38:08 +0100
From: Christoph Hellwig <hch@lst.de>
To: Lee Jones <lee@kernel.org>
Cc: Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart2021@gmail.com>,
	Johannes Thumshirn <jthumshirn@suse.de>,
	Jay Freyensee <james_p_freyensee@linux.intel.com>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 04/10] nvmet-fc: Fix use-after-free in
 nvmet_fc_delete_ctrl()
Message-ID: <20261208093808.GC2592@lst.de>
References: <20261207145416.3697979-1-lee@kernel.org> <20261207145416.3697979-5-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207145416.3697979-5-lee@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_013813_995684_61D61ED2 
X-CRM114-Status: UNSURE (   7.98  )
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

Look good:

Reviewed-by: Christoph Hellwig <hch@lst.de>


