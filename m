Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BA45606A336
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 09:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QN9ovddY;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TlLMwlBN;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XndAHJT0;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TlLMwlBN;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XndAHJT0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:From:Cc:To:MIME-Version:Date:Message-ID:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JfAfK6AexJBv0eMpOXUuLnRxy/vddTvaZTzc5a/VcvE=; b=QN9ovddYZbmZmPBAP0eJToGl4g
	OEU4ZLE6klxYp/mcQ7c9tHWKGBzArF+aFESsEr1zHWQtU1aIoEbwtocL8cBYLMbQDAyKe/yUs8FU5
	Dk7qrpjBDHNQwPlCddIzOWJkLpafMeMukTQhYSoiZdYSu7H4sabFWFZXl+Lb/3sdkpVmpB+3Jb+HE
	JhQVkOu9pYRmQy96oudx0B9N2w+A+m9lZXuCdaGl2xilBbZCzF0opLRl6rWxCc7fu1yPM/9KZQela
	NiSEWzpJkJFiSDF0R86ABVgamxSB52bMCkN47PD6xN78yScA6/kLQuSAxe7MCJg/Aj+0gUohnpXLs
	Gq03I8zQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUi7-00000001uhV-3iWj;
	Fri, 18 Dec 2026 09:57:11 +0000
Received: from smtp-out1.suse.de ([2a07:de40:b251:101:10:150:64:1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUhg-00000001uTb-0WgX
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 09:56:50 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 11C4222379;
	Fri, 18 Dec 2026 09:56:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797587802; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=JfAfK6AexJBv0eMpOXUuLnRxy/vddTvaZTzc5a/VcvE=;
	b=TlLMwlBNr5qx5TxhOZBirSKj1R73gKdouPx+QQO6NiDs3CA7gr8ohRAPZAbtY9VEUa4g6z
	jd6mZmNc2w2ApSvaxxWT5aO9FyJ7prkZmexOoAswdOylvNA5dKvGNCRXwv4qb+vMhLV1Ir
	scxyZaMagcQesK7V9rbZiwi4FsGU//A=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797587802;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=JfAfK6AexJBv0eMpOXUuLnRxy/vddTvaZTzc5a/VcvE=;
	b=XndAHJT0/q0Be7tJNKB/c+my/nBsadIIDVvZbA+tSECKPiEiKir88ESe0TKxs68HpfMI8x
	BO4wvQbcyKvnMQAw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797587802; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=JfAfK6AexJBv0eMpOXUuLnRxy/vddTvaZTzc5a/VcvE=;
	b=TlLMwlBNr5qx5TxhOZBirSKj1R73gKdouPx+QQO6NiDs3CA7gr8ohRAPZAbtY9VEUa4g6z
	jd6mZmNc2w2ApSvaxxWT5aO9FyJ7prkZmexOoAswdOylvNA5dKvGNCRXwv4qb+vMhLV1Ir
	scxyZaMagcQesK7V9rbZiwi4FsGU//A=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797587802;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=JfAfK6AexJBv0eMpOXUuLnRxy/vddTvaZTzc5a/VcvE=;
	b=XndAHJT0/q0Be7tJNKB/c+my/nBsadIIDVvZbA+tSECKPiEiKir88ESe0TKxs68HpfMI8x
	BO4wvQbcyKvnMQAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C6E041348F;
	Fri, 18 Dec 2026 09:56:41 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id xiXrLlkDJWsQbAAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 18 Dec 2026 09:56:41 +0000
Message-ID: <cfebe59c-0dee-4af0-8970-3f66e43ff135@suse.de>
Date: Fri, 18 Dec 2026 10:56:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "lsf-pc@lists.linux-foundation.org" <lsf-pc@lists.linux-foundation.org>,
 John Garry <john.g.garry@oracle.com>
Cc: "linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>,
 "linux-scsi@vger.kernel.org" <linux-scsi@vger.kernel.org>
From: Hannes Reinecke <hare@suse.de>
Subject: [LSF/MM/BPF TOPIC] How to move forward with the NVMe/SCSI
 multipathing integration
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Score: -13.29
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.997];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	ARC_NA(0.00)[];
	TO_DN_EQ_ADDR_SOME(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Level: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_015644_355879_08E0C37B 
X-CRM114-Status: UNSURE (   4.76  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

John Garry has put a lot of effort in implementing native SCSI multipathing:
https://lore.kernel.org/linux-nvme/20261108204733.557995-1-john.garry@linux.dev/

The overall idea was to implement native SCSI multipathing such
that eventually SCSI and NVMe multipathing could be merged.

But response to that patchset has been ... muted.

I would like to discuss if SCSI native multipathing is something
we as a community would want to do, or whether the current dm-based
approach is 'good enough'.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich


