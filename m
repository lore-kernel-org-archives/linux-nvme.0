Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82464606A323
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 05:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jb8yMmkr;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=UIMRYrdf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Subject:Cc:To:
	From:Mime-Version:Date:References:In-Reply-To:Message-ID:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Rd3s8aAW2z53QNDx4fdXIsNmLwTwySBuS7a+czGTG0Q=; b=jb8yMmkrs9tkIQO+NAxvANbthf
	AzXGzG+HVnojkNejPa0IYmY8EnPtArIfF2mVlOYu8fFno2TmfHIvQpAiOv22oPgjoZA6UH4mytTqz
	7vKyOvs2Pa9na/7Mp3wQlW4gRVWoAzcpAmMIhx8kqpy/frGFvJk+nv2hI1YWAKO8LoAWWj+vUOENx
	JB/GZ5pgvRLTowI9H1JwVrOs3/02Qy8qTdbYXquqjgvHipBC8+ryLrpGjOZuICeSSRKvQVCNoZsZ9
	g+uEHzVL2lwEnhjcbjLRFBaKYcFCIgQnnjImCOFZG78GT2CTUaxJHgPdRdoovUHmRzbyHKgYKGERi
	9lA4dbng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJwZ-0000000H1VP-1Sys;
	Sat, 26 Dec 2026 05:03:47 +0000
Received: from mxct.zte.com.cn ([183.62.165.209])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgii0-0000000FBzH-1E8y
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 13:18:18 +0000
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jw8YZ5tr7z4xNt9;
	Thu, 24 Dec 2026 21:17:54 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798118274;
	bh=NXrUdgAI75XV2SJxbEvm5AqDSsK+23ZpcxEoXgGEQzc=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=UIMRYrdfM1e6aPAhVL9Mani8k5eP8wFx611aD7ApCX8XZNJgfpzIZ41mAI7jMZkBg
	 HY1QPPCv+OivQQlYdU1N+Y8XBh76IvXU+fejB9jntWvG2XKXM0E7SUGTfY26WRALQt
	 C6vtYtdRZ8ezbkr/nh9RRiHB4GQA1hdax8nJlXg+Q/I71vCIBKRAR+e4uAdV5sSJRr
	 4VvzBDJ2R4bpuwBBc8njo8BXEsas2U2alx8pwGP1/+400A7VEe4OQ8qX5qPnbjRmYE
	 cNg0zRRJ0BXXllIe9JHCZZXLifDTUsE2uovqlLbGxFnjL3B0hYADnuM7rXqbiattu+
	 aZAx91nUH2cNA==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6BODHo6f089250;
	Thu, 24 Dec 2026 21:17:50 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 24 Dec 2026 21:17:53 +0800 (CST)
X-Zmail-TransId: 2afb6b2d1b81233-4e866
X-Mailer: Zmail v1.0
Message-ID: <20261224211753926gx1S99WndfSJRtgMM0BcF@zte.com.cn>
In-Reply-To: <sashiko-outbox-285830@kernel.org>
References: 20261223164257850FhrlfCb2VnEF7xYHWfQuv@zte.com.cn,sashiko-outbox-285830@kernel.org
Date: Thu, 24 Dec 2026 21:17:53 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <sashiko-bot@kernel.org>
Cc: <linux-nvme@lists.infradead.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSF0gbnZtZXQ6IGNvbXBhcmUgdGhlIGZ1bGwgbmFtZSB3aGVuIHJlamVjdGluZyBhIGR1cGxpY2F0ZSBkaXNjb3ZlcnkgTlFO?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL: mse-fl2.zte.com.cn 6BODHo6f089250
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Thu, 24 Dec 2026 21:17:54 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2D1B82.001/4jw8YZ5tr7z4xNt9
X-Bad-Reply: References and In-Reply-To but no 'Re:' in Subject.
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_051816_876472_0C1FA674 
X-CRM114-Status: UNSURE (   5.02  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
X-Mailman-Approved-At: Fri, 25 Dec 2026 21:03:45 -0800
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [Medium] nvmet: duplicate check compares untruncated config_item_name()
> not subsysnqn

Agreed.  A subsystem's configfs name can be longer than NVMF_NQN_SIZE while
the stored subsysnqn is truncated, and discovery_nqn accepts up to
NVMF_NQN_FIELD_LEN - 1 bytes, so comparing against config_item_name() is not
enough.  I'll compare the new NQN against to_subsys(item)->subsysnqn and
reject discovery NQNs of NVMF_NQN_SIZE bytes or more in v2.

> [Low] nvmet: nvmet_root_discovery_nqn_store() can use strcmp() with
> new_nqn

Agreed.  With the length bounded, strcmp(subsys->subsysnqn, new_nqn) is
equivalent and avoids the separate strlen/strncmp scan.

I'll send v2 with these fixes.

Thanks,
Shao

