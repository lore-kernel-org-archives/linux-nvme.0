Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50E8606A683
	for <linux-nvme@archiver.kernel.org>; Sat,  2 Jan 2027 03:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0u2GawU2;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=QHaxupH4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sjckKpEYDwbvuQMPr56k6aLB2yVYHGt/vcZIYwO1ioM=; b=0u2GawU2hjKR7rnwFXEi5lzOoO
	QUXNZk5TpD/+wyGDSX5evIyWbasgMQ3ppAfdpMl93QVhoz7w2aej0UhToLsT3PfpZ/971gAPv+DF3
	M6TEIksys1B+WaYMNv62z0KT6WvZjVfxcBNCvbsHGo5jFmp5y5aJRQeTXM1jtQuI3Eah7Drl0flu9
	dRDh8u5Wpa8W0ne5AFUCJldvnG1n8O6QZ9zVFxO0P64CDQUSCTB+d5Xr52GIR3ticxsn9Sr2N+5XY
	Pk6PDWgQ1piH2rQkSCPQJEZQstCSbbpDcyK2jTkrTheI1qjnylsp54IUXQ3qi4WMR4Cd16JvzYkF9
	ZEXXBmBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjpaF-000000025mw-2lC0;
	Sat, 02 Jan 2027 03:15:07 +0000
Received: from mail-dl1-x1230.google.com ([2607:f8b0:4864:20::1230])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjpaB-000000025mW-0mxe
	for linux-nvme@lists.infradead.org;
	Sat, 02 Jan 2027 03:15:05 +0000
Received: by mail-dl1-x1230.google.com with SMTP id a92af1059eb24-1b589050416so6846078c88.0
        for <linux-nvme@lists.infradead.org>; Fri, 01 Jan 2027 19:15:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798859701; x=1799464501; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sjckKpEYDwbvuQMPr56k6aLB2yVYHGt/vcZIYwO1ioM=;
        b=QHaxupH4JD6A0tAqbX2v+7YieCBBAB/ocIivckOWfHhB2xhdQc5L6aW28fdrfPlxLx
         pAEmu7O+I0HRarg4wrK6gDYdCBjrKWkuym/7y7qpNiGLw8C/7Rk1ocsmESsXbNzQpzR9
         PUW2ggR3x1azNTS0I1qAno63JvZS6xCgUmfaDU59Di19jYbnYKhEdj/OjOzVWhMh8d/Z
         zBf4iA7d0/b9JG0dRxgBtNH+paFSfdNjga8JHEopraXsxQIouslrJytRoO9Hp08lzyky
         udLV5S/7mZisTUlZ9K8jkSeP3Yn15paV3gPpAI553XSltz9dHvIaLphKgJTIRFK8gC+B
         ooNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798859701; x=1799464501;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sjckKpEYDwbvuQMPr56k6aLB2yVYHGt/vcZIYwO1ioM=;
        b=1q27rEKi/gf+JHQcghyu2CsLUX2HWvSkn5hzW7a2RkJ/m6SgwzbPE6tDWw4c3nyo6p
         5tkqc5tWGnA/3ybYziRHdKBNtmrLB+8LN/vqgNTxkB+HtgKy6YtPTbYBql84gKOuqBWy
         e/ygUcDqrIaw73Ev4cnm48lyL+F/CpByYW2bfivZiADF+e4q6UnzdGLOYjDOmv+jrzwA
         qzX7WZABTVyMmVTAVjh1W562Hn2MxBSSqWGDbMaJeyD4YUHt4Tx3io9HrtlvtzNJ69x3
         Jj7R9m+ee4LVzFzcs9nu9Wt01r5hgCXIDnRBH9oT3I1yeZyBvv+uFXlw8WhBU4KXh4dh
         l5bQ==
X-Gm-Message-State: AB4q+uGr/UaJva0F2sjky5Arul3XyxZ9peuZGjZGvkcHkxrdnOn57O/y
	snFUvIn/z0uoPQvFflDk08MXmgYn8TZmb19ZOm9j2dZibVOyUon0tHRWMj9YEkoKK4iaeaPiXk6
	ArbOG
X-Gm-Gg: AZFdTZc3Sin/VcxlbFdy+jNdo/39NdHjprgKqrqjd7w7Sv0/DzwuaAPc1cihnXtM2L0
	QEV1BJ/yvY7aKwjV8BOmKDt7ScPhyYj+NP4tgTgG7flW35A09P40eWcSjb1VQIPZxqD54H8kHsc
	+P01x5Yjj5t2s+xHFmuE7nEQpxdS3YKg0HplBVIPNCsL4SebJpBemlTQMSK8n/YYDT8RYz9d6Ao
	LP2pxapmCweSNEUTJqw8Eylf2+5rXkLf0F9NSFXQslLlD9YEWvykJ9zFsIqwVQBEb+rY/wIn1XL
	SOJE0yHc2O0N6DZuLWDpsi9/SUWBUOVUschkMnfPUKgpanVUtoP5+xvLUX1U+kMcO9oSySJLSJ2
	Tt5/f1r7nBhLDlqRgoICXwdVhhI0TQOYDQhl78u+WEJ6R2kA6Kcltdx4NYl9bCLJY8LHPRvyGFD
	IIQ/dPSZAtUlLi/SDs1Qvd99od0lgcD+vkhglxQN2WOMVZnLYYknj2uV9CGKTYEhVZOeeM4DXVr
	O7J/jgL9hC76newNwmaLq1ui7+Li0KQHCnlr26wFUQMqKBFygMvJdCuwWEOWhH52easfgAwWFfm
	n1317+g4P6WGBh17f0T4ZmbAS0iRr2KfLr6sIyb1IsVSymD2xxJyIEU=
X-Received: by 2002:a05:701a:6946:10b0:1b7:732f:f18 with SMTP id a92af1059eb24-1c9b60cf9d2mr27932295c88.11.1798859700573;
        Fri, 01 Jan 2027 19:15:00 -0800 (PST)
Received: from medusa.lab.kspace.sh ([2607:fb92:581:19cd::b968])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm124910487c88.5.2027.01.01.19.14.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 19:14:59 -0800 (PST)
Date: Fri, 1 Jan 2027 19:14:57 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH] nvme-auth: do not retry commands when re-authenticating
Message-ID: <20270102031457.GB2956380-mkhalfella@purestorage.com>
References: <20270101220859.1203119-1-mkhalfella@purestorage.com>
 <sashiko-outbox-295062@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-295062@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_191503_383499_4E83ADA3 
X-CRM114-Status: GOOD (  19.79  )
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri 2027-01-01 22:29:22 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] nvme-auth: restricting NVME_SUBMIT_RETRY drops live re-auth
>   non-DNR retries
> --
> 
> commit 685f06153ee4aab970dfeea0c4f20311cec118b1
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme-auth: do not retry commands when re-authenticating
> 
> This commit restricts NVME_SUBMIT_RETRY in nvme_auth_submit() to when the
> controller is in NVME_CTRL_CONNECTING, preventing authentication commands
> from being requeued indefinitely during error recovery on a live
> controller.
> 
> > diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
> > index 418c327c34718..feaf94ab96c31 100644
> > --- a/drivers/nvme/host/auth.c
> > +++ b/drivers/nvme/host/auth.c
> > @@ -59,10 +59,13 @@ static int nvme_auth_submit(struct nvme_ctrl *ctrl, int qid,
> >  			    void *data, size_t data_len, bool auth_send)
> >  {
> >  	struct nvme_command cmd = {};
> > -	nvme_submit_flags_t flags = NVME_SUBMIT_RETRY;
> > +	nvme_submit_flags_t flags = 0;
> >  	struct request_queue *q = ctrl->fabrics_q;
> >  	int ret;
> >  
> > +	if (nvme_ctrl_state(ctrl) == NVME_CTRL_CONNECTING)
> > +		flags |= NVME_SUBMIT_RETRY;
> 
> [Severity: Medium]
> Does restricting NVME_SUBMIT_RETRY to NVME_CTRL_CONNECTING regress live
> re-authentication when the target returns a transient non-DNR status?
> 
> Without NVME_SUBMIT_RETRY, __nvme_submit_sync_cmd() leaves
> REQ_FAILFAST_DRIVER set, so nvme_decide_disposition() completes the
> command immediately instead of retrying or honoring CRD as enabled by
> 48dae46676d1 ("nvme: enable retries for authentication commands").
> 
> For sysfs-initiated key rotation such as dhchap_secret_store(), there is
> no failing NVME_SC_AUTH_REQUIRED I/O request to re-trigger authentication,
> so a transient non-DNR response silently aborts live key rotation after
> returning success to userspace.
> 
> The deadlock comes from REQ_FAILFAST_DRIVER conflating non-DNR retries in
> nvme_decide_disposition() with non-ready requeueing in
> nvme_fail_nonready_command() during NVME_CTRL_RESETTING.  Separating the
> two would fix the deadlock without dropping live re-auth retries.

Good point. I will address this in nvme_fail_nonready_command() by making
it fail authentication requests instead of requeuing them. They are
retried up to nvme_max_retries, and then error recovery can continue.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20270101220859.1203119-1-mkhalfella@purestorage.com?part=1

