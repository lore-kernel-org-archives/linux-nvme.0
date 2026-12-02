Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E27606A31A
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 15:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qLTKrb6U;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKTtluuH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WUXH3nVEVtoQ7gSfOyoNGbi0LdPuXIs70QMuZLTwM2M=; b=qLTKrb6UdrSC+5hTfaV/b2pCj1
	6IdIt+koF0DHNERMJaQEwQ5Qdr1qna3CO4RnlXle35fyclnALO+qJDORK/I/yd9H+sNA8Dumk08mV
	so7YQ6BHoR1p57MJpr/Dn47ccMuFBVRJJhfdFqqaeLu5EXMQ5O33LKEidObJUoh4NLjuQ3HdDeYKg
	V7a7xzseTrNvNSlueuedbbbsLA0FAuDTuToH/lWgPAZUx0eU9lsvp1Q9zFdfo7ZL1yLbvaVEY7l88
	sl87W1nnCc7Oy9fdYhXL5Yhzo1yo7gAkTVUTlE9VDVo5FO+WkH8Jn/Qb4gJblqa5Y45i8bNgCZxui
	TbDw6CwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmi1-0000000C3D5-3GXs;
	Wed, 02 Dec 2026 15:57:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmhz-0000000C3Bz-0qAy
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 15:57:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A40076187F;
	Wed,  2 Dec 2026 15:57:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796227046;
	b=Y95soWjchAZhJXBJ41SSdIvNsD1o4/D067qwySPsWOmNqBQjWD3qtXWM9m7pqNnsrVf8
	 giL1daQ0W1LrV01irK5EU4wE89YggFuVnG0ODpUJcaTIHPqFvYr/YZzbVbvFURDlXIh8k
	 fPe655RafOKceK4gC08IE61oS2u6+PSKgr1GO5jL4tZSYG+XRvBwH+aFZ6nWBN28gNj5H
	 kprBzWYjA2sieakr9pZ9TZycVQmIxAoszyTnyflqCTxnzz6sGvwD2c5ZciRzoAEi4+D1/
	 WJiDu/h4oRwrwwE3A/TKtG/k89ek4FpHB4GwxJdyBAoc1dNYURiOnrHTrydx9d4wQoA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796227046;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WUXH3nVEVtoQ7gSfOyoNGbi0LdPuXIs70QMuZLTwM2M=;
	b=fSa0Qnm380rqVDUkP0RhS/Tq1i5cioqGxMj4jBgLTqa6J04sr7MqS3/uRbRzqXAlXpNR
	 zrzaXmM6H4pvTfQPbdRGGwoap0U/9VaNUMAqw1FWCWbldche7lI6bqsZogo8B6po0YHN3
	 xqj1zy5VhDftdPFUGSuFK6o+2IgcbsOQ+WsbV77pKOUf2DOtHXi8ebmsvkaLDspGBw4nI
	 x6Bia9fWqyrE4qX6N0s6Hjj26z5Y1xKRbQ13ydzCnUegbpdIOoMYnhP2luljvC2eJ9Ne3
	 zt8QCDusqnH7Zliay+GxtxbH9lixI/2Za1rBokNsLZfFsPnVQiMRDz+NrsmRCpErOJA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 029B31F0089B;
	Wed,  2 Dec 2026 15:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227046;
	bh=WUXH3nVEVtoQ7gSfOyoNGbi0LdPuXIs70QMuZLTwM2M=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=KKTtluuHXPFbcIxkMTrDF2S4xwDo9k5IFJ+hBvPFLX8wWzHRodkBIOjqI1uqXjFjn
	 xZyCI8iBVB4Du2b+Frl1ZOjOn6v6vykUIWlcZuRuDTAK5oLdQsJOaOU0FZslXtP9oK
	 O94ZeoTbi2O4ay074HeC9gTWHqHybnSdkB8ccWczeDVWJwe0KsqQXQ/4VCuufY5ne4
	 v3ddJ5on53R7Dvl7vZJ15l0ueoqyjaZMt7MtWbhN2hCKzjvt00+Sc8z8CRQV94NsNk
	 fe4Wa0UrhciBhzx/V+7BKH22YKbqQAfVz9DovRSjcbohEjRUW2OOGDZuvm2zvvQxgR
	 jetMsoipu6bTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 86F374F4D5;
	Wed,  2 Dec 2026 15:57:15 +0000 (UTC)
From: Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Subject: [PATCH 6.18.y 0/3] nvme-tcp: consume TLS records without
 application data on a live queue
Date: Wed, 02 Dec 2026 10:57:13 -0500
Message-Id: <20261202-live-stable-6-18-v1-0-95135e33ab0d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QqCQBBFf0XucyONxLL1K9HD7jrWhFjsqBTiv
 7fay4Vz4ZwFJlnFcKkWZJnV9DUU4EOF9AjDXUjbwmiOjeMy1OssZGOIvZAj9tSeupB84Hj2EUV
 7Z+n0syevcDX7+ovb/7cpPiWNWw/r+gPoQxCSfAAAAA==
X-Change-ID: 20261202-live-stable-6-18-d4fac8a1b98b
To: stable@vger.kernel.org
Cc: martin.nvme.dev@gmail.com, hch@lst.de, linux-nvme@lists.infradead.org, 
 axboe@kernel.dk, hare@kernel.org, kbusch@kernel.org, sagi@grimberg.me
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796227035; l=980;
 i=martin.nvme.dev@gmail.com; s=20261014; h=from:subject:message-id;
 bh=oZVK8GaHOsc3KE6PllsvB2+iY1mmz3RTssCk9N0FNTU=;
 b=k5scxWjF0mJfjTgJzmkhS3nSydV1hvSdKX8YBsb6v6t0XgUTm/EaYigWwyfn1RG+OPW8JK8pO
 W5mTbvZzM0mBtOIG4LArsw1FLSlHVmUUmi/Yg2EnwfjbFw/avoCTogR
X-Developer-Key: i=martin.nvme.dev@gmail.com; a=ed25519;
 pk=4K+XXetGK35w2LzRRddd/bbHawZU222BN+YZRuSpN+k=
X-Endpoint-Received: by B4 Relay for martin.nvme.dev@gmail.com/20261014
 with auth_id=1176
X-Original-From: Martin Belanger <martin.nvme.dev@gmail.com>
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: martin.nvme.dev@gmail.com
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Backport of the three patches that failed to apply to 6.18-stable
(FAILED mails of 2026-12-02). Patch 1 had a context conflict next to
nvme_tcp_cpu_queues. Patches 2 and 3 then apply cleanly.

Tested on v6.18.66 with records injected on a live TLS queue:
NewSessionTickets, close_notify and a warning alert no longer start
error recovery, and the data read back matches. A fatal alert and a
KeyUpdate still start error recovery, as upstream.

---
Martin Belanger (3):
      nvme-tcp: use an aligned buffer for the TLS record type
      nvme-tcp: move the TLS record read loop into a helper
      nvme-tcp: consume TLS records without application data

 drivers/nvme/host/tcp.c | 170 ++++++++++++++++++++++++++++++++++++++----------
 1 file changed, 136 insertions(+), 34 deletions(-)
---
base-commit: 2c7bb1d0212c23234a9f85123eb7a36eecc76776
change-id: 20261202-live-stable-6-18-d4fac8a1b98b

Best regards,
--  
Martin Belanger <martin.nvme.dev@gmail.com>



