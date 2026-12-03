Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05026606A322
	for <linux-nvme@archiver.kernel.org>; Thu,  3 Dec 2026 07:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LrOpFFkh;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=K8EAeTMl;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=23NtR9E4;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=aW3bQS9x;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=x/jrkQ4Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kPLJUMPCVUnfxov5zsC+6V2rmK6bzF/HirPjJE873Zk=; b=LrOpFFkhZqzFy4
	F2hn4JHYiXKm1KeohwYA+CO5JAupobdIizyptoza6UbnlzNIZYwelnaiWOQZh0GGgqaZv4ihVwOig
	Vrv0Im9D6WctLO/UcfyfwhxHRvLZrBBPql+QxJh65wseO8hwWKpFw7ot8SHUFo/BX1IgvPDWjJTzu
	rIvzV2EDmHy3sRNZTphKI+hYmfsajqVIkA0oh2jOq1UVvO7iMcdeSzX7OHAhfLuTVtqrmsagj/btg
	koy8eO7dU93m2E8GtJaRekWskqJVFU7RBMtwwDWrqvveP/lwQ4v+CwPnBw9qxtrtHqxHApDu1FlV+
	IMJ/Hlupt5crL7ijObVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1gd-0000000Dmoq-3snF;
	Thu, 03 Dec 2026 07:57:03 +0000
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1gb-0000000DmoV-0Ura
	for linux-nvme@lists.infradead.org;
	Thu, 03 Dec 2026 07:57:02 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id CD41D5C72C;
	Thu,  3 Dec 2026 07:56:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796284619; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kPLJUMPCVUnfxov5zsC+6V2rmK6bzF/HirPjJE873Zk=;
	b=K8EAeTMlTpWHTBDGHN330nQAWx9BAa2TWhqRGeVqVfzyKqwx10DRapGaWNbZQhoR/Ti1e0
	0l+bmw6YNnJlTA7HJA9SdGYVXmaAiqGxO/gXgm72tjDyxBSkBBo5Xw3jyRzh7SBj0j2rRJ
	BEiWErxynkNIvYp25CPd10rQf2M4Bi0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796284619;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kPLJUMPCVUnfxov5zsC+6V2rmK6bzF/HirPjJE873Zk=;
	b=23NtR9E455qRthGsq7h5z1q6gqeZKMUrxqmpof6+5in3ZnnQA8+7LYMbLiWucfxrKu0VkN
	YaSYcOVxpn0TYxDQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796284618; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kPLJUMPCVUnfxov5zsC+6V2rmK6bzF/HirPjJE873Zk=;
	b=aW3bQS9xVqYCQ5rlrjLpQAqzozuld62y0Kq3hbbHwV6n6OX1yG3yjc/PlaPT6mIwYPDMN/
	uZpmGBN2MGqQBSV4GTP6hAOBGjzuJrCBH3zdV4jAVtVm0V7OULoJOk+2dx2m3qUzwRICsv
	DcFql9j2SQ7TjspFmWP/EZ2NsifFtQ8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796284618;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kPLJUMPCVUnfxov5zsC+6V2rmK6bzF/HirPjJE873Zk=;
	b=x/jrkQ4QZGUzZio5d/Zyyvgy6mnACEYA8frh2S78PucICGOW3jEefx3ReG5XfEeARXT/O+
	CtleXezpKSw+mjCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6EF39134F6;
	Thu,  3 Dec 2026 07:56:58 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id KmCBEcogEWv9fwAAD6G6ig
	(envelope-from <hare@suse.de>); Thu, 03 Dec 2026 07:56:58 +0000
Message-ID: <67ab1573-d33f-4189-90bd-72b26782f228@suse.de>
Date: Thu, 3 Dec 2026 08:56:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] nvmet-auth: select the configured DH group from the
 host's list
To: Guixin Liu <kanie@linux.alibaba.com>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Nilay Shroff <nilay@linux.ibm.com>,
 Daniel Wagner <dwagner@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261202034707.3844378-1-kanie@linux.alibaba.com>
 <20261202034707.3844378-5-kanie@linux.alibaba.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261202034707.3844378-5-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Level: 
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,alibaba.com:email]
X-Spam-Score: -13.29
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_235701_336812_9108031C 
X-CRM114-Status: GOOD (  19.73  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 4:47 AM, Guixin Liu wrote:
> The DH group negotiation loop adopts the first offered group that
> differs from the configured one and never assigns it, so the
> configured group is kept even when the host did not offer it, against
> the negotiation rule that the controller select from the host's list.
> The fallback path is only reached for entries equal to the configured
> group, which defeats its purpose.
> 
> Mirror the hash negotiation loop: record the first usable offered
> group as the fallback, then adopt the configured group when the host
> offers it. When falling back, regenerate the DH context with
> nvmet_setup_dhgroup(), as the key pair was set up for the configured
> group at controller initialization. Treat the NULL DH group as usable
> like the configfs dhgroup store does, and guard against unknown group
> ids.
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
> Unpatched: the target keeps ffdhe2048, a group the host did not offer
> (observed via the selected-DH-group print). Patched: the target falls
> back to the offered ffdhe3072, regenerates the DH context, and
> authentication succeeds. An intermediate version that changed the
> group without regenerating the DH key pair failed authentication
> (host response mismatch); regenerating with nvmet_setup_dhgroup()
> fixes that.
> 
> Regression without the injection (host offers the full group list):
> authentication with the configured group succeeds.
>   drivers/nvme/target/fabrics-cmd-auth.c | 21 +++++++++++++--------
>   1 file changed, 13 insertions(+), 8 deletions(-)
> 

Would be cool to have a testcase for that.
Otherwise:

Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

