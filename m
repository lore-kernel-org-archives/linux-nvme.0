Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA4A606A321
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 12:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YGhAbTp+;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YdsrOQgS;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GymHX9f/;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MtFeSIpc;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qNDv7T0n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qm3maLeE9K1Z0eCX1vfpDJFO0hfYJt4jXXrMypMcoiQ=; b=YGhAbTp+bDC6QO
	qIRBtrzpjYYC2Qp4ssJJSljzh7I+yMk/H0MpC0mnEsUtwpi55365Ih6SG9BMy5po+CmcTa7WZSSIw
	FJTOvS+94/l6WTLO8c3hPl2Fnjz6Av/8Gbss1uipo3bfwani2SzYeMx1qcwigaTrC0QLTT+A1m1eE
	XpKl/UfE4nACi2GY1hmxO+BeY4A4D2GnQIIbL4o8/iOwqYYUn4vpRtMTi25Ej+1IiMXOo0q31vro/
	vTPmO5G7paFbXGB5cx5Mv3ikMJSlSAxnhd7QHoCfbmqcZQ+omD0r1FbCRUGWHoYm38UKWq1mXxsfk
	5mTRjp1xi02B/k+EfHgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdo0l-0000000DhOr-1B9f;
	Wed, 16 Dec 2026 12:21:35 +0000
Received: from smtp-out1.suse.de ([2a07:de40:b251:101:10:150:64:1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdo0i-0000000DhOC-1qoO
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 12:21:33 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 80270222B4;
	Wed, 16 Dec 2026 12:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797423690; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qm3maLeE9K1Z0eCX1vfpDJFO0hfYJt4jXXrMypMcoiQ=;
	b=YdsrOQgSVym7ncNNMpJM/1Y4Iax6NeZs0tZJUQORgJGh8/A3jTbXXK6QySKxZNGSZwmddL
	Q/J6HaI6+q/4tY1lmw8xxlibLDy8yqzcJr9PNU1+xnt6FhJ5rH/k8+l3ejVhj5IASI/Ye4
	4LK+hsi9iJY0Kn1EGNqwPEcBNykYci4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797423690;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qm3maLeE9K1Z0eCX1vfpDJFO0hfYJt4jXXrMypMcoiQ=;
	b=GymHX9f/4MK7O7Qh7WdFNEWVuXAFq8Ol+IwtjgQ0gH27ajI/9WEleX+63y5hwNuxBvK6f8
	9SwVF5HrUOWX4aCg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797423688; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qm3maLeE9K1Z0eCX1vfpDJFO0hfYJt4jXXrMypMcoiQ=;
	b=MtFeSIpcsKM0qMzrmKmuv85ikqGW7hsh+fT16iMkpengNigRa/H+0q9o5eP+XEtFXa76mR
	cdOC5h7XHzeBdL+Dtz08Bh+E9Mr3vmila9yT3TNt5FbeS7FDXrdMeuQ3bwgbKkqTp8Z4es
	GNYW8FG8L7TIqA6HKBTzPbdvDSj3RIA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797423688;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qm3maLeE9K1Z0eCX1vfpDJFO0hfYJt4jXXrMypMcoiQ=;
	b=qNDv7T0nAPw/27TRovvHoik6OYDZHI1YEK8xCNxpsvaxp0SEgdfBvU0mfLm6Ed3mY87406
	HqdHh2vsRoqSD/BA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2202213505;
	Wed, 16 Dec 2026 12:21:28 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 892nBEiCImtpIQAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 16 Dec 2026 12:21:28 +0000
Message-ID: <69b0466f-6c19-4c74-9305-743f0356f3ae@suse.de>
Date: Wed, 16 Dec 2026 13:21:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] nvme-tcp: stop sending after a truncated PDU
To: Chris Mason <mason@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Sagi Grimberg <sagi@grimberg.me>, Christoph Hellwig <hch@lst.de>,
 Jens Axboe <axboe@kernel.dk>, linux-nvme@lists.infradead.org
Cc: David Hildenbrand <david@kernel.org>, Josef Bacik <josef@bacik.io>,
 Hannes Reinecke <hare@kernel.org>, linux-kernel@vger.kernel.org
References: <20261214113736.31744-1-mason@kernel.org>
 <20261214113736.31744-4-mason@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261214113736.31744-4-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Score: -13.29
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.998];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	RCPT_COUNT_SEVEN(0.00)[10];
	RCVD_TLS_ALL(0.00)[];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MID_RHS_MATCH_FROM(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	URIBL_BLOCKED(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Level: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_042132_630173_360D5FA6 
X-CRM114-Status: GOOD (  17.90  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 3:31 PM, Chris Mason wrote:
> nvme-tcp corrupts data on disk if a send fails in the middle of a PDU.
> 
> A send can fail while the connection is still up, e.g. if kTLS can't
> allocate a record. nvme_tcp_try_send() then moves on to the next
> request, which the controller treats as the rest of the truncated PDU:
> 
>      nvme_tcp_try_send()             /* write */
>        nvme_tcp_try_send_data_pdu()  /* announces 64 KB of data */
>        nvme_tcp_try_send_data()      /* fails after 16 KB */
>        nvme_tcp_fail_request()
>      nvme_tcp_try_send()             /* next request */
>        nvme_tcp_try_send_cmd_pdu()   /* stored as the write's data */
> 
> The fix used here is to stop sending on that connection and start error
> recovery. Do the same if an H2CData PDU fails before its first byte,
> because the controller keeps waiting for that data.
> 
> New I/O waits for the next connection, so that it doesn't use up its
> retries. Error recovery can't start while the controller is connecting.
> If I/O is waiting then, the connect attempt fails after the I/O timeout,
> as if the controller had stopped responding. That delay is new for an
> unsent H2CData PDU. If no I/O is waiting, the next request on that queue
> fails and starts recovery.
> 
> Fixes: 3f2304f8c6d6 ("nvme-tcp: add NVMe over TCP host driver")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
> Notes:
>      v1->v2: use WRITE_ONCE() for wr_enabled, and merge two if statements.
> 
Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

