Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B4EA606A31F
	for <linux-nvme@archiver.kernel.org>; Sat,  2 Jan 2027 08:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dPDfOAC/;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r3PFJiH/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cb/udjkwQdg9EMS0NFW+6qiuyeKYMCLKb1bh63YClQM=; b=dPDfOAC/cjt7w8
	7EJ1TkDOZiVt3CpJAyfvXf2uLpnasMj4GL9qk5+RQALCf/VhAXHTBQW+KCLJbA9xGwH+gXvBkjpUw
	3Hixiq4ruKjFTE/4V/OLdV22sYlt5cthcZTc5hRrOUKMuv6ts9GAPW5Tfjs2/byFo3zoYWDNkYw5b
	a1AkGZmeu8FVzSYq6A3qu+qOJs1oncxWIW4lQh8/alpnG4RH34Irg6mnV6evsZPAz2adwmpqnMJO5
	wwjlogUdXu2d8tJU7uupV2ybHUNRNAgzjA2hSuvkENhv6ExjvBt8g9McXYKFWteoZL21omlU7ox2F
	9XItJVUyh2hr7xRyvnRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjue3-00000002Fzp-3oHx;
	Sat, 02 Jan 2027 08:39:23 +0000
Received: from out-119.mta1.migadu.com ([2001:41d0:203:375::77])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjue0-00000002FzU-3ZRh
	for linux-nvme@lists.infradead.org;
	Sat, 02 Jan 2027 08:39:22 +0000
X-Envelope-To: linux-nvme@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=iM9dWVwKPA2hJ12Gzj6GgmauhA0xGfjY15SEv2B+C64=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798879155; v=1; x=1799483955;
 b=r3PFJiH/WKxGpE35+hzCs1JDPTRRkpdMt24rpS/40HIE2sBZKTZYUr1dJvr/Oyxff/wYtroE
 9SeGkOesNmd/pOO3LuocLo2OwnbBn1OI3uxAQfAwy+VTU5ooqdBAZkllLe2puDhMfSwmKT3XO41
 +TLsL6S1OFiT2hYEkbj4M4CE=
X-Envelope-To: linux-nvme@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 01489cb39ca2c71c;
	Sat, 02 Jan 2027 08:39:15 +0000
X-Mizu-Trace-ID: 01489cb39ca2c71c
X-Migadu-Flow: FLOW_OUT
From: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
To: sreeraj.kurup@linux.dev,
	axboe@kernel.dk,
	hare@suse.de,
	hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me
Cc: linux-kernel@vger.kernel.org,
	linux-nvme@lists.infradead.org
Subject: Re: [PATCH] nvme-auth: reject invalid suffixes in algorithm names
Date: Sat,  2 Jan 2027 08:39:00 +0000
Message-ID: <20270102083900.2668-1-sreeraj.kurup@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270102074630.2769-1-sreeraj.kurup@linux.dev>
References: <20270102074630.2769-1-sreeraj.kurup@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_003921_099690_E2E022B4 
X-CRM114-Status: UNSURE (   6.58  )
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

I have sent v2 of this patch, removing the unnecessary linux/sysfs.h include.

I initially added linux/sysfs.h because I assumed sysfs_streq() was declared 
there. However, Sahiko Sayed pointed out that it is declared in 
linux/string.h, which is already included indirectly in this file.

Therefore, I removed the unnecessary linux/sysfs.h include in v2.

Please consider v2 for review.

Reference:
https://lore.kernel.org/lkml/20270102080852.3162-1-sreeraj.kurup@linux.dev/

Thanks,
Sreeraj

