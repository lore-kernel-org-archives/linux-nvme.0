Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F1F9606A33D
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 13:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AeZgy3uq;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=acjc2QBZ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=cAzt/0H8;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UD3a2s1z;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=DO7w91JA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3NS2+qGL9TYj7bXJ4GqWoa2fEV9reorrHEL3b1cEN70=; b=AeZgy3uqRUEB4U
	bL61KP4eYsKoL2S88HL6aj8yiURNUY2qxLZXfchQHfpHQ0HJ302jsIIGw6ZyAXCOFVJmVVO20X5TD
	OZBfEKKk5U54IRC0N2wgR+qJKW7cNaG+Z5h+ylFG22BuPQ4cnA/Amg0pe9qnnGdBBdSMKNGOaVMeX
	AJnATmQjU+v1hmlm6SqbsfBcvlQPEoDo8IGA2bzZGzRAo1qOn9a8qS4nXU9qqHMvKGnyXq26TwehR
	IA62rPeMDPQ/mp2YbiO5EjGjgPBFqhW8hfDGTRXc4CU/EXj8DuXvXtFPfoit5pGich9s73vLAPskB
	mEMTZ+FlAIEAKd1lO3/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTpJ-00000000VWR-2g28;
	Fri, 04 Dec 2026 13:59:53 +0000
Received: from smtp-out2.suse.de ([195.135.223.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTpD-00000000VTR-2WFW
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 13:59:51 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id A88441F8AF;
	Fri,  4 Dec 2026 13:59:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796392785; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3NS2+qGL9TYj7bXJ4GqWoa2fEV9reorrHEL3b1cEN70=;
	b=acjc2QBZiH7cNnIhYinhttER4MUD6scr3DTh0uas5EWFDUmf3xuFhHp6Fw6ibBtDDXDj9A
	R62vQd/bwNb2VY5g8mAn+tMFS69wWmnj7JomrvXZkWrnbCbrPc3q4kDjsZ5iMdgRpqt/Eq
	JV5X9IL5sPMxja7R6aXFQAsSnCNB1RI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796392785;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3NS2+qGL9TYj7bXJ4GqWoa2fEV9reorrHEL3b1cEN70=;
	b=cAzt/0H8b+PZlgMPCxtmkfRbuUstCn/ExGLgDJPMTSWdb/Kt23YbeZZc0ezTQemifYhgVW
	BMQA6ajbBhs1wXAw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796392784; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3NS2+qGL9TYj7bXJ4GqWoa2fEV9reorrHEL3b1cEN70=;
	b=UD3a2s1zb1L+XOKqrUfQto6rtJuMyHub5/EJ6fCNSD+CJaIo25RTSdZ5215sChAA7eeCyX
	9dlby2VZ32kEB+ayeM/Si/orjr8Acy0BU/hOH732LClhnHMVtDpyWAuavwXS+PHnRUDlM9
	ANE+H2dneLE3YIc50SHxLsTwxJp4yvw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796392784;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3NS2+qGL9TYj7bXJ4GqWoa2fEV9reorrHEL3b1cEN70=;
	b=DO7w91JAvpCBnkk/oOreICVON3hj1HsUSIDTDKCwEYm9L9OUw4WhLEpwY4ZImMf4QwnW5y
	Hhhb6rc4gupbXSCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 742281352B;
	Fri,  4 Dec 2026 13:59:44 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id mQ4zElDHEmuCKQAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 04 Dec 2026 13:59:44 +0000
Message-ID: <137c1125-28ac-4ef7-a967-f466fd6fbe21@suse.de>
Date: Fri, 4 Dec 2026 14:59:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/5] nvmet: read CRTO from the capability register
To: Guixin Liu <kanie@linux.alibaba.com>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Nilay Shroff <nilay@linux.ibm.com>,
 Daniel Wagner <dwagner@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261202115856.2235187-1-kanie@linux.alibaba.com>
 <20261202115856.2235187-3-kanie@linux.alibaba.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261202115856.2235187-3-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.998];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	URIBL_BLOCKED(0.00)[suse.de:email,alibaba.com:email,imap1.dmz-prg2.suse.org:helo,cap.to:url];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	DBL_BLOCKED_OPENRESOLVER(0.00)[alibaba.com:email,imap1.dmz-prg2.suse.org:helo,suse.de:email,cap.to:url]
X-Spam-Score: -13.29
X-Spam-Level: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_055948_546644_7D497DFD 
X-CRM114-Status: GOOD (  18.34  )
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
> The CRTO property reports the controller ready timeout, which lives in
> the CAP register. nvmet_execute_prop_get() extracts it from CSTS
> instead, where only the low bits are defined, so the property always
> reads zero. Any host or tool that reads CRTO directly then gets 0
> rather than the advertised CAP.TO.
> 
> Read NVME_CAP_TIMEOUT() from ctrl->cap.
> 
> Fixes: 1e058089d28f5 ("nvmet: implement crto property")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
> ---
> 
> Reproduced in a QEMU/KVM guest with nvmet-tcp loopback by issuing a
> fabrics Property Get for CRTO (offset 0x68) and CAP via
> NVME_IOCTL_ADMIN_CMD. Unpatched: CRTO reads 0 while CAP.TO is 15.
> Patched: CRTO reads 15, matching CAP.TO. No injection needed.
>   drivers/nvme/target/fabrics-cmd.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/nvme/target/fabrics-cmd.c b/drivers/nvme/target/fabrics-cmd.c
> index 6f0fc695e649..35d8c2abfcaf 100644
> --- a/drivers/nvme/target/fabrics-cmd.c
> +++ b/drivers/nvme/target/fabrics-cmd.c
> @@ -69,7 +69,7 @@ static void nvmet_execute_prop_get(struct nvmet_req *req)
>   			val = ctrl->csts;
>   			break;
>   		case NVME_REG_CRTO:
> -			val = NVME_CAP_TIMEOUT(ctrl->csts);
> +			val = NVME_CAP_TIMEOUT(ctrl->cap);
>   			break;
>   		default:
>   			status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;

Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

