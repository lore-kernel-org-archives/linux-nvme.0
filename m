Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB965606A325
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 06:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cpyefPp3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TZcRTqg2JQUDtHTvfJuqSNy3miTjYViHijPWkEKD+o4=; b=cpyefPp3cb64SUjZHFXejFACt3
	O29xXbSTi/OthBKw6w53go/F4PU2DLutU/f5Waz9HOmPhOUw6mo4itkLDUjQoxZUn89LDKCP59LFi
	fs9eC0drJt6RaVdsMZ0Q857rUdszj7Fq0KIgHrwxfL21P+rPLUoX2ChLOf+bIyBLD4V80mss6HCDK
	lZnFPr6TXUmu0RlhHpB9k8ybRTtXKpy7v9dwtlQaIY8g20L855o0i6KxLPsmeOiA7M/wcjgNY3zka
	YHl9EUvPjCVFs90BsKoloNiaUoEni0M0XAu5/RAdVkHjQzJD6ZrGHnKkNGsQi74cRMeZhv0IKjqah
	yU1RsSqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuPd-0000000HSoL-3Z06;
	Fri, 11 Dec 2026 06:47:25 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuPa-0000000HSn7-0Ygh
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 06:47:23 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id AE4F068BEB; Fri, 11 Dec 2026 07:47:15 +0100 (CET)
Date: Fri, 11 Dec 2026 07:47:15 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Sagi Grimberg <sagi@grimberg.me>,
	Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org,
	David Hildenbrand <david@kernel.org>, Josef Bacik <josef@bacik.io>,
	Hannes Reinecke <hare@kernel.org>, linux-kernel@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org
Subject: Re: [PATCH 1/3] nvme-tcp: copy data if splicing it fails
Message-ID: <20261211064715.GC26950@lst.de>
References: <20261210192717.31744-1-mason@kernel.org> <20261210192717.31744-2-mason@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210192717.31744-2-mason@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_224722_323081_C730E5AC 
X-CRM114-Status: GOOD (  18.83  )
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

On Thu, Dec 10, 2026 at 02:43:02PM -0500, Chris Mason wrote:
> nvme-tcp corrupts data on disk when writing a page that has reached the
> folio refcount limit.
> 
> TCP refuses to splice such a page, so nvme-tcp sends the PDU header but
> not the data:
> 
>     nvme_tcp_try_send()
>       nvme_tcp_try_send_cmd_pdu()   /* sends the header */
>       nvme_tcp_try_send_data()
>         tcp_sendmsg()
>           skb_splice_from_iter()    /* -EFAULT */
>       nvme_tcp_fail_request()
> 

>  		bvec_set_page(&bvec, page, len, offset);
>  		iov_iter_bvec(&msg.msg_iter, ITER_SOURCE, &bvec, 1, len);
>  		ret = sock_sendmsg(queue->sock, &msg);
> +		if (unlikely(ret == -EFAULT && !copy)) {
> +			/* TCP can't take a page reference, so copy the data */
> +			copy = true;
> +			continue;

Meh.  We really need to fix this shit in the networking core.

The callers literatelly do not give a f**k if the underlying code does
zero copy or not.  We just need a notification through say
kiocb->ki_complete when it's done.  This whole mess of networking core
randomly refusing operations for no good reason just creates masses of
boilerplate code and bugs in the callers.

I guess until we get this sorted we'll have to live with a fix like
yours, but this really sucks and probably shows up in tons of other
callers as well.


Reviewed-by: Christoph Hellwig <hch@lst.de>

