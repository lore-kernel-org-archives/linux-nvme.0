Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A2CB606A325
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 21:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QE0NOxMY;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vp8sB77m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lACp9EnxuJSS4LpCp5NQVS0hxXEh6GFRAjqYopf7G30=; b=QE0NOxMYbVTuR4
	SUNC0YYc/X64393iQh5RCxISSQVenSASvyf2j0xX0Ik2rYELD1a3uEwOz11pCFxSqNPMi8gsr1ZLB
	UMBTLEuM661bKdTzbfUCv5mczQLoKRrNHByPUKuk8Dry0aiOpckNeRU9pOFQeicHk6xvNuXX+zCTr
	VjspX3UiYa+YoNngmppiBI6smCr9P3ZwqW1gQkOBb714+XtQ9QcXetWWe8lS65JXY+z4XFRXSP1LC
	Z82pb+21ZwcDMKe5fFi1ozLroa5qtc9tm/uT/NLYJWNw03fobnnz9sj4LZ76tmVtYNzOnGxGtv2ft
	N06bCxrl5HRoLqqu5Xgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY99q-00000005u8N-3KY1;
	Mon, 30 Nov 2026 21:43:34 +0000
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY99n-00000005u7V-1p3X
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 21:43:33 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso5778650a91.3
        for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 13:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796075010; x=1796679810; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lACp9EnxuJSS4LpCp5NQVS0hxXEh6GFRAjqYopf7G30=;
        b=vp8sB77mJ2KlrUEVYqEl2SmjiNGHjnBo1pXYHdEdCop6c51kUSw78dAWM+VN23WbWP
         4SFt4fDUkQy6veLxniysluwThhgIyBa4AwRSnkaJbLCOqJbvx7MmM2+wtVSJkp0qfBDw
         T70gAYrO+TG0IAfeiZ9LT3oeczRLXdrU4CiNP0/C1ISxtTyERYt3PzPwyzp65M1H3eED
         oIm8pa0M2I2uW9SS7yxlMMxMZYXEtR/jXXYtIbfS+fYHlBOqpfkAWwbfy2Zk4brWVG/I
         Ag5CDMyeHhu863Y+O1hgP67D+tn5fPdY0WjS1DfltdNO7saVfuWrkak1oKrxya7dc1fN
         +zKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075010; x=1796679810;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lACp9EnxuJSS4LpCp5NQVS0hxXEh6GFRAjqYopf7G30=;
        b=UugUbJfXvBbMCjuga/N2kqKtC5pIom92ceoUjuhFWPD1JNQgv8i5Q8+26sASuE0pa5
         NMs6CCRWB1Ew3Nyu2yYiIEWJMNyrcTlHG0YyQCkjsY4I14r/9c7VNBr9FQ5+fQCFMIQm
         6MZd5Bwjq9S8oDmKCqQAhAGBh0KIl0SF4dO+KJstXQhQH+iDXn2a9JplquR+sDAiHCyI
         zsWcnZU/XDGiqpnd4T6KCx/lPI31dELmwMJLJ5k3TvWbJzEtJQ8kf7cwyH4hKALrukBG
         3jhKkejlCpCHsTzEHjYeMEHfGKqpM6XWreoJpdt85ufquBD3SjQQRNN2y4388FhAqGxn
         Pl0g==
X-Forwarded-Encrypted: i=1; AL+hErHAqnHXFw2WK6rDFMF2EMhkpqNelRTGlMUCtq1hEIhNUfjpfahFiRL0ntczjc1RBBbBfQ1g3Qgr3oGH@lists.infradead.org
X-Gm-Message-State: APuU4Z/sqeSGZjEDOy25i3bve49QQL82a0rtaC5CA4VvR+75tStCkjcQ
	W1UIoiy0BU4rzu+fPj3FozP4x7NCfkx+s2fA5827ldk2PrPWUptKkxV7+LVLaYKLXrk=
X-Gm-Gg: AZFdTZd6cyEM8LodA1Wl84SpwvfErqyS8wyfOyp/+AeMBbfswfP45bD/Po1o2jyx3TJ
	HeIftTnn4bWUEmh8VH6mvpCtwodcnjzNZ/5OYZGp4nMwm+QaChC/9OBfGrXQNjtFb23CLEJeaa+
	9p2YVdhWm03J0rS6XSzuW1J8Y8BDHH1zxHWXlX4zaqTmB0EuDYBvufVZfdsnLEhw9OxONEtDb+n
	gvQFGG/H2PT101qNWpgXpM9l42KB3fOt/y4a8Y9XJ1QivTVXSMA2d0DBoPVliZtq/Ii+M9Rer8l
	tHXdIbNXHzGlqj+N68oCDt+7IkuM7XdsJKMVrg9sZH17M248LPd0dHNvPPpZHQ/k132aG2OBF9I
	RqUMae6cdt9XddIkufqJ2o3OFCUZzbrRqYyLQ3fpCB5TQHBsNwkMihT6/VXXvidWZksnNUmYsAa
	Vvfoq0cPitG5lymkTgH0auMUkCBkyqWDS4uo2GdqL1zFgvQuTISk3WdxVs+hMiW2KGiue354ZVl
	OVd32/wdC1aEUF4FGLo6KL0cTKmnzT+Nj8C6pAZStkxCuPZwG66Ft9ywyGVKWhb1HIp4zWZ4mM7
	ZoEsDuDuAXP4B5Fu+o9wkT2YxtPilRGSo9wVMTE0qhkrPzjenSm0+4PW4xifddiD22WtG6fYxmY
	CXhYzraEti46AbzMx3s3y5F+58H0jIwdiyA61DNTrSV7Bo2FA
X-Received: by 2002:a17:90b:3890:b0:3aa:548f:eb77 with SMTP id 98e67ed59e1d1-3b41c97deecmr35812359a91.56.1796075010048;
        Mon, 30 Nov 2026 13:43:30 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm57005095a91.16.2026.11.30.13.43.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:43:29 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Keith Busch <kbusch@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>
Cc: Ming Lei <ming.lei@redhat.com>, Surabhi Gogte <sgogte@purestorage.com>, 
 Hannes Reinecke <hare@kernel.org>, Nilay Shroff <nilay@linux.ibm.com>, 
 Frederic Weisbecker <frederic@kernel.org>, 
 Aaron Tomlin <atomlin@atomlin.com>, Maurizio Lombardi <mlombard@redhat.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 linux-block@vger.kernel.org, linux-nvme@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261103-nvme-fabrics-isolcpu-v2-1-95ec70d58254@suse.de>
References: <20261103-nvme-fabrics-isolcpu-v2-1-95ec70d58254@suse.de>
Subject: Re: [PATCH v2] blk-mq: use a housekeeping CPU for passthrough
 requests on isolated hctxs
Message-Id: <179607500864.43895.235459508957592030.b4-ty@b4>
Date: Mon, 30 Nov 2026 14:43:28 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_134331_479983_3206D276 
X-CRM114-Status: UNSURE (   9.90  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 03 Nov 2026 15:57:22 +0100, Daniel Wagner wrote:
> blk_mq_alloc_request_hctx uses the first online CPU in hctx->cpumask to
> select the software context for a request.
> 
> Since commit a46c27026da1 ("blk-mq: don't schedule block kworker on
> isolated CPUs"), hctx->cpumask excludes isolated CPUs. If a hardware
> context is mapped only to isolated CPUs, the mask is empty and
> blk_mq_alloc_request_hctx fails with -EXDEV.
> 
> [...]

Applied, thanks!

[1/1] blk-mq: use a housekeeping CPU for passthrough requests on isolated hctxs
      commit: 38f76ad44f86d3d70262ebb2777eac459808638b

Best regards,
-- 
Jens Axboe




