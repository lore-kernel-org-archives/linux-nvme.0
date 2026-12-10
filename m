Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D95F606A31D
	for <linux-nvme@archiver.kernel.org>; Sun, 13 Dec 2026 05:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eRjIYwxt;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=goqVaDZ2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Subject:To:From
	:Mime-Version:Date:References:In-Reply-To:Message-ID:Reply-To:Cc:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fxwZSSlE8HG6Sx/VBdQHCOnXZgZpleWcIM86HfIep50=; b=eRjIYwxt2TTj5PiQg7OOjWfIZd
	JTMfxsDuxZrlt+sk7hJQifdmWYsepPN1xWPRhvQU3qEy+2hquXA7bK36fWWuCs98Z+OpXH0u/NWia
	ZF5Jg7AUj2OLwnZUnF6nj5WMOx7Sflabtk7lQyR3iV88UPm6B/cQv92PxSN2akMdYvXuxgSL91Dsw
	gubHJgVKWo2ihdoNFU2rTD2dbVDTkw1apkSz4Slg/qcUzYO973CnqcBjmkRqlN6+/aJFhQ5FXRPEG
	Utcq/48a3+xY1FkS656Jv3eQ+RQi3eSbkWHU8QFbxZqRnSHMNa6MkGIhdUxTy24udH4AxcX0XTemy
	VArZx0tQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xccGd-00000003z6N-2gln;
	Sun, 13 Dec 2026 05:37:03 +0000
Received: from mxhk.zte.com.cn ([160.30.148.35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbd5a-0000000ExJT-40w9
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 12:17:36 +0000
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jlWtN3DLLz8Xrrn;
	Thu, 10 Dec 2026 20:17:32 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796905052;
	bh=uD/pco3QnwU6kHKZtTVgIpSFo1SGl0mOrzIFcLHHMhY=;
	h=In-Reply-To:References:Date:From:To:Subject;
	b=goqVaDZ2LXG++bDU7zvQ/t0w38JVUc7bPqAvl/x9MOEuXWSAb9yRir8zRmQYtPq2u
	 gcAdPOQuheu5zrkfTlAQ0anqbdHNtWku1UjKM/pZoHog+OnQNsocC9X7IK/LB1Pw4e
	 HdEnJfuTLdH52KI5JgTgEgKg5JsFM93JUIqEXU+o4RXtez7ob7Y888PqjBzmNRR1gQ
	 9cY2o+oabnpSCpDkWE9gPKk5/tUFXAzgJs/TowybVPxDYNdho5O/oSec1nVdqp/tnK
	 iNq6jWAVCXwSoErl/oYho8/He4t04/MZwKAcAP9kjd0i8l2FGUs83RhP7+tEaQC9v3
	 NFa3axHP66UFQ==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl2.zte.com.cn with SMTP id 6BACHN4f092648;
	Thu, 10 Dec 2026 20:17:23 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 10 Dec 2026 20:17:26 +0800 (CST)
X-Zmail-TransId: 2afc6b1a9856263-4803b
X-Mailer: Zmail v1.0
Message-ID: <202612102017264672Q0CKUcviAl-EzhBFaDdR@zte.com.cn>
In-Reply-To: <sashiko-outbox-258945@kernel.org>
References: 20261209221813508XoToKpfkxOEERQV7rRXNq@zte.com.cn,sashiko-outbox-258945@kernel.org
Date: Thu, 10 Dec 2026 20:17:26 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <sashiko-reviews@lists.linux.dev>, <linux-nvme@lists.infradead.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSF0gbnZtZXQ6IHJlamVjdCBhbiBvdmVyZmxvd2luZyBTTEJBIGluIHRoZSBiZGV2IEkvTyBjb21tYW5kcw==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL: mse-fl2.zte.com.cn 6BACHN4f092648
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Thu, 10 Dec 2026 20:17:32 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1A985C.001/4jlWtN3DLLz8Xrrn
X-Bad-Reply: References and In-Reply-To but no 'Re:' in Subject.
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_041735_536954_81AB7D39 
X-CRM114-Status: UNSURE (   4.60  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Mailman-Approved-At: Sat, 12 Dec 2026 21:37:00 -0800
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

> Should req->error_loc also be set there alongside req->error_slba?
>
> Does passing a non-zero length on nvmet_check_lba_range() before the
> zone alignment check change the status for unaligned SLBAs in the last
> zone?

Both are valid.  I'll drop the ineffective error_slba assignment and
pass 0 as the length to nvmet_check_lba_range() in the ZNS paths in v2.

Thanks,
Shao

