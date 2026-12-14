Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B307606A327
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 06:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FkYdou2/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eeI4fqS7gwdv+UkdPhau5XR21hHjydbCXonACRXPhwk=; b=FkYdou2/3uJpuhcFTP6poQ4RIy
	VML7AAQOOLObNPdg4b48ErhM5Cr5ZhGhtEntT/dz+243YPYkEFQbnPvN810HBX1m22ID4T+fgLflp
	+pC0UqT+DYu7mpeJ4vHb09hqW0ejeuQz6wc8O00smUCY1gX/+TTy1jDG+fXzP+a+nTF7qDZSOkq/c
	blunqs2ytxgojjphHRzOl9CYgd7wEEu+YP+lmLDHGAAK8+Kua4DDrHLky3Lx8FzOV28Y83srWg+VQ
	MkPLZr+KdHsh30P4pEGWlplUb7WAeryYLL4aNsL94ZkIBxPmK5uNugD2lgOnUQdv4d/vsh/kKCQM4
	xebFWhOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczn6-00000006MlA-3nmO;
	Mon, 14 Dec 2026 06:44:08 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczn4-00000006MkV-3lrS
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 06:44:08 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 3469F68BEB; Mon, 14 Dec 2026 07:44:02 +0100 (CET)
Date: Mon, 14 Dec 2026 07:44:02 +0100
From: Christoph Hellwig <hch@lst.de>
To: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Cc: kbusch@kernel.org, hch@lst.de, sagi@grimberg.me,
	linux-nvme@lists.infradead.org, axboe@kernel.dk,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v13] nvme-tcp: stop a queue that never went live
Message-ID: <20261214064402.GA7523@lst.de>
References: <20261212145611.420840-1-yhlee@isslab.korea.ac.kr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212145611.420840-1-yhlee@isslab.korea.ac.kr>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_224407_231108_85FAE507 
X-CRM114-Status: UNSURE (   9.81  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The change looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

We probably want to cut the commit log to be more useful, though
and it would be great it you could start writing your commit logs
in a more coarse style.


