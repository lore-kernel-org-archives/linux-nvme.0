Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E71606A331
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 12:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qLLC4aH9;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=gHLClGlq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Subject:Cc:To:
	From:Mime-Version:Date:Message-ID:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uDFg/JDDAAXISRMrU5J7E8aa1iMbKDUBajnFSh/3Qms=; b=qLLC4aH99emZ18jBBF7uY2MvDy
	Yd4pmVaox0utjmv3tDCwvmB7drEXvYtgoTvcmtQy3DywWYSlOYX5WB2E5M1w0HU+gwjFNF9laam0l
	0AZmc0rTlKPktSjRgHgD5Htm0H72iaynDmysbyV9bJcfV7tt69nolbLgwQXfJXnpNAS6ICMZnLNED
	KftKgui/izh5+PwziZm6valPfJ9agAxx23W9aWMoSnMxJaxpCqIjUzdJ3jrGZLBe5JB43X1mv5F/p
	O2+PNWf7IPNYVamzZ4lhLC+cK4voSG8h1C6rcC++bTRsQwvC56NNARb/aXRiAIh9KKw3AbdGLBbHZ
	a40qRfsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcte-0000000EvDd-3ZHi;
	Thu, 10 Dec 2026 12:05:14 +0000
Received: from mxhk.zte.com.cn ([160.30.148.35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbctZ-0000000Ev0l-3qhh
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 12:05:12 +0000
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jlWbq56XMz8Xrrc;
	Thu, 10 Dec 2026 20:04:55 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796904295;
	bh=4nuUhqDXVUp83Gw2PMWUyPKIldxk/wGIuvjn/hKIvX4=;
	h=Date:From:To:Cc:Subject;
	b=gHLClGlq0rh1OSJRoqpSQKKawxY9SrxNTZY/XYdAcUqN8dxgvqeKYJQ5uDEj0own0
	 H2XZNax6tj905FL2XCGp3J1IpyR2UDaG3QzRADcgl0qnrEtXw9esGbUL3goPctzb7s
	 +NoT2RyB9CZ7+NQjjYeHW+eV6Uc3kDW9V2B+yH4mvMOZKxYOJqiKqcjmRpd1MfewAz
	 6YMeEqJEZfqJjnf2mPWtdc4wovUR+jYdQgt9TKE6bKQsK8jS6AIjIwqApSYx6WOlzI
	 YPjZd/3jAqJ0wseMvDg6wEgdGLr7U+sW3ZuNuunH9uNlJDNt2OK+nmGF8ww1UzQhQ6
	 F35fEdqG0g/tQ==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl1.zte.com.cn with SMTP id 6BAC4kKU069261;
	Thu, 10 Dec 2026 20:04:47 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 10 Dec 2026 20:04:50 +0800 (CST)
X-Zmail-TransId: 2af96b1a95626cf-3e4b1
X-Mailer: Zmail v1.0
Message-ID: <2026121020045001645aP2E9TMDXIRBK7EzwvE@zte.com.cn>
Date: Thu, 10 Dec 2026 20:04:50 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIHYyIDAvMl0gbnZtZXQ6IGhhcmRlbiBwZXJzaXN0ZW50IHJlc2VydmF0aW9uIGNvbW1hbmQgaGFuZGxpbmc=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL: mse-fl1.zte.com.cn 6BAC4kKU069261
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Thu, 10 Dec 2026 20:04:55 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1A9567.000/4jlWbq56XMz8Xrrc
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_040510_143939_6882DA33 
X-CRM114-Status: UNSURE (   6.15  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is v2 of the series.  Patch 1 uses nvmet_check_data_len_lte()
before nvmet_zero_sgl(), so the status is selected by the helper for SGL
and PRP commands and a rejected short read does not touch the host
buffer.  Patch 2 also uses nvmet_check_data_len_lte(), so a report
larger than the host buffer is rejected while a host buffer larger than
the report remains valid: 781066 ("nvmet: zero the reservation report
tail beyond NUMD") zeroes the tail, and v2 keeps that behavior.

Patch 1 carries Fixes: and Cc: stable (the defect exists since v6.13).
Patch 2 is malformed-input hardening and does not carry Cc: stable.

The series applies to next-20261204 and passes checkpatch --strict.  The
nvme-loop A/B was run on ubuntu01 (10.57.165.8, QEMU 4.2.1 TCG, gcc
10.5.0): patch 1 keeps the full read count=2 after a short read; patch 2
rejects a 4 GiB NUMD with status 0x600f and preserves the larger-buffer
tail zeroing (4096-byte buffer: status 0x0, tail zero).

Shao Mingyin (2):
  nvmet: reject a short PR log page read without consuming the entry
  nvmet: bound the reservation report to the host transfer length

 drivers/nvme/target/pr.c | 6 ++++++
 1 file changed, 6 insertions(+)

v1: https://lore.kernel.org/all/20261209182622332_Wn2AQ2xdI76otVWY4ieY@zte.com.cn/

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9

