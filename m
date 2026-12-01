Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC3F606A320
	for <linux-nvme@archiver.kernel.org>; Tue,  1 Dec 2026 02:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fip2agwY;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=EqpmgqCk;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=lWY4tPqK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ET00IhQp6QfakpSL42dbeEWCemC7eb02PXn5oRrYFoo=; b=fip2agwYLbZnLaMSE4gjnKMibs
	oP2bgKLUcXauq6liHXRC0YaRXYKMQjOdYHjfflZrhdMslkks0j1zSg2DVb8JR18X+wr71lin93wNI
	jrNYstAWbPOk/M+lSMr3HLqDrXHmDU6Pky0NPQGmb669ZFKG+OLE3aFTrsimalfzt5ME+lpRjMzqt
	ZBr51JvL83sum4r8JUFyWT8rrKnYkAiC2WSH7ac8ys2vf7C+vo+wXdZ2oV7uLixkr9fqznOmCqfjW
	XoTdlVSnc2xTVzJwLXQYRyNVKw3YIZ9tC5KQpIJZiYDcrPzsUwnwnxb+ph9FUtxXWBPAtGUDrXUxG
	TJuyWshQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDR9-00000006J10-2SO6;
	Tue, 01 Dec 2026 02:17:43 +0000
Received: from sendmail.purelymail.com ([34.202.193.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDR6-00000006J0c-485F
	for linux-nvme@lists.infradead.org;
	Tue, 01 Dec 2026 02:17:42 +0000
DKIM-Signature: a=rsa-sha256; b=EqpmgqCkMwyn1zW9/5aNq3V+LdloBrqAuJx8kKEdzht8N3WLV5E9RwCuF5W3PChmk0JR9p4UZO8zDsyA/cvjHxwCx1jbEiDO+DJY64us29FbevjHaV+K5PwZBWXF1I2isKC6AOiovBNsgNCRXVikY5EQhiR2NiCpsZcz2EO63mB5oe0UqDSVZKtcJz1vhys5Z49H3EZSoIwBeYunARu1AvjA+HPP0NX/Tsq/z172BYUwjcprsejHbpNa8Jy1jlSz2kb99BWU3ukP8NNtpl+p9l3BYBOx8L4DXcZzquDZI+gtT/6SkeML0uZFS1CEMpNcYZL8CoMi1lmk2KVfq/ofpQ==; s=purelymail3; d=atomlin.com; v=1; bh=LWD8y2RkWnuubZZobwlINvABpshPDOMbafly6OtXl5s=; h=Received:Date:From:To:Subject:Message-ID;
DKIM-Signature: a=rsa-sha256; b=lWY4tPqKWJLFSNhzo8M1RKXB1nXH6hb17dENEfc+6d+9k5v71TnOGPtOp7gRVjdXOn5pqUIrvUggQQnS/DXY2mVJU8RQmRgLGpJyxnEVIK7E/xRCignauUxYHgGCRbuJ6HoPrvO3CctkypsKhqxSz0U+LmWRl21xB8nvibvnPQ9aC3wEJikCGazI13GnGRr5Fvca/KrHH2dqD/gPPdUwjpNS/TNuQN1t8vZ18F89TZMxrSlof2ATjTJ5oPncAYfM1sinw50bADtXF9PoEE3WCsrusvxz0r3RABjPl+oFs+lD2xeK06MjJg8KCt3c7Oy0mK7/VNk4AII8qtCV9443Dw==; s=purelymail3; d=purelymail.com; v=1; bh=LWD8y2RkWnuubZZobwlINvABpshPDOMbafly6OtXl5s=; h=Feedback-ID:Received:Date:From:To:Subject:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: linux-nvme@lists.infradead.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -453422895;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 01 Dec 2026 02:17:08 +0000 (UTC)
Date: Mon, 30 Nov 2026 21:17:07 -0500
From: Aaron Tomlin <atomlin@atomlin.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Keith Busch <kbusch@kernel.org>, Christoph Hellwig <hch@lst.de>, 
	Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>, Ming Lei <ming.lei@redhat.com>, 
	Surabhi Gogte <sgogte@purestorage.com>, Hannes Reinecke <hare@kernel.org>, 
	Nilay Shroff <nilay@linux.ibm.com>, Frederic Weisbecker <frederic@kernel.org>, 
	Maurizio Lombardi <mlombard@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	linux-block@vger.kernel.org, linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] blk-mq: use a housekeeping CPU for passthrough
 requests on isolated hctxs
Message-ID: <4obmsm5k2xd6sa2el5fkr5y67j4txi2wevcmwq3rb5uih6a2bl@a4i5bekpqrv5>
References: <20261103-nvme-fabrics-isolcpu-v2-1-95ec70d58254@suse.de>
 <179607500864.43895.235459508957592030.b4-ty@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179607500864.43895.235459508957592030.b4-ty@b4>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_181741_106316_3553597F 
X-CRM114-Status: GOOD (  12.61  )
X-Spam-Score: -2.1 (--)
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 02:43:28PM -0700, Jens Axboe wrote:
> 
> On Tue, 03 Nov 2026 15:57:22 +0100, Daniel Wagner wrote:
> > blk_mq_alloc_request_hctx uses the first online CPU in hctx->cpumask to
> > select the software context for a request.
> > 
> > Since commit a46c27026da1 ("blk-mq: don't schedule block kworker on
> > isolated CPUs"), hctx->cpumask excludes isolated CPUs. If a hardware
> > context is mapped only to isolated CPUs, the mask is empty and
> > blk_mq_alloc_request_hctx fails with -EXDEV.
> > 
> > [...]
> 
> Applied, thanks!
> 
> [1/1] blk-mq: use a housekeeping CPU for passthrough requests on isolated hctxs
>       commit: 38f76ad44f86d3d70262ebb2777eac459808638b

Thank you Jens!

Kind regards,
-- 
Aaron Tomlin

