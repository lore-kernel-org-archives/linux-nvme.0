Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B23A2606A31A
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 20:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LPrbGmAt;
	dkim=pass (2048-bit key) header.d=arkamax.eu header.i=@arkamax.eu header.a=rsa-sha256 header.s=mail1 header.b=LULUzh7T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zIV25w+w90+GCaPlEPWU0luxAg6FSrk7JrogvL28Amw=; b=LPrbGmAtZ1l3Az
	+YQUgW9QgkXci9bX/gPI4/cpreaWW6Y5tJnkyApfWf6mOttDmUX4ARi65t8JVtCWk5ekSnLXJyCfa
	U8Jc8LGyOTryY74MrlmkvXlhpn27kC7AHzP+H/D5hrTZc3x9vBHi1sIopRwAVfWT07C2DQnPjfOdj
	U5VZgVnTmTY6kOjVFxExasgE8N+r/6ve4F225i61RamZs7QuLmYRrAaEWvKV6Yiy7b6anEkDaWB7L
	eLUmql1mPiwxr/iyIzuvIxJEh61c2YbzudTnZL782qZ4xktIuCKQQpmX+QSwhP7kly0jAc3ZUIQ+f
	PvNkXO0yE21mHwLVuPUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY7rB-00000005nRf-03Xr;
	Mon, 30 Nov 2026 20:20:13 +0000
Received: from 128-116-240-228.dyn.eolo.it ([128.116.240.228] helo=arkamax.eu)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY7r5-00000005nQu-49OD
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 20:20:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; s=mail1; bh=zIV25w+w90+GCa
	PlEPWU0luxAg6FSrk7JrogvL28Amw=; h=in-reply-to:references:to:from:
	subject:cc:date; d=arkamax.eu; b=LULUzh7Tptq1SVE2Z1qXc9QyUVHt4ULrlEQiI
	y318WvoeiYR6kzltczEDCHrSMeEpHxj3D5gKDmgzY3kT/zFjvw3i5bVBU/XAD2w0mHKToe
	+j10XVfhfzNjDRDw5MKxzdvqbmtzLlkaveYMeA8MBDqfacCm+EeaZj/d2m7g5nknd+/gyC
	cW303MVpfpcrEVnyrr8VKWxqIDtO1q+OZzbLaf7InJwnjRfm8XS03VBFP4z3E5WfTyoEAi
	GXzuRs3X376P6BywawPo0qt/WRy61SVfKpl/el3IJgBcEMTM6uSVH0CO7BExdSi8FdgtPX
	8A0LfodooyobcefhwtpfVcpeg==
Received: from localhost (128-116-240-228.dyn.eolo.it [128.116.240.228])
	by arkamax.eu (OpenSMTPD) with ESMTPSA id 283373f1 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 30 Nov 2026 21:20:01 +0100 (CET)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 21:20:00 +0100
Message-Id: <DN8TOFOLBW82.259HLJERIO93K@arkamax.eu>
Cc: "Ming Lei" <ming.lei@redhat.com>, "Surabhi Gogte"
 <sgogte@purestorage.com>, "Hannes Reinecke" <hare@kernel.org>, "Nilay
 Shroff" <nilay@linux.ibm.com>, "Frederic Weisbecker" <frederic@kernel.org>,
 "Aaron Tomlin" <atomlin@atomlin.com>, "Maurizio Lombardi"
 <mlombard@redhat.com>, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>,
 <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] blk-mq: use a housekeeping CPU for passthrough
 requests on isolated hctxs
From: "Maurizio Lombardi" <mlombard@arkamax.eu>
To: "Maurizio Lombardi" <mlombard@arkamax.eu>, "Daniel Wagner"
 <dwagner@suse.de>, "Keith Busch" <kbusch@kernel.org>, "Jens Axboe"
 <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg"
 <sagi@grimberg.me>
X-Mailer: aerc 0.22.0
References: <20261103-nvme-fabrics-isolcpu-v2-1-95ec70d58254@suse.de>
 <a979c78b-40f9-4777-b76f-fb257120a93c@flourine.local>
 <DMZZ2434KSYI.25CV1W4LPLQ6@arkamax.eu>
In-Reply-To: <DMZZ2434KSYI.25CV1W4LPLQ6@arkamax.eu>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_122008_680617_22412658 
X-CRM114-Status: UNSURE (   5.67  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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

On Fri Nov 20, 2026 at 11:38 AM CET, Maurizio Lombardi wrote:
> On Thu Nov 12, 2026 at 10:09 AM CET, Daniel Wagner wrote:
>>
>> Keith, Jens: any chance to get this one picked up?
>
> Hello, gentle ping: any reason why this has not been picked up yet?

Keith? Could you pick up this patch please?

Maurizio

