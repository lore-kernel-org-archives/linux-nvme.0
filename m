Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67AA8606A32D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 09:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iy/3Is4a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qO1O4iN8KYy+COAk/1NhBXSiW4LRsInoNBnbcNuKJgs=; b=iy/3Is4akenBQak6NS0v5qK9D/
	3Waez4vo/+e+LxD7YWnX2uw8HVfaulRHRdIYmhQfS3Bc2u3CBZ/Noh9EwQ4sXZha1MkGZXa007+Mc
	D9NEbY+zyPw0qZKQowGmEHuy8Mt/Xxo+CkV+phjA01sQufpUxzHpBFbxxDNYPKelO1QA9mSOw8pWQ
	KbO4LQjCWThadIDFdCtnUFuSlEim/A9s63vBPZeAh6ptaNFZ9EM/7FoUq2AEvIeQ7JpUSBcO8aryG
	RM/mUIe14ps6KzTf+6eY9COp9GU1r999BZRdV3UYWovp9ZCY9BS4SnqLl0i0Rn+xCm+4rGZ+Cj6rr
	DFOjzLGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarRo-00000008c5u-2ren;
	Tue, 08 Dec 2026 09:25:20 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarRm-00000008c51-1c0y
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 09:25:19 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id D302B68CFE; Tue,  8 Dec 2026 10:25:13 +0100 (CET)
Date: Tue, 8 Dec 2026 10:25:13 +0100
From: Christoph Hellwig <hch@lst.de>
To: mostafa.amin@windriver.com
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Armen Baloyan <armenx.baloyan@intel.com>,
	Ming Lin <ming.l@ssi.samsung.com>,
	Jay Freyensee <james.p.freyensee@intel.com>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	syzbot+2398b0f6924a70b7de12@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH] nvme-fabrics: drop nvmf_dev_mutex in nvmf_dev_show()
 to avoid deadlock
Message-ID: <20261208092513.GA2267@lst.de>
References: <20261206-fix-krn-2026-0010-v1-1-2b3188ac1d78@windriver.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206-fix-krn-2026-0010-v1-1-2b3188ac1d78@windriver.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_012518_590315_9B59F14B 
X-CRM114-Status: GOOD (  13.85  )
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

On Sun, Dec 06, 2026 at 10:08:17PM -0500, Mostafa Amin via B4 Relay wrote:
> From: Mostafa Amin <mostafa.amin@windriver.com>
> 
> syzbot reported a circular locking dependency involving nvmf_dev_mutex,
> sockfs inode_lock, generic netlink cb_lock, IMA iint->mutex, and
> seq_file->lock (&p->lock):

Yikes.   iint->mutex is such a pain.

> 
>   CPU0 (write /dev/nvme-fabrics)    CPU1 (read /dev/nvme-fabrics + IMA)
>   ------------------------------    -----------------------------------
>   nvmf_dev_write()                  seq_read_iter()
>     mutex_lock(&nvmf_dev_mutex)       mutex_lock(&p->lock)
>     nvmf_create_ctrl()                nvmf_dev_show()
>       nvme_tcp_create_ctrl()            mutex_lock(&nvmf_dev_mutex)
>         nvme_tcp_alloc_queue()
>           __fput_sync(sock->file)   /* coupled via IMA FILE_CHECK:
>             __sock_release()         *   sockfs inode_lock -> cb_lock
>               inode_lock(inode)      *   -> iint->mutex -> &p->lock
>                                      */
> 
> Because seq_open() shares a single lockdep class (&p->lock) across
> seq_file instances, acquiring nvmf_dev_mutex inside nvmf_dev_show()
> orders nvmf_dev_mutex below seq_file->lock and every lock that reads a
> seq_file (such as IMA measuring a sysfs or tracefs file during firmware
> loading), while nvmf_dev_write() holds nvmf_dev_mutex across
> nvmf_create_ctrl() (which creates and tears down transport sockets,
> sysfs attributes, and queues). Holding nvmf_dev_mutex in nvmf_dev_show()
> also stalls readers of /dev/nvme-fabrics behind unrelated slow or
> timing-out connect attempts.

Honestly, I think the proper fix here in IMA.  int->mutex shows up
everywhere, and they really need to stop forcing otherwise unrealistic
cycle breaking on everyone.


