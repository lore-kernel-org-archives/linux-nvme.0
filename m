Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2778C606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 17:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W88wm1Nw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQMayd6y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8Ku31SIzlmNjNmn73NQUWgjcPFvNdQgcI5irCDCpc1U=; b=W88wm1Nw0a7/9vam42av+rjLNy
	+OK7WcdtYPUuwNbJ/+nWS0IsXlTcWpgL13wlQWfvF37fnB7+qmiYMi8Kq21MFmcu6CUEJ8vtrQIJY
	0QhVAxYUpHibNRdqAnW8xOZD7H7+PoactOVcUxq4VMIIvXrIRKC8ec8txOkAzqMgKgeLhSeEePE+1
	SBoqJX/UmrdXnE2vZ0bab8NwO7lfENGpdLyaRvq+8rSa3oJcV1MbvyauzYnSKFqIcqXyiH6rc92SF
	IrbPgBeRogR5auP43IdrxI6XL7HJBq8uOvti+B3qZ9npBH+XVk8M1qndhrCKXia3UjInpYzIO9K8T
	N06Mse7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEzl-0000000HVb2-1QF7;
	Thu, 17 Dec 2026 17:10:21 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEzj-0000000HVau-0ztl
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 17:10:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9C45F4147D;
	Thu, 17 Dec 2026 17:10:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 357C41F000D9;
	Thu, 17 Dec 2026 17:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527418;
	bh=8Ku31SIzlmNjNmn73NQUWgjcPFvNdQgcI5irCDCpc1U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jQMayd6yaNbjZqy8kSHwW/oHi6cXOZ0iGc8EVEcoBeQR+tVHhM8y/xkC6hp+spJq3
	 O6uebEu7cHbMBmgsKIURd5xJBw2mCg4O4c0MlXpFxI5nA0SdVsPt941iq03+9Gfq2f
	 z2pXi/izIwLd/A8ZTGIj5jpv5YouelYWY652G4y7rw5TVrsH/EG5BTMbZy9iYxc03/
	 LaQedsiRVb1SYUqOvnHYBjaUY19AT2MDZsRNji4O4YVSDH6Ccz2nh4Fx7BtstkrB3x
	 RquCdRWRuiFU+akyb87S7fB4O7vlrQmt8XxHkmMkfbCLt9V0q+UDeWPoORCjioUlpB
	 lavzG+p22h/hw==
Date: Thu, 17 Dec 2026 10:10:16 -0700
From: Keith Busch <kbusch@kernel.org>
To: Guixin Liu <kanie@linux.alibaba.com>
Cc: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>, Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>, linux-nvme@lists.infradead.org
Subject: Re: [PATCH v4] nvmet: Synchronize the TLS key debugfs read with
 admin queue teardown
Message-ID: <ayQXeJZWBt4u8TXe@kbusch-mbp>
References: <20261215023339.1547944-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215023339.1547944-1-kanie@linux.alibaba.com>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 10:33:39AM +0800, Guixin Liu wrote:
> nvmet_ctrl_tls_key_show() dereferences ctrl->sqs[0] and its tls_key
> without any synchronization.  The admin queue may not be installed
> yet or be destroyed concurrently, and nvmet_sq_put_tls_key() can drop
> the key reference while a reader is looking at it, leading to NULL or
> use-after-free dereferences.
> 
> Take the admin queue's percpu reference for the duration of the read
> so the queue cannot be torn down, and use ctrl->lock to serialize with
> nvmet_sq_put_tls_key() so the key cannot be dropped mid-read.

Had to drop this one. It overlaps Bin Luo's 'nvmet: serialize ctrl->sqs
access to fix UAF in debugfs':

  https://lore.kernel.org/linux-nvme/20261210073533.497-1-luob87709@gmail.com/

Which is in a 7.5 staging tree pending a rebase from after the merge
window.

And the new lock in nvmet_sq_put_tls_key() you added dereferences a NULL
sq->ctrl when a TLS queue is released before Connect.

