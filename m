Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC58F606A322
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 08:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q1ffCUH4;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=WlSHAGMK;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pT6oI1Ob;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=WlSHAGMK;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pT6oI1Ob
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hMNTl2DIZK37nJrMlaql1B78ey9/Y2bY3R/uXd0DYbY=; b=Q1ffCUH4eH9lfB
	mMUSL7u7qiDURN4vrsc2zb2AHPM9FLYYpHT5VSvi4gsTzT/xMpSbXko0F8Ya9p2+LzCDFRf8EhAZD
	j/BX7zdGEb3e+F/9wA38pzPVGtUSEzBYoKFaUGdz+i4gfJgLr1sBh2sm7jPgCwmG9r/MDUkOa8yrS
	tZlMqgkz2WweCnZMfUiHyB2JLgOP9EarxqqOIYcUABbubcuzPG7iJ+ijQNZzcQhvOX91nWZfnnYUw
	p4ouyAYVxOFxJPcuPG22QtHy1iy7UJr80BAjQz1HsRSBRcdtEoRxw4jGSk/NV9jQv5IMJkXW0oTDf
	WiYJr7NRU8uT8Jm6WBBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTwX-00000004tZ2-0o93;
	Mon, 07 Dec 2026 08:19:29 +0000
Received: from smtp-out1.suse.de ([2a07:de40:b251:101:10:150:64:1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTwT-00000004tYd-3cPj
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 08:19:27 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 111613EE3A;
	Mon,  7 Dec 2026 08:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796631564; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hMNTl2DIZK37nJrMlaql1B78ey9/Y2bY3R/uXd0DYbY=;
	b=WlSHAGMKX6RXX0sc15D1k5L37VUZCNU5HeE6aA/4Xc5QPcsTBSdOZPYDX0Ecj2XSHcu9H3
	VmsMo2U2xvSMQyQhZOrr0xIrDQ/L3z2pvTK2onT28ffFZR9WYvEnEmXu8RwGBjyT5izmLL
	XhgQcnn4kwZGHY0DqGZDE40+eH+ymM0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796631564;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hMNTl2DIZK37nJrMlaql1B78ey9/Y2bY3R/uXd0DYbY=;
	b=pT6oI1Obb9SUXrxMdavoGKaEaJDkBPMF/pva92yKhTf/QzDbo0y9vxPlW7JXZRE8BDLAmY
	sOWOWLQMOWduAQCQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796631564; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hMNTl2DIZK37nJrMlaql1B78ey9/Y2bY3R/uXd0DYbY=;
	b=WlSHAGMKX6RXX0sc15D1k5L37VUZCNU5HeE6aA/4Xc5QPcsTBSdOZPYDX0Ecj2XSHcu9H3
	VmsMo2U2xvSMQyQhZOrr0xIrDQ/L3z2pvTK2onT28ffFZR9WYvEnEmXu8RwGBjyT5izmLL
	XhgQcnn4kwZGHY0DqGZDE40+eH+ymM0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796631564;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hMNTl2DIZK37nJrMlaql1B78ey9/Y2bY3R/uXd0DYbY=;
	b=pT6oI1Obb9SUXrxMdavoGKaEaJDkBPMF/pva92yKhTf/QzDbo0y9vxPlW7JXZRE8BDLAmY
	sOWOWLQMOWduAQCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A7EBC134C6;
	Mon,  7 Dec 2026 08:19:23 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 7w/EHQtsFmtEZgAAD6G6ig
	(envelope-from <hare@suse.de>); Mon, 07 Dec 2026 08:19:23 +0000
Message-ID: <2ac1482f-6942-45b9-958f-534c98504cc8@suse.de>
Date: Mon, 7 Dec 2026 09:19:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 1/1] nvme-tcp: expose per-queue socket addresses via
 sysfs
To: Nilay Shroff <nilay@linux.ibm.com>, hch@lst.de, kbusch@kernel.org,
 dwagner@suse.de, sagi@grimberg.me, chaitanyak@nvidia.com,
 gjoyce@linux.ibm.com
Cc: linux-nvme@lists.infradead.org
References: <20261207063703.2323255-3-nilay@linux.ibm.com>
 <20261207063703.2323255-4-nilay@linux.ibm.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261207063703.2323255-4-nilay@linux.ibm.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -13.29
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_001926_052629_2F525797 
X-CRM114-Status: GOOD (  12.76  )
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

On 12/7/26 7:36 AM, Nilay Shroff wrote:
> Add a read-only per-queue sysfs attribute named "address" to expose
> the socket addresses associated with each NVMe/TCP I/O queue.
> 
> The attribute reports the socket's peer and local endpoint information
> using the following fields:
> 
> - sip:   Local transport address (IPv4/IPv6). For IPv6, appends
>           %<scope-id> if used for connection.
> - sport: Local transport service identifier.
> - dip:   Peer transport address (IPV4/IPv6). For IPv6, appends
>           %<scope-id> if used for connection.
> - dport: Peer transport service identifier
> 
> The attribute is available at:
>      /sys/class/nvme/nvmeX/queues/<qid>/address
> 
> Together with the existing per-queue "io_cpu" attribute, this
> information helps correlate NVMe/TCP I/O queues with network stack
> components and tune their interaction, including IRQ affinity,
> RPS/RFS, XPS and NIC flow steering (ntuple).
> 
> Also, document the per-IO-queue "address" sysfs attribute in
> Documentation/ABI/stable/sysfs-nvme.
> 
> No changes to I/O behavior are expected.
> 
> Signed-off-by: Nilay Shroff <nilay@linux.ibm.com>
> ---
>   Documentation/ABI/stable/sysfs-nvme | 25 ++++++++++
>   drivers/nvme/host/tcp.c             | 77 +++++++++++++++++++++++++++++
>   2 files changed, 102 insertions(+)
> 
Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

