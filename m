Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8588F606A31F
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 05:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QiP6vGPt;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=eD1p4r0y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Subject:Cc:To:
	From:Mime-Version:Date:References:In-Reply-To:Message-ID:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4JzMR4xaBuipmmRMjeEVKIxvXzzIeXCdGyK2kjmCbfQ=; b=QiP6vGPtOJSM7+eAA4j4rHNh69
	I0XfOnKXRJcwC7Wb9JyVdlH33TG5SjBJIYfaGXgYf3Kj/H3UTEVpao4gFDaqaZlHq8CrsOVdJVXsD
	gsDWBG5WWJDIhqcc2ez5KAOGqHEC9eFNzZnOFlNR8Ill+nFkcDLcLsQiKnr66DzRLTOtatN6bVnhA
	oYhXKLKS03eHoforDbbIXuZwQA4xb2a2qbxDnfv9vawPaEKorlWTMaWfn4FXM5+SNfGfdrQRkxIIA
	f9hrfdyspK3O5oj+8pDY+NFUJeFgrme3CucJ70q1d5sv+78PD4aVCQG7g+cMyfmQNNCpabeyWqFcE
	hcH2XYiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJwZ-0000000H1Vb-2COV;
	Sat, 26 Dec 2026 05:03:47 +0000
Received: from mxhk.zte.com.cn ([160.30.148.35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjHC-0000000FESS-1RQi
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 13:54:40 +0000
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jw9Ms5FCbz8XrrJ;
	Thu, 24 Dec 2026 21:54:33 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798120473;
	bh=TuskE7roWRBc3foddCJERr/gM1sPCHpzzfPXpaeKVRE=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=eD1p4r0yZezl/phQQsTpe99ucN4m1aDL9JGx+nUnRAFK4ruvVx1Al4l1zj754EXtI
	 aBs9wimICoFRIGvDLD26Os0KgJHcuMHIqLykFyfFPN1HxHsQUVlRZg4mrufvTsZJEy
	 VASWO6OsmbxkXP28/rTkd2aP28IOueWdX9f3QIa4drpP1p9Y/ChUUXGiwxmnbzPbyg
	 qmQbE72jXoXXW7eG6b9gBYm8kRF2X1DdHQenV1CsyETMv3J75OQgBp6DzUxwM7xWqR
	 M+SP49VicOsyka4nZog2xB6uJ2NBQGb0dnGLMLauySAOcf6CGEfRq0SKalu3yfd+iH
	 l0o3ZnZXHUXEg==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl1.zte.com.cn with SMTP id 6BODsPae032866;
	Thu, 24 Dec 2026 21:54:25 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 24 Dec 2026 21:54:28 +0800 (CST)
X-Zmail-TransId: 2afb6b2d241461c-7bc22
X-Mailer: Zmail v1.0
Message-ID: <20261224215428682OhSohFYjuriTQuaIeTAPa@zte.com.cn>
In-Reply-To: <sashiko-outbox-285855@kernel.org>
References: 20261223170409914RGKb6BdVwpLfnSn8Ld5P4@zte.com.cn,sashiko-outbox-285855@kernel.org
Date: Thu, 24 Dec 2026 21:54:28 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <sashiko-bot@kernel.org>
Cc: <linux-nvme@lists.infradead.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSF0gbnZtZTogcmVqZWN0IGFuIGludmFsaWQgTlNJRCBpbiB0aGUgYWN0aXZlIG5hbWVzcGFjZSBsaXN0?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL: mse-fl1.zte.com.cn 6BODsPae032866
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Thu, 24 Dec 2026 21:54:33 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2D2419.000/4jw9Ms5FCbz8XrrJ
X-Bad-Reply: References and In-Reply-To but no 'Re:' in Subject.
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_055438_781729_843B51DA 
X-CRM114-Status: UNSURE (   4.82  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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

> [Medium] nvme: goto out on invalid NSID in nvme_scan_ns_list() removes
> live namespaces

Agreed.  I'll jump to free instead of out, so the trailing
nvme_remove_nsid_range() is skipped while async scans are drained and
ns_list is freed.  Entries before the invalid one have already been
processed.

> [Low] nvme: inaccurate Fixes tag and prev + 1 wraparound claim in commit
> message

Agreed.  I'll update Fixes to 4005f28d25cb and clarify that prev + 1 wraps
to 0 while max() keeps prev at 0xffffffff, with the repeated Identify
requiring a full page without a zero terminator.

I'll send v2.

Thanks,
Shao

