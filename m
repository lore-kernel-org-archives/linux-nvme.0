Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B3A8606A32D
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 14:02:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4zDri+z0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=f29lVJl8;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=nvVpuflY;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2Tn3GJgZ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=nvVpuflY;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2Tn3GJgZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FDOeZ8oIoxhZlbMHQIwsiGMLjMrtLGnqyXZTtjZ0xc4=; b=4zDri+z0rBtzMx
	0bNlOnhnQ+xhv9ykKy87WMTZgyvtt+yRmSyQ4JcfUdV5sIMNkK9+DIMZNw3vJ6vpga2a3nv63/GGg
	1dyxJYfAuwRRIEpRKwUGu5OAHZcgYNRENG55W7XuXscCUknmftGOO0TsEmK2BjN3RTlPAusD5oKa/
	qIT+mIyGhVHX1y2fn8GCpJyLRw+NosVOXPokGwVltRBRqmQ8tZAPdJAeMbpiR93l3iyP34ivO6BKW
	OdzfIzMZWeMSffTV677rGsbpLYZ5BaLdZib3T4zx1RVLK5StLD8fQuVoi/2Oj0jz+BhWyVp/v0cFk
	6Dpwfuzhh9+LuMPV1CZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTrs-00000000Vta-0wcI;
	Fri, 04 Dec 2026 14:02:32 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTrO-00000000Vmt-1q8U
	for linux-nvme@bombadil.infradead.org;
	Fri, 04 Dec 2026 14:02:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=FDOeZ8oIoxhZlbMHQIwsiGMLjMrtLGnqyXZTtjZ0xc4=; b=f29lVJl8MP5uwoCeK5YLgejrXy
	vBdkkwGPiQp+Fg3GJHbgy5ASEFjEoFpuNHgNEZyiiFq6SJv2qO1mgomvkPMnKF+gjQ2opp3yMZTcz
	Mr2OPdiqfyIgN9Zq1JuoQq2v90rg2dV+L2NcvhKNA/hpXV9mPNjW3KoLEjx3kvmmfUZ0t0zP9rpbd
	8Qsd1Idkkq2Uh8Z4nUoiSrONNRumJC22ss9aW7dpmGR5Idj+OBxQfXju3ntkaCybUKN/KgZHCiY+N
	85otO4lOPsJRAV13tA+tMGS2awqqZv0iHb1LjaRhYP1GfFhtm1lkZKGtog6zlnqu6np2X3SHf0gxi
	gB/tSxeQ==;
Received: from smtp-out1.suse.de ([2a07:de40:b251:101:10:150:64:1])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTrL-0000000ET46-3XOX
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 14:02:01 +0000
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 362F03389F;
	Fri,  4 Dec 2026 14:01:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796392917; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FDOeZ8oIoxhZlbMHQIwsiGMLjMrtLGnqyXZTtjZ0xc4=;
	b=nvVpuflYQFcFobaRyny7o3RWFYa8OgJLgPIynRtdNplyZdREgKpopey8ZvXQl++EUGAg+1
	0PZFC3c8QK0CwCjgLIuCctVw1kzRmeJ5la2/f6ZK8pN5gqxyqlbiCBsFm4RgX88+hcZaAi
	YqSaOmUkedlxSrKTt9mj1uqXfdWpGqA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796392917;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FDOeZ8oIoxhZlbMHQIwsiGMLjMrtLGnqyXZTtjZ0xc4=;
	b=2Tn3GJgZDwtL0dF5vP9uwgHzoDZb/KgITx5m/tumgc46yXCm6R6b8HCpPiDJ9zeOYSxXp3
	4+xXoaQjFUfX8ZDQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=nvVpuflY;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=2Tn3GJgZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796392917; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FDOeZ8oIoxhZlbMHQIwsiGMLjMrtLGnqyXZTtjZ0xc4=;
	b=nvVpuflYQFcFobaRyny7o3RWFYa8OgJLgPIynRtdNplyZdREgKpopey8ZvXQl++EUGAg+1
	0PZFC3c8QK0CwCjgLIuCctVw1kzRmeJ5la2/f6ZK8pN5gqxyqlbiCBsFm4RgX88+hcZaAi
	YqSaOmUkedlxSrKTt9mj1uqXfdWpGqA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796392917;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FDOeZ8oIoxhZlbMHQIwsiGMLjMrtLGnqyXZTtjZ0xc4=;
	b=2Tn3GJgZDwtL0dF5vP9uwgHzoDZb/KgITx5m/tumgc46yXCm6R6b8HCpPiDJ9zeOYSxXp3
	4+xXoaQjFUfX8ZDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id F3CD01352B;
	Fri,  4 Dec 2026 14:01:56 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id MaDqLtTHEmvIKwAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 04 Dec 2026 14:01:56 +0000
Message-ID: <93e128bf-1a81-4ff4-9787-d5187a4cc190@suse.de>
Date: Fri, 4 Dec 2026 15:01:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/5] nvmet-auth: reject negotiation when the configured
 DH group is not offered
To: Guixin Liu <kanie@linux.alibaba.com>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Nilay Shroff <nilay@linux.ibm.com>,
 Daniel Wagner <dwagner@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261202115856.2235187-1-kanie@linux.alibaba.com>
 <20261202115856.2235187-5-kanie@linux.alibaba.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261202115856.2235187-5-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 362F03389F
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	MX_GOOD(-0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[alibaba.com:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim,suse.de:email];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -13.50
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_140159_795405_AA43AF61 
X-CRM114-Status: GOOD (  22.29  )
X-Spam-Score: -0.2 (/)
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
> The DH group negotiation loop stores the first offered group that
> differs from the configured one in a local variable that is never
> used, so the controller keeps the configured group even when the host
> did not offer it and advertises a group outside the host's list. The
> fallback path is only reached for entries equal to the configured
> group, which defeats its purpose.
> 
> The DH key pair is set up for the configured group at controller
> initialization and is shared across all queues, so switching to a
> different group during per-queue negotiation would require regenerating
> controller-wide DH state. Instead, check that the host offers the
> configured group and fail negotiation if it does not, leaving the
> configured DH context intact.
> 
> Fixes: 7a277c37d3522 ("nvmet-auth: Diffie-Hellman key exchange support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
> ---
> 
> Reproduced in a QEMU/KVM guest with nvmet-tcp and DH-HMAC-CHAP
> authentication. The target host is configured for ffdhe2048; a
> TEST-ONLY injection in the test host (not part of this patch) makes it
> offer only ffdhe3072.
> 
> Unpatched: the negotiation loop keeps the configured ffdhe2048 and
> advertises it in the challenge even though the host did not offer it.
> Patched: negotiation fails with DHGROUP_UNUSABLE because the configured
> group is not in the host's list.
> 
> Regression without the injection (host offers the full group list,
> including the configured ffdhe2048): authentication succeeds.
> 
> Changes since v1:
> - Drop the fallback to another offered group entirely. Regenerating the
>    controller-wide DH key pair from per-queue negotiation races with
>    other queues using it, and falling back to the NULL group downgrades
>    the configured FFDHE security. Instead just require the configured
>    group to be offered and fail otherwise (Sashiko).
>   drivers/nvme/target/fabrics-cmd-auth.c | 30 ++++++--------------------
>   1 file changed, 7 insertions(+), 23 deletions(-)
> 
Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

