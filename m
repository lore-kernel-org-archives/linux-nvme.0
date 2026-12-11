Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F081B606A32F
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 10:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VOkW2vlT;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PNdt3ntb;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KGhgdo4A;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PNdt3ntb;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KGhgdo4A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tMZVFGnt8YBJ8V2ElMUPpGEfEzuGfQxr8TPhEDQEENw=; b=VOkW2vlToc7jGg
	Cg9g/JYR/O+Kde2RNU9sJkGJMIjUxKpCce0iuWcky/PCRLPdaRO/6EzHHzXqIFLMJwOUaca1bj6ZY
	w+5wedAJBp35vd2WLtwpbXCKy7qCwK6EMU3UzrMxiahgS5htyzociZl6V5dp8fiE1OzI7k9cmOWnB
	ZnxrFjelQvAghp2WEyRqjjTPogZjG/saWTZAtXYkLSyQ3jwSwdtgeFOjIkxyW5W32/M0Anh+vYKkh
	GnHu5svLbAA2MeS6VwAHoybh62y+h74dCrDsCBsbkkof5+bfmztL0Rw8aipnbJ8q7DGSf8H5nYGLJ
	gukSQ3EooCiqGOH5BvKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxuh-00000000RBN-0VK7;
	Fri, 11 Dec 2026 10:31:43 +0000
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxuc-00000000RAE-4Ala
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 10:31:42 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 42D501F747;
	Fri, 11 Dec 2026 10:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796985097; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tMZVFGnt8YBJ8V2ElMUPpGEfEzuGfQxr8TPhEDQEENw=;
	b=PNdt3ntb8wMBUJRqenlt+Kf3wxBnxfGHG30Yed/SKXihSDN/eOBxEuUX9k3Nb2qlVMvNsp
	tV37VgJ7Brr7LFsOKBmMV797yOUCrU/Oso5BAblJ7szzTfSoIVwFdJY1Tu1Qjg8rsiQulN
	rHnOM8j0An8R55W+pju/+5X80dWxdg4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796985097;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tMZVFGnt8YBJ8V2ElMUPpGEfEzuGfQxr8TPhEDQEENw=;
	b=KGhgdo4ARz4mLGi0bPyER0MJ+Zi6YfrWJ7F4lkG1F0wk1ca4gjov5w3617Orf18hTENz8Q
	GOaCKUroGyV6qVDg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796985097; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tMZVFGnt8YBJ8V2ElMUPpGEfEzuGfQxr8TPhEDQEENw=;
	b=PNdt3ntb8wMBUJRqenlt+Kf3wxBnxfGHG30Yed/SKXihSDN/eOBxEuUX9k3Nb2qlVMvNsp
	tV37VgJ7Brr7LFsOKBmMV797yOUCrU/Oso5BAblJ7szzTfSoIVwFdJY1Tu1Qjg8rsiQulN
	rHnOM8j0An8R55W+pju/+5X80dWxdg4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796985097;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tMZVFGnt8YBJ8V2ElMUPpGEfEzuGfQxr8TPhEDQEENw=;
	b=KGhgdo4ARz4mLGi0bPyER0MJ+Zi6YfrWJ7F4lkG1F0wk1ca4gjov5w3617Orf18hTENz8Q
	GOaCKUroGyV6qVDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DC2EB134B2;
	Fri, 11 Dec 2026 10:31:36 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id xtfZLAjRG2sSAgAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 11 Dec 2026 10:31:36 +0000
Message-ID: <35bdba92-fa55-4196-8fda-1398a37e205d@suse.de>
Date: Fri, 11 Dec 2026 11:31:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] nvme-tcp: copy data if splicing it fails
To: Chris Mason <mason@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Sagi Grimberg <sagi@grimberg.me>, Christoph Hellwig <hch@lst.de>,
 Jens Axboe <axboe@kernel.dk>, linux-nvme@lists.infradead.org
Cc: David Hildenbrand <david@kernel.org>, Josef Bacik <josef@bacik.io>,
 Hannes Reinecke <hare@kernel.org>, linux-kernel@vger.kernel.org
References: <20261210192717.31744-1-mason@kernel.org>
 <20261210192717.31744-2-mason@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261210192717.31744-2-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.998];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[10];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -13.29
X-Spam-Level: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_023139_181829_D921D33C 
X-CRM114-Status: GOOD (  23.67  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 8:43 PM, Chris Mason wrote:
> nvme-tcp corrupts data on disk when writing a page that has reached the
> folio refcount limit.
> 
> TCP refuses to splice such a page, so nvme-tcp sends the PDU header but
> not the data:
> 
>      nvme_tcp_try_send()
>        nvme_tcp_try_send_cmd_pdu()   /* sends the header */
>        nvme_tcp_try_send_data()
>          tcp_sendmsg()
>            skb_splice_from_iter()    /* -EFAULT */
>        nvme_tcp_fail_request()
> 
> The controller then treats the next PDU as the data.
> 
> The fix used here is to let TCP copy the data if it can't splice it.
> 
> Fixes: 7cdb6670b716 ("net: skbuff: limit folio refcount when splicing pages into skbs")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
>   drivers/nvme/host/tcp.c | 8 +++++++-
>   1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
> index 8a5040b3cb7ac..0d5b75b992bce 100644
> --- a/drivers/nvme/host/tcp.c
> +++ b/drivers/nvme/host/tcp.c
> @@ -1235,6 +1235,7 @@ static int nvme_tcp_try_send_data(struct nvme_tcp_request *req)
>   	struct nvme_tcp_queue *queue = req->queue;
>   	int req_data_len = req->data_len;
>   	u32 h2cdata_left = req->h2cdata_left;
> +	bool copy = false;
>   
>   	while (true) {
>   		struct bio_vec bvec;
> @@ -1253,12 +1254,17 @@ static int nvme_tcp_try_send_data(struct nvme_tcp_request *req)
>   		else
>   			msg.msg_flags |= MSG_MORE;
>   
> -		if (!sendpages_ok(page, len, offset))
> +		if (copy || !sendpages_ok(page, len, offset))
>   			msg.msg_flags &= ~MSG_SPLICE_PAGES;
>   
>   		bvec_set_page(&bvec, page, len, offset);
>   		iov_iter_bvec(&msg.msg_iter, ITER_SOURCE, &bvec, 1, len);
>   		ret = sock_sendmsg(queue->sock, &msg);
> +		if (unlikely(ret == -EFAULT && !copy)) {
> +			/* TCP can't take a page reference, so copy the data */
> +			copy = true;
> +			continue;
> +		}
>   		if (ret <= 0)
>   			return ret;
>   
> 

I'm not sure if that's correct; it assumes that the pdu only
spans one folio. Technically a pdu can span several folios.
We should rather convert the loop to count folios, then we
can have the 'copy' parameter set inside the loop and it would
be reset on each new folio.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

