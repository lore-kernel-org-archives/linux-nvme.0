Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC18606A691
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 21:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T2/Kr/CB;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=rQQigtOo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iB6grsXujF9hQfwuNmli29/PBIdsmSZx87bLIbCYVgs=; b=T2/Kr/CBhpf9zB
	pRQd/etX/LPeW7EIyoo23hEMXzGLxpTRfoUh0mrvzLGDILp2QcbeJ7nqWsMntyNCYlmlb7jmWLnp5
	BUW7uXGXS15eusJDLHHe6D1Dw2Q8ZgtXziR/zXNqD/I6SJ0fGRRxKOqwBYyn+HNdh95iaIvjbKLYi
	Te6bG5nk6bf8XC8zV6eIgGb6M5BITMkOmw7cyNXf5TJwIb+uJ2tBTGs9nQpdKvBrb0qp4kBTjV2EK
	m2sWJgftDK/Dvt52XnBsNeyoT5ScXW4z8CmQDr9dIfkIskQYNVVmc8WRKgYrkWCqczvS+Xtwu5eeB
	B7KmmKCpPjpJErfBC/XA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaj7-00000001Wc8-4A4O;
	Fri, 04 Dec 2026 21:21:57 +0000
Received: from 011.lax.mailroute.net ([199.89.1.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaj0-00000001WbK-1JNC
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 21:21:52 +0000
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jh4F85srsz1XM30n;
	Fri,  4 Dec 2026 21:21:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796419305; x=1799011306; bh=iB6grsXujF9hQfwuNmli29/P
	BIdsmSZx87bLIbCYVgs=; b=rQQigtOo3haIKwXmFSGw5OuSrhkTId1TgifnwMO2
	52SERLNyZkrAF/McLhrwmt2aKui2vzS3rfrEtZj/OaY1V3AzSK/2uv8svwn/X1CB
	bw4ilQzpytEh8n8DD/9fYrwKFS/ZslRzPAQjctpMW4VucTu3u2tpBdsGunIDfGXf
	rtwmwEV0Dzjkq4ZBZDXHsBTIo+ZMaZycO8f+ccp9PUvGh30YDLnef7utsxF+3T49
	+gVzc8C6wYNzwSofwrnwQBmQjv7NAd6HctFS4wRrHeXxY0BtzcR0JmLTIMyUhFu3
	GFfuCQn3GOxbhAcfzuzOj7YRfU4NZj7t19ddsnbLVM5Vtw==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id zCocTkxPoqLy; Fri,  4 Dec 2026 21:21:45 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jh4F52D2Lz1XM30w;
	Fri,  4 Dec 2026 21:21:45 +0000 (UTC)
Message-ID: <0e959677-7907-4cc3-a15d-b6f5e4a0aca1@acm.org>
Date: Fri, 4 Dec 2026 13:21:44 -0800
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
 <a59d25c7-a9a9-4dc0-9d47-303a2e366207@acm.org>
 <4af6478a-33bf-453f-9e01-0d8895222622@linux.ibm.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <4af6478a-33bf-453f-9e01-0d8895222622@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_132151_564901_F1DDA7D3 
X-CRM114-Status: GOOD (  12.78  )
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 10:54 AM, Nilay Shroff wrote:
 > Therefore, although annotating the I/O handlers is more restrictive than
 > using NVMET_NS_ACCESSOR(), we still rely on the runtime guarantee that
 > the namespace reference is held whenever an I/O handler is invoked
 > through req->execute.
 >
 > Are you comfortable with relying on this assumption for the indirect
 > callback path?

Hi Nilay,

Yes. Not tracking capabilities across indirect function pointer calls is
an inherent limitation of Clang's context analysis.

Annotating the I/O handlers with __must_hold_shared(nvmet_ns_ref) is
still much better than NVMET_NS_ACCESSOR():
- it makes the precondition explicit at the callback entry points
   instead of hiding __assume_shared_ctx_lock() in an accessor that any
   unannotated caller could invoke,
- Clang still checks all direct calls within the I/O path (and any
   direct callers of those handlers) and ensures they only read the
   guarded fields, and
- it lets the handlers access req->ns->bdev (and the other guarded
   fields) directly without accessor macro boilerplate.

 > One more point: shall we add lockdep_assert(req->ns != NULL) for each
 > indirect I/O handler so that at runtime lockdep could validate that
 > while that I/O handler is invoked, req->ns is not null?

This is not necessary. Dereferencing req->ns inside the handler would
immediately trigger a NULL pointer dereference anyway. The typical style
in the Linux kernel is no explicit checks for pointers that shouldn't be
NULL.

Thanks,

Bart.

