Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1527606A31A
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 05:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uDO7qLyy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scgADOnV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FhuX5l2hE+88i/7WqBW44DHPfHar+BLCe0Nuz731Su8=; b=uDO7qLyyE5Ridz
	cPMYazzHCCJlfLccytsMgmw0B3cZTkj6FTSmitNXe2qekRHe0CVK/P2nk2EJWgXLY5Z8g3xooWLuV
	Q9yhS149JSlvCpGQZ1n2/mjfqY4BJpYd9hh3rPhKsFpNEt1N1rnj0BC7QYNvgr8xGIVsnx4eYqKhI
	72h+TVRUQ8T8n6RLDSID4WcaxrfWHGYcnwCKWS395ZUB0OhUuHWU0BoQk49ZJN34XDqm1+F7FY1B3
	BjspLHFEr6mRsf1M4EqPBHr8jBtn0Mpeyh5SYYS0PeCS9i8CkcOt7+P3bfIjsxSh46RuulvturNTm
	XbTrF39qxw9mXn120TQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsRL-00000009kZ1-4BsN;
	Tue, 22 Dec 2026 05:29:36 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsRI-00000009kYh-31bG
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 05:29:34 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-38a2a394335so571855eec.1
        for <linux-nvme@lists.infradead.org>; Mon, 21 Dec 2026 21:29:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797917371; x=1798522171; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FhuX5l2hE+88i/7WqBW44DHPfHar+BLCe0Nuz731Su8=;
        b=scgADOnVbsApid/+OmuJZUFq4SOK/15zWLy3iIwgPmvsKPHTF17MYw2dQONTtrrdbn
         evvVA9AeMmJUJPtF89Ft26RjjFsTkCNjuuZlJuHrYjy7izcswkrB+qb7nWvPqI7uLdrv
         33hvZtLph6M9WlBfwbEIKqGYyphhH5doQSj7+ftv0Ttd1nDVGUUxthoMJ6HmNTB6X8nq
         FaOI/pd5viM0NlXuYRb9r+oZbmvy3SLtcn303OQzBIj/jTl3sNkOgMpgzY2EO80CQv3Y
         53v+nqkJaJZ8xkDhSBpzCJz+dTsVVV9LuJo3Ew2xhA4smGrJNhZdRgv2dUy9rEZbEcsX
         DtVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797917371; x=1798522171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FhuX5l2hE+88i/7WqBW44DHPfHar+BLCe0Nuz731Su8=;
        b=ppFhyXTsE7BxU45hzVhB9zuodC4IARanm0a25wS07fdHWZx+zAeB+AaOMjOgdV+JAP
         /rx1CGK2lDu1NegRxllT8nq1i/yOUA9UYFFXHyVHqQndC/sE7s8u9Xj6sIpY19ILwG1D
         q3w2s7DnKh4nOjbKkxeQPXeMtWeb4eh/AyDTcTympoENua7M7T3zMpN/DtOHDmLs4yU5
         QPNCFlqx/7sOgmG99Z0KvY+JB1TaFKmHbraO8ooEsaI+O9sZVgbPqt93bGNHJ3xi41Rz
         QdggpZj9hUmfmoYHBGW46OuZYxkcXIQGHrGHOGOLNZGIN6u3QURIu8xjws49eUEt1+Uu
         RmeQ==
X-Forwarded-Encrypted: i=1; AL+hErGyyokeSJJNud/mNYp1Dpx7N4mP1fchrWISb8F6AZwCkYfzS/lnNzBzd5N7MeAOE3q4cSLo7Pkw6wA/@lists.infradead.org
X-Gm-Message-State: AB4q+uHs09Bg5B3VvVSUgKLWSG39XonHklweommDTBCBeBCCv31ntTOP
	N0v06k21sRcpGnxyYfepyRblm6LduOM0WGNdHQJ4i/lfY8lu856/jo9M
X-Gm-Gg: AZFdTZcb7SB0JAHnqTHnpcSGfnIEveP1+DlFwqTMKUsX+q1SzuEO5zkB0fvSALKleQY
	3CDXuXcxlVmpKnsmWPZuU58pZvishzaU6WZjG/sXj+A3qpaVt86dzaud5XY1Hs8MZKfNZMKdzSa
	wLz7DR7otj0aXqzfv6kM8S+QvmowwFwSVC7UxbAHGED5QEO51FN1JPm4qexduIZ4YDNBGWfPo3l
	pgqyp/qJIl572/zoekiVKmyiXx+pyv4G2DFD665bgTEjceK2Hz6c2pub6v06tc8yBVRCf4//G1L
	cTgmg2p1Gcfips9BHlItJawYAQgcJJQpvhgxO6lpFbI3CUDE+O53ktj46JNSZYQO3xK0Gr8oHRE
	GPeq6gYPt7PHETvLLf5BqNetfN7mBBCpC5iUn1NYD2WgE86JBR7HAGt4sP3CRedn8FOvyIoBp4h
	LHvFo3meLwtt9rSHSRB72HXgBEFNmDGRvD2BnR2TV90r20aQ3wL63+0EzE4/SAE/lLdPzPg9lBJ
	9ATIxL+E8ivWBy27IWW4mjKzT7861T6GuugtdEazdrSys9gFfdIC4UyuHeXQahnO7mNtG5hHJ3/
	QIu2LtGR3P0lePWosqP4R2GKMrW7NRpfUqGXrMY2pnnNXbUDt9eyS/WvULOVTfjWX7HN5FeA9oY
	s72mJRPhHtgjuqUyWViBSSplUX021Ct336IF9iHV7lJj3hFFQ7aFJ
X-Received: by 2002:a05:693c:88c8:20b0:387:13e7:d0bf with SMTP id 5a478bee46e88-38b182a903fmr785060eec.12.1797917371368;
        Mon, 21 Dec 2026 21:29:31 -0800 (PST)
Received: from greatness.localdomain ([117.205.38.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm30135612eec.10.2026.12.21.21.29.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 21:29:30 -0800 (PST)
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
To: zwwe1f@gmail.com
Cc: hch@lst.de,
	kbusch@kernel.org,
	kch@nvidia.com,
	linux-nvme@lists.infradead.org,
	mszeredi@redhat.com,
	sagi@grimberg.me,
	viro@zeniv.linux.org.uk,
	Soumyadip Saha <soumyadipsaha1990@gmail.com>
Subject: Re: [PATCH v3] nvmet: use vfs_getattr_nosec() for the size and block size of file-ns
Date: Tue, 22 Dec 2026 05:27:24 +0000
Message-ID: <20261222052724.119127-1-soumyadipsaha1990@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221-nvmet-file-blksize-v3-1-zwwe1f@gmail.com>
References: <20261221-nvmet-file-blksize-v3-1-zwwe1f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_212932_765103_C7DDD0A4 
X-CRM114-Status: UNSURE (   9.53  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 21, 2026, Chung-Wei Lan wrote:
> -       ns->blksize_shift = min_t(u8,
> -                       file_inode(ns->file)->i_blkbits, 12);
> +       ns->blksize_shift = min(blksize_bits(stat.blksize), 12U);

I hit the same "invalid LBA data size 0" with a file on overlayfs and
posted a similar fix [1]. Tested v3 on nvme-7.5 (aa83af9da4f6) in a
virtme-ng guest with nvme-loop and a 64 MiB file on overlayfs over
tmpfs: the namespace now shows up with a 4096-byte LBA format, and fio
randrw with 4k O_DIRECT and crc32c verify passes.

One concern: as the table in the changelog shows, this also changes the
LBA data size of namespaces that work today (vfat and exfat 9 -> 12,
XFS with 1k blocks 10 -> 12, loop with buffered_io 12 -> 9). A host
that already has data on such a namespace, e.g. a GPT at LBA 1, would
see a different block size after a target kernel upgrade and no longer
find it. Would it be safer to keep i_blkbits when it is non-zero and
only fall back to the getattr block size when it is 0, so existing
namespaces keep their format?

For the overlayfs case:

Tested-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>

[1] https://lore.kernel.org/linux-nvme/?q=s%3A%22don%27t+export+a+zero+lba_shift%22

