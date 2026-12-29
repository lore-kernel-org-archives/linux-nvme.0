Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46692606A31F
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 19:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LjVK+yyE;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=W/X1yBJS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RzN/V9qYGRO5Gkw+QwXWf90x54Wl4wW7hhSrvwknGy0=; b=LjVK+yyE6Hg841t4zNRKDzT7zo
	LzoG8rJEQ6M6omDW4JkGcRXtTnaKbcW6f+jnSvHeDl6REeURi1PPC0XDvb2aKaR1rn5assRp928hv
	hKwCyGcQdb29PPBHzIbr0gfDPrz3MOQM7UEY18AQhJ7eBOOwL+oYnev2/EyVGkSTTG3+1TSVDi/Yb
	Wi0Jl00eqoYsBDliO+6/KaX7x5vEr4MINd7ewOODgdhECbkdrwo0CU14Q4WSanbwrMBaVpsAuE2NA
	iHjbRR94J+5DbGMFdlYPK9jNVYxXSTyq7pmSNk3G9jYe8AIdAvBhyeUmeblwAnRMfUyyV6g0RU4vp
	Nvc4fDeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xicnl-00000004Tcf-0vFx;
	Tue, 29 Dec 2026 19:24:05 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xicni-00000004Tbv-1IPZ
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 19:24:03 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38a456f1491so1172033eec.1
        for <linux-nvme@lists.infradead.org>; Tue, 29 Dec 2026 11:24:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798572241; x=1799177041; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RzN/V9qYGRO5Gkw+QwXWf90x54Wl4wW7hhSrvwknGy0=;
        b=W/X1yBJSpowYzVdGdRWH6laIZOGI1d4ux2uyAV1MRQWmoMWuxXj61C5SD6oIJjDSLd
         ZUEDpPfJA8ltsSKhnlGJpsDk6GHI3rauWjpay7oYRmVBsLYXQ7HSib9bDLz9rk6lptRH
         1AiMEvl6qITsY6+w+KVNUKCG0KqRoGyY3GbNMqJtOSFXkif/BBVKwHtGxg7WCHEznjsN
         XkE4kax2rzBH0rBX/0m6A6YYjvmPWrPvOlA9X7dRVNl7Ec3GCS/mf3uJhOY4MVGJ5NEf
         jVgYS3e4BII1S+pwCZgynKjkP4xKu42iXyaEskkwfzWCFPbP80M1W/ZLQtQFSAMjIohh
         mPDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572241; x=1799177041;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RzN/V9qYGRO5Gkw+QwXWf90x54Wl4wW7hhSrvwknGy0=;
        b=cQRjOBFSu3CGeU3oz68hLjDY1uss86DlaSWmKaT5t/EQL7AHZoM/UmPQ1fUeMSHZC3
         H6G/HSWTO6VQecdmOlwVls0MVsBvyhAL/lGxt4MKgoFIv/h2+FP9DXEzsdSCeBYQZ/Az
         25CwJW77iuo+N6BFQBOTQGH0nzSmMVBz5jo0pii+8I3PpUg8glzEPzF7ydD70K29mrZG
         6UQgAgefpqv52DM4qDnQv/juU9GN1Apu9+MHXsSU7iDV54/Nl4AQ9WYbgXQKb/ilNU9o
         6vwpDtWfJffzpkz1HOHqZ5oxy+yWrK8LWkYNW1cmTOjZkop7iuC193SnqIOK87j6me27
         1Jzg==
X-Forwarded-Encrypted: i=1; AL+hErE0VLhynCPLD/kjDTo6BAQDRYGen+e1NQ73jV6O4aHhECecqiEaR6j5inWfHZaYVWvDNu3mu+lONttm@lists.infradead.org
X-Gm-Message-State: AB4q+uEtk8BRLK4eDQf6fFNR4XKN2QwXtF6+SlWVpghI5ec3ERM8Xfiz
	W8Ttazjdu221zLu9y7kZKW4om8gZa4Ah+yYVfZYQVNhVkKdB0fLpg6TaFPRGfMTmgu0=
X-Gm-Gg: AZFdTZfMWkfEsTbcIJb6ZFs9oXqYeLl5JlgRsr8uPjnsiuzuScSf8T5rlynsCQN7/lH
	qWG8koIEy8hENToc/HTvSGNVms4F2ZX+SDYML6dqLPD87v8djtGjesphGUvVXqUmnxOITdO+TwQ
	LnupkaO4p/Iv+QQq9Zlqa5ug9y2C2McD/KL9pkRgHZhFNIGDjJa29sLxbbZzMGt3BGXwSy4sjqB
	x49T4GiXNG+KEtxS7sSOkmu650Ebf44aJSQhcsxlOM5UBwkhhHs56F4e7feM4vBIl5Uuvubh8iD
	B/Xpyh5LAw9+gaojilc58EOsRDYnCz+Iwm9shFjqXsRmWWwxHHobwDr+o8BwzONV3qkxmnlRosu
	YpUZ9IR98D51AbvZStmTEijNIhtR29asvyjAc/K+5KY/pmhouC3JGzsteTOE7ayh1oMnbX/wxFL
	qzXktNfbOyXVy8vU4KmaFZHNzvsZvIRqszk7R31o6QuY4JpdJCgbArtiiGz9jQ2t8vOfme87/zH
	T8Tuxvr0BF9FawbOLgW725gK4v77AiRdgiorUpWid6f5TbayoPk+z+cxmX0zRCUpcJHIHcMsMd3
	KG/S6NbDBbHlJz9n1Pn0DFm5Vmno4R8MfL44fo/2s2NWsOBoc1N9i3sA4u4O5trl1h63PC8=
X-Received: by 2002:a05:7300:8c2c:b0:376:a6d7:8f6f with SMTP id 5a478bee46e88-38b182d3a6dmr36936180eec.17.1798572241111;
        Tue, 29 Dec 2026 11:24:01 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm46829547eec.13.2026.12.29.11.24.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:24:00 -0800 (PST)
Date: Tue, 29 Dec 2026 11:23:59 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>, Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>, linux-nvme@lists.infradead.org,
	James Smart <jsmart833426@gmail.com>,
	Yi Zhang <yi.zhang@redhat.com>,
	Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	Soumyadip Saha <soumyadipsaha1990@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH] nvme-fc: mark a completed AEN op idle before it can be
 resubmitted
Message-ID: <20261229192359.GC1108563-mkhalfella@purestorage.com>
References: <20261229151457.1399451-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229151457.1399451-1-sashal@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_112402_347307_E46245BB 
X-CRM114-Status: GOOD (  27.41  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue 2026-12-29 10:14:57 -0500, Sasha Levin wrote:
> Deleting or resetting an FC controller can free the LLDD private data
> of the AEN op while the LLDD still has the op. blktests nvme/058 over
> nvme-fcloop can crash this way, when the target completes an op whose
> private pointer is NULL:
> 
>   KASAN: null-ptr-deref in range [0x0000000000000028-0x000000000000002f]
>   Workqueue: nvmet-wq fcloop_tgt_fcprqst_done_work [nvme_fcloop]
>   RIP: 0010:kasan_byte_accessible+0x12/0x30
>   Call Trace:
>    __kasan_check_byte+0x12/0x40
>    lock_acquire+0x6f/0x290
>    _raw_spin_lock+0x31/0x40
>    fcloop_call_host_done+0x54/0x140 [nvme_fcloop]
>    process_scheduled_works+0x974/0x11b0
>    worker_thread+0x772/0xbb0
> 
> nvme_fc_fcpio_done() hands a completed AEN to
> nvme_complete_async_event(), which can queue the work that submits the
> op again, and only then sets the op state to FCPOP_STATE_IDLE. If the
> work is faster, the op is outstanding but marked idle.
> nvme_fc_abort_aen_ops() leaves such an op alone, so
> nvme_fc_delete_association() does not wait for it and
> nvme_fc_term_aen_ops() frees its private data. lpfc and qla2xxx also use
> that data when an op completes.
> 
> Set the state before the event is handed over. The flags cannot be
> reset that early, because __nvme_fc_fcpop_chk_teardowns() tests
> FCOP_FLAGS_TERMIO, and not later, because the teardown that it wakes
> goes on to release the op. Drop the reset: only a teardown sets that
> flag, and nvme_fc_init_aen_ops() initializes the op again for the next
> association.
> 
> Found while analysing a report from slockdep, a static lock-order checker.
> 
> Fixes: 78a7ac260e38 ("nvme_fc: add aen abort to teardown")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Mohamed Khalfella <mkhalfella@purestorage.com>

> ---
>  drivers/nvme/host/fc.c | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> index f9e25261d408e..b290ab6f04f5f 100644
> --- a/drivers/nvme/host/fc.c
> +++ b/drivers/nvme/host/fc.c
> @@ -2037,10 +2037,15 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
>  
>  done:
>  	if (op->flags & FCOP_FLAGS_AEN) {
> +		/*
> +		 * The op can be submitted again as soon as the core has the
> +		 * event, and a teardown that waited for the op releases it as
> +		 * soon as __nvme_fc_fcpop_chk_teardowns() has run. Mark the
> +		 * op idle before both and do not touch it afterwards.
> +		 */
> +		atomic_set(&op->state, FCPOP_STATE_IDLE);
>  		nvme_complete_async_event(&queue->ctrl->ctrl, status, &result);
>  		__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
> -		atomic_set(&op->state, FCPOP_STATE_IDLE);
> -		op->flags = FCOP_FLAGS_AEN;	/* clear other flags */
>  		nvme_fc_ctrl_put(ctrl);
>  		goto check_error;
>  	}
> 
> base-commit: 51eeae9c13d686c90cde96159302b5c8b959b523
> -- 
> 2.53.0
> 

