Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F3AA606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 08:56:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OgFfE6K7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Zy3gYWOJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=OgFfE6K7NR0hOBsT8hR+7HbUZV
	+uzAxvfJ8ZGgdTApzP87osETL9c0pr4A9rrasM5w+zugkfOtky0NIaJRrRcUCUTNt+lNHbv1cTxyD
	LKi3wnBOzDEH7BBcQrRW6KRR+LMkyufrLsUe7aU1iN60m3ZFBzWuLyVQilGOoISkSIa4W5YfmVk8M
	VhiBmL+LcdQytl//GCb/GSOBf1udczP18GQvHz1EtrbhQJO4518AWZ0irX7Eb8a2exJCgLOPu3fHt
	srQg6xVqNKfquwIfmwIjuoApyRypQGbz3wY1WY2UFY9CYuc1yFOyiRVQijLPGeKUhTuFcXl0TKrDf
	6mSe8XiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTlp-00000001hsJ-0Wft;
	Fri, 18 Dec 2026 08:56:57 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTlQ-00000001hpf-14dP
	for linux-nvme@bombadil.infradead.org;
	Fri, 18 Dec 2026 08:56:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=Zy3gYWOJ+cHKdR03lb0mqOL1MC
	qMYjEuWOD95GmFq9chD0qeyrFV9tS8g3k7t/+CdbNFUZoVjuY/wGpEylndehT5iZAd5nHMURArr2d
	AC/GNuY40aNnb0T0qenAJmN8iKd5zM94x/68b/1JkOyzKHOyU4IKNFLvutzHo01G4SnSDf7GKIgLW
	EQH/tN+/AYjro6VwqBt6okvOvhzgJLtKUR5mMBBXzSuozidXZ34c4MziUNZCZv79mfSukZI+xXn+4
	hAOI0KVGF9paKILBWHvtNx1d9F0AqzRvDtkEy2nO7Ci42iliJPn1NfQIk1iROUriv71aCRCkMO4Xb
	4ey93r0g==;
Received: from verein.lst.de ([213.95.11.211])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTlN-00000008MO8-1Vsi
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 08:56:31 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 7E2A968D4F; Fri, 18 Dec 2026 09:56:26 +0100 (CET)
Date: Fri, 18 Dec 2026 09:56:26 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvmet: pci-epf: complete commands on the SQ's bound CQ
Message-ID: <20261218085626.GD13020@lst.de>
References: <20261216151916.84147-1-bugs@stellman-greene.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216151916.84147-1-bugs@stellman-greene.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_085629_259229_F34A51AE 
X-CRM114-Status: UNSURE (   9.74  )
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
X-Spam-Status: No, score=-11.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

