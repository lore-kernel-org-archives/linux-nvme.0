Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73AFA606A337
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 00:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GoSpLU8T;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=MK6n2niq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DeFHlu8bFneJPuBuI33NjBpv1bEohlOLJUCDKPS9jWQ=; b=GoSpLU8T6QIqH9
	loSzCh5B6845ttmV8aA33L9SNYmNwQMHkXntZS2OccEL7nxGgwFgDCVkOh6LL9wywaxfdX+rdpdeC
	2lbW/1nE0bTUYghx7y4nBE34Eyj1hZIj6I83xweOwa2WnTCFEL8ollEN6GB2R5tGMzDzr9Y/lF+mc
	w4StJ/nlsLkobkyp+424SFH/2R5xENdMV7uCiTEJ4/Ov3GfujHz7RN1WtrH39SUJtaCC1/H6IdABI
	/tgsYlPiNtlUaPUjPm/3nGVWJkI8SAih/QZM3/r2Rk377y/6ag2oNmobu9iYqIFsxHmQzEPtz/ELu
	T0j863xydqqISey7KEJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZH3v-0000000GFvl-1Iqy;
	Fri, 04 Dec 2026 00:22:07 +0000
Received: from 013.lax.mailroute.net ([199.89.1.16])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZH3p-0000000GFv1-1MWY
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 00:22:02 +0000
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jgXHP0719zlfvq6;
	Fri,  4 Dec 2026 00:21:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796343707; x=1798935708; bh=DeFHlu8bFneJPuBuI33NjBpv
	1bEohlOLJUCDKPS9jWQ=; b=MK6n2niqCk4u7Ibg+sS6JzDTvVvqw6bHVsvg9Bee
	zdP8fVfK0/TammDDnqVikGlLKuAWjjtzn9tD+OzlEIMeIfkrf99kaYi9vkprsA2t
	2ITkhFZ849EBvdM+De0CAYdwy+065dBzGyBp53oeWxbs2Aka6TcSUV7z1MoT85SJ
	z2ulpAeL8RwqpC5OydncsN991eFQvBiJ5910kO1Dd8nm/uNJ7eKan9nYlY+wqdWQ
	p4VWvtz1RpQ0ew9D0qZeskx1OgynsNlpwlqvZnJastRviiFHuRjL5TK3RQPhDtZL
	uageH9pSag84Mux0cTsMEBQCv1Q+33sIRgNmJg1bPGuJmQ==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id JAENSycuGiLt; Fri,  4 Dec 2026 00:21:47 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jgXHH3h3nzlfvq4;
	Fri,  4 Dec 2026 00:21:47 +0000 (UTC)
Message-ID: <a59d25c7-a9a9-4dc0-9d47-303a2e366207@acm.org>
Date: Thu, 3 Dec 2026 16:21:47 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 01/22] nvmet: add context annotation for nvmet_ns::bdev
To: Nilay Shroff <nilay@linux.ibm.com>, kbusch@kernel.org, hch@lst.de,
 sagi@grimberg.me, axboe@kernel.dk, chaitanyak@nvidia.com
Cc: gjoyce@linux.ibm.com, elver@google.com, linux-nvme@lists.infradead.org
References: <20261118073505.288910-1-nilay@linux.ibm.com>
 <20261118073505.288910-2-nilay@linux.ibm.com>
 <23016086-7d09-4a42-94d4-3270caee36e8@acm.org>
 <5c756c41-9db2-4c30-90f9-1e170621d552@linux.ibm.com>
 <acebc852-60f7-4479-b53d-139015d3f722@linux.ibm.com>
 <68b7b365-0e6e-4cbd-bdad-38981c664bdc@linux.ibm.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <68b7b365-0e6e-4cbd-bdad-38981c664bdc@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_162201_394870_E2DA61DC 
X-CRM114-Status: GOOD (  13.19  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 9:40 AM, Nilay Shroff wrote:
> On 11/23/26 2:25 PM, Nilay Shroff wrote:
 > > [ ... ]
> Do you have any feedback for using token_context_lock() as I have
> outlined in this thread?
Hi Nilay,

 >> static inline void nvmet_subsys_lock(struct nvmet_subsys *subsys)
 >> 	__acquires(&subsys->lock)
 >> 	__acquires(nvmet_ns_ref)
 >> {
 >> 	mutex_lock(&subsys->lock);
 >> 	__acquire(nvmet_ns_ref);
 >> }

Holding subsys->lock does not guarantee exclusive ownership of
nvmet_ns_ref (i.e. that no namespace references are held). Several
control paths acquire subsys->lock while namespaces are enabled and
have live I/O references, e.g. nvmet_ns_disable() before
percpu_ref_kill() / wait_for_completion(), nvmet_get_smart_log_all(),
nvmet_alloc_ctrl(), nvmet_ns_revalidate(),
nvmet_set_feat_write_protect(), and configfs *_show() callbacks. Even
nvmet_ns_enable() still holds subsys->lock after setting
NVMET_NS_IO_LIVE, and other namespaces in the same subsystem may
already be live.

Unconditionally acquiring nvmet_ns_ref in nvmet_subsys_lock() tells
Clang that any holder of subsys->lock may modify fields annotated with
__guarded_by(&subsys->lock, nvmet_ns_ref), even while I/O is in flight.
That defeats the write-side checking that nvmet_ns_ref is supposed to
provide.

Exclusive nvmet_ns_ref should only be acquired when subsys->lock is
held and the namespace is guaranteed to have no live references:
- in configfs *_store() handlers after verifying !ns->enabled (e.g. via
   a helper annotated with __cond_acquires(true, &ns->subsys->lock) and
   __cond_acquires(true, nvmet_ns_ref)),
- in nvmet_ns_enable() between checking ns->enabled and setting
   NVMET_NS_IO_LIVE, and
- in nvmet_ns_disable() only in the second subsys->lock critical
   section after percpu_ref_kill(&ns->ref) and wait_for_completion().

Control-path readers can keep using mutex_lock(&subsys->lock), which
with __guarded_by(&subsys->lock, nvmet_ns_ref) permits reads while
preventing accidental writes.

 >> #define NVMET_NS_ACCESSOR(_type, _name)					    \
 >> static inline _type nvmet_ns_##_name(struct nvmet_req *req)		    \
 >> {									    \
 >> 	lockdep_assert(req->ns != NULL);				    \
 >> 	__assume_shared_ctx_lock(nvmet_ns_ref);				    \
 >> 	return req->ns->_name;						    \
 >> }

Because nvmet_ns_<name>() does not require
__must_hold_shared(nvmet_ns_ref) and calls
__assume_shared_ctx_lock(nvmet_ns_ref) unconditionally, any caller can
invoke it without holding either subsys->lock or a namespace reference
and Clang will not warn. In practice this is functionally equivalent to
__context_unsafe().

 >> This also avoids having to propagate the namespace-reference token 
through the
 >> common req->execute callback and deal with the different 
reference-ownership
 >> requirements of I/O, Fabrics and admin commands.

Clang's context analysis does not propagate capability annotations
across function pointer assignments, so req->execute does not need to
be split or annotated. I/O command handlers (nvmet_bdev_execute_rw(),
etc.), their work/bio completion callbacks, and the helpers they call
can be annotated directly with __must_hold_shared(nvmet_ns_ref). They
can then access req->ns->bdev (and the other immutable-while-enabled
fields) directly without NVMET_NS_ACCESSOR(), while Clang checks all
direct calls within the I/O path.

With nvmet_req_find_ns() annotated as
__cond_acquires_shared(0, nvmet_ns_ref):
- self-completing admin handlers can complete directly on the
   nvmet_req_find_ns() failure path and use a small inline wrapper (e.g.
   nvmet_req_complete_ns() annotated with
   __releases_shared(nvmet_ns_ref)) on the path where a namespace
   reference is held;
- functions that hand off req->ns to later completion (such as
   nvmet_parse_io_cmd() and nvmet_set_feat_write_protect()) can release
   the token at handoff; and
- only the few sites that check req->ns dynamically after ownership was
   stored in struct nvmet_req (such as nvmet_io_cmd_transfer_len() and
   __assign_req_name() in trace.h) need an explicit
   __assume_shared_ctx_lock(nvmet_ns_ref) after checking req->ns != NULL.

Thanks,

Bart.

