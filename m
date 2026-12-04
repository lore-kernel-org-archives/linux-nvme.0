Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E64BF606A322
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 14:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x0lrf9li;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ARz4ekIC;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9zPLLemX;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=x9ajdkS9;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=N7yDF78b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UeckHpTVs60r/v2dLcESzwntzhzAusxep0MlZ7Zv+a8=; b=x0lrf9liYEmZYd
	9MgXogmmAn2wPR6359ScLdRDv8MG4lPd/jM6M9Ms6cXgPjf37GbTI9AowzIgM+g3KMSOiXZmwTsIS
	2b7YgAxpNoq/XlTH5JZdRui16Rs8KGs1/LfRXu/6Fsz2kiqjAVul15Fybhoum/MVhyHRJhECVn4Uh
	tG2YnisTao90idMoXOOZEK85XzV8Fo0qrLF782uEuVkgaoDCsxGKzMbxg7sRpsSU24izE9R8pf6b3
	SjUV4ysP8Inif7TYzC5Ys++B6wC2VAnpQXuUFi7tS5W5+UJHfq6zC/6LllDsJ1USB01PGU2Psi7lX
	6Un8P7MuP7CsjyQETXIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTrt-00000000VuS-2ZMB;
	Fri, 04 Dec 2026 14:02:33 +0000
Received: from smtp-out1.suse.de ([195.135.223.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTrk-00000000Vqd-3dcn
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 14:02:32 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id B3FD73389F;
	Fri,  4 Dec 2026 14:02:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796392943; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UeckHpTVs60r/v2dLcESzwntzhzAusxep0MlZ7Zv+a8=;
	b=ARz4ekIChKtOYNl2lL+c8cyKgYAr92eMBv+8bAFl1q2EvpOwzoqYPW6/ps1iKTu7IMp3fn
	ZouptMuY0FA/LzjRVGcwaiJpOKmn1JRBBP7DBbAGNy9Gl5UOoOonVVyZDmAVhuoQ55UsMk
	MFPvU1guDxwJIl5JZ/SlJcQgtFf6Bs8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796392943;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UeckHpTVs60r/v2dLcESzwntzhzAusxep0MlZ7Zv+a8=;
	b=9zPLLemXN55d8ZP70RHkjPUIRM15YQAwIg/SMGmto18Tx9Pw4yaH1w2HcqMTZ3GEKdPAjR
	nxR28D4B1YZn9TCg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796392941; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UeckHpTVs60r/v2dLcESzwntzhzAusxep0MlZ7Zv+a8=;
	b=x9ajdkS9+MKDh2y10zJqV/GQ6lTOpKiaQS1x2hePFVsa+YHXwqt09Ilzo2w3ocRripWlYY
	G82PGyu6PxBDIVLsCJGtBRlWI9BT88susPFFF67Hr/0beOCLnVWm06tntgW+JYhYM+XnK3
	Bpwt4clzyk8x5lnINpEo1v8YDKBHFZQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796392941;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UeckHpTVs60r/v2dLcESzwntzhzAusxep0MlZ7Zv+a8=;
	b=N7yDF78blTtbhF62+4XSpRwWVwMfjmmdSD0IOag4D8RKxfgGz1ldrgGiCJzkREXBhpZlSI
	IFmB383zmACi2UDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7FA5E1352B;
	Fri,  4 Dec 2026 14:02:21 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id gpKSFu3HEmvhKwAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 04 Dec 2026 14:02:21 +0000
Message-ID: <9eebc6f0-46e6-44ed-b82d-bc973e38c551@suse.de>
Date: Fri, 4 Dec 2026 15:02:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/5] nvmet-auth: require a DH value when a DH group was
 negotiated
To: Guixin Liu <kanie@linux.alibaba.com>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Nilay Shroff <nilay@linux.ibm.com>,
 Daniel Wagner <dwagner@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261202115856.2235187-1-kanie@linux.alibaba.com>
 <20261202115856.2235187-6-kanie@linux.alibaba.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261202115856.2235187-6-kanie@linux.alibaba.com>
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
	RCPT_COUNT_SEVEN(0.00)[8];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,alibaba.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -13.29
X-Spam-Level: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_060227_549116_73039894 
X-CRM114-Status: GOOD (  20.29  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 12:58 PM, Guixin Liu wrote:
> nvmet_auth_reply() only processes the host's DH value when dhvlen is
> non-zero. If a non-null DH group was negotiated (ctrl->dh_tfm is set)
> but the host sends a reply with dhvlen == 0, the session key derivation
> is skipped and req->sq->dhchap_skey stays NULL. nvmet_auth_host_hash()
> then builds the augmented challenge from an empty session key, so the
> response no longer depends on the DH shared secret, and with secure
> channel concatenation the TLS PSK is derived without any DH entropy.
> 
> Reject a reply that carries no DH value when a DH group was negotiated,
> mirroring the existing check that rejects a DH value when no group was
> negotiated.
> 
> Fixes: 7a277c37d3522 ("nvmet-auth: Diffie-Hellman key exchange support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
> ---
> 
> Reproduced in a QEMU/KVM guest with nvmet-tcp and DH-HMAC-CHAP. The
> target host is configured for ffdhe2048, so a non-null DH group is
> negotiated and ctrl->dh_tfm is set. A TEST-ONLY injection in the test
> host (not part of this patch) emulates a malicious host: it computes
> the reply response with an empty session key and sends the reply with
> dhvlen == 0, omitting the DH value entirely.
> 
> Unpatched: nvmet_auth_reply() skips nvmet_auth_ctrl_sesskey() because
> dhvlen is 0, leaving dhchap_skey NULL; the augmented challenge is built
> from an empty session key and matches the host's response, so
> authentication succeeds even though the negotiated DH exchange was
> never performed (controller reaches live, "authenticated ... dhgroup
> ffdhe2048"). Patched: the reply is rejected with INCORRECT_PAYLOAD
> (failure1) and authentication fails.
> 
> Regression without the injection (host performs the real DH exchange):
> authentication succeeds.
>   drivers/nvme/target/fabrics-cmd-auth.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
> index cfd6cdeab3c3..8b60065cbc2d 100644
> --- a/drivers/nvme/target/fabrics-cmd-auth.c
> +++ b/drivers/nvme/target/fabrics-cmd-auth.c
> @@ -163,6 +163,8 @@ static u8 nvmet_auth_reply(struct nvmet_req *req, void *d, u32 tl)
>   		if (nvmet_auth_ctrl_sesskey(req, data->rval + 2 * data->hl,
>   					    dhvlen) < 0)
>   			return NVME_AUTH_DHCHAP_FAILURE_DHGROUP_UNUSABLE;
> +	} else if (ctrl->dh_tfm) {
> +		return NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD;
>   	}
>   
>   	response = kmalloc(data->hl, GFP_KERNEL);

Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

