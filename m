Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F028606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 06:48:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QCYKQuSg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vaEjE38GtMZPpgu6VEC1S/awC+he/y2Eq1wCPPvqnbk=; b=QCYKQuSgzgElgIXbhgs6bbUOCz
	WsapWpMs/Zc9P8JwxcxK4eXorF72WlyCf2eWsVil3ruD4n2xvTB2oRg4qQTylZjR5kxzLKIEFO3r8
	PRnFmVFrs3Bs2pn5vYh7f46wfVoRJrJyLOGDLUAcNbLgLo/JBRLrLIRSRzCYk2/tPm2bwAmtZWriL
	cgLDT4FIpJHF2s4h6wWafTP5vitKl8v1RHOmhsUIylJEC+gUvpOlgyDVaRgdt+B302u4I049llteX
	zJfgtvy5Q/xXW+pi7AR+ExssvCkhYiae1sEwQPUoLYh/f8DSvmDtJT4WC6ibb7ePcdsrH7UZ9L+IC
	ptvfH8HQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuQr-0000000HT2t-0W9G;
	Fri, 11 Dec 2026 06:48:41 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuQo-0000000HT1z-2x2D
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 06:48:39 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 4BD3568BEB; Fri, 11 Dec 2026 07:48:35 +0100 (CET)
Date: Fri, 11 Dec 2026 07:48:35 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Sagi Grimberg <sagi@grimberg.me>,
	Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org,
	David Hildenbrand <david@kernel.org>, Josef Bacik <josef@bacik.io>,
	Hannes Reinecke <hare@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] nvme-tcp: don't splice the header of a PDU with
 data
Message-ID: <20261211064835.GD26950@lst.de>
References: <20261210192717.31744-1-mason@kernel.org> <20261210192717.31744-3-mason@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210192717.31744-3-mason@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_224838_897369_916D6824 
X-CRM114-Status: GOOD (  16.65  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 02:43:05PM -0500, Chris Mason wrote:
> nvme-tcp sends a corrupted PDU header if sending the PDU's data fails.
> 
> The header is spliced, so TCP sends it straight from req->pdu. But if
> sending the data fails, the request gets reused, which overwrites the
> header before TCP has sent it:
> 
>     nvme_tcp_try_send()             /* 8 KB write */
>       nvme_tcp_try_send_cmd_pdu()   /* TCP references req->pdu */
>       nvme_tcp_try_send_data()      /* fails after 4 KB */
>       nvme_tcp_fail_request()
>     nvme_tcp_queue_rq()             /* reuses the request for a read */
>       nvme_tcp_setup_cmd_pdu()      /* overwrites req->pdu */
> 
> The controller then parses the write's data as PDUs.
> 
> The fix used here is to let TCP copy the header if data follows it.

Wouldn't the proper fix by to uncork the tcp send queue on a failure?
Not really sure what the right API is for that, unfortunately.


