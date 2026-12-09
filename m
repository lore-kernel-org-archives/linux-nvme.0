Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4308606A32F
	for <linux-nvme@archiver.kernel.org>; Wed,  9 Dec 2026 14:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KrZOZRo9;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=tJgMES52
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Subject:To:From
	:Mime-Version:Date:References:In-Reply-To:Message-ID:Reply-To:Cc:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sZQPMqr9tkGix+s7jeSaOoaiy6mJXKe7mYdvQZYn/04=; b=KrZOZRo9gDn7SPMDdw6sGcDLii
	h5BVG2EN2SDExx/lrMm2XbKMDKs1AAR7DJr1S/g+lY9O0V4AT2Tc0w7cK/YAXjGEEalXFWB0NJXXh
	kfS4MNNvAAvWUyUuArj8anlM2PVUqdqXmOwx8xHBEKPOWmxbL1Dn8AblzHsEdf+rZmoB2VFwhKCOl
	hoU71n7uE0tuyDj9OTnIS8WMgUYR57CuzG87l5Vg5OjJ6LAZYLzISm5IgQLiqwxfvZ0/5BihY14+L
	q19/hiKRXPrGNUpG7UGen7WZ8NGQFp04HCNbE5tS12HAtFDJNUQ1W3RIVrKDL/kp9RNmK9aOuwIxq
	hNORrKDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIXq-0000000CFNm-1aJa;
	Wed, 09 Dec 2026 14:21:22 +0000
Received: from mxct.zte.com.cn ([183.62.165.209])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFFC-0000000Beeb-128S
	for linux-nvme@lists.infradead.org;
	Wed, 09 Dec 2026 10:49:56 +0000
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jkszY0bQHz5B7RV;
	Wed, 09 Dec 2026 18:49:45 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796813385;
	bh=Ul39iStEkBVg5uNelze7GDBtH+ARXABsHqKaQPsKJLs=;
	h=In-Reply-To:References:Date:From:To:Subject;
	b=tJgMES52AjvfgAWHMkrmx8kvhduZ2NHcH8gFxknHfJiXJlt5vvc8yEOGJ2xZ2fz8F
	 o47bvRB0wcj8s4CVHNMEhcWOhdpk9CCr2nxg4CnA5sYOfEWLwpuPK3jCEkYhUOzPOS
	 /Kyh8FUU39rAu6vynnWhlBw9XVq+3oIP0hApq/Uobw6VKbPOz/jBCrMtuiV0PPYn2/
	 6x5VWpCrpKZDuTyBh2U/BPlEFuAddHzM5iKu9bizVv/aL5JUbrfRXUGSvufq+FNfwa
	 T9T+cQop1qw8qZ7SNdA6ykHpxTt6bkCcXMZMn83NTGOygTKErOGUYQohr6YprDsjZ+
	 lu30PQKYoXFfA==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl2.zte.com.cn with SMTP id 6B9AniW1068412;
	Wed, 9 Dec 2026 18:49:44 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 9 Dec 2026 18:49:46 +0800 (CST)
X-Zmail-TransId: 2af96b19324a039-c468c
X-Mailer: Zmail v1.0
Message-ID: <20261209184946987IeUjLXzhAhmjdaHQqIU6R@zte.com.cn>
In-Reply-To: <sashiko-outbox-258535@kernel.org>
References: 20261209182622332_Wn2AQ2xdI76otVWY4ieY@zte.com.cn,20261209182625362SRTsczUoqeY1BSdPUbyYY@zte.com.cn,sashiko-outbox-258535@kernel.org
Date: Wed, 9 Dec 2026 18:49:46 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <sashiko-reviews@lists.linux.dev>, <linux-nvme@lists.infradead.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCAyLzJdIG52bWV0OiBib3VuZCB0aGUgcmVzZXJ2YXRpb24gcmVwb3J0IHRvIHRoZSBob3N0IHRyYW5zZmVyIGxlbmd0aA==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL: mse-fl2.zte.com.cn 6B9AniW1068412
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Wed, 09 Dec 2026 18:49:45 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B193249.000/4jkszY0bQHz5B7RV
X-Bad-Reply: References and In-Reply-To but no 'Re:' in Subject.
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_024954_656656_B440FD45 
X-CRM114-Status: UNSURE (   3.75  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
X-Mailman-Approved-At: Wed, 09 Dec 2026 06:21:20 -0800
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

> Should this call nvmet_check_transfer_len(req, num_bytes) instead of
> open-coding the length check?
>
> Separately, the commit message states that nvmet_copy_to_sgl() failing
> with NVME_SC_SGL_INVALID_DATA reports a retryable target problem.

Both are valid.  I'll use nvmet_check_transfer_len(req, num_bytes) and
drop the retry sentence in v2.

Thanks,
Shao

