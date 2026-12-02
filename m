Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE5D606A31A
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 15:56:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=el50n8MQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZkMTVUo4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=K8RxIJ7LaoJGx8xrq0Dtsj3lqDlfpfRe9U+70SHcnUQ=; b=el50n8MQlZR8fsxHotOp/Wd5Fd
	++oFbr2c3k1wsYHmFF6ThQLOny5sOh4gL2C546jjvfsXi7DKqg6v0Db/9L6Ap6Gl/qEEOTYE/Ioog
	ThwNSj+FGBzRe+B1kQLbqc5iyzcSNf20rZ/M4TAiMU8aiAhaEsSgKr7L6lBQdk3ee44EpsExoMbKq
	QJDy4F/pNNDM5iCubMUw6z0DTFlHWWLhNPK9ps6aYptW3qwAWWMiaRLJ/jryCdghLMrPygpBIsn7r
	eizrjPZ6q6HWbj+lCsSjVcEnkMFZHHRpY3yNf2M7lWtUpzP1jvG8BOV6pTrqAi+WLtqpCwPLP/kMl
	ILGH3/gw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmhS-0000000C2yL-2p7m;
	Wed, 02 Dec 2026 15:56:54 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmhR-0000000C2y4-1kpV
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 15:56:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 68D9D6187F;
	Wed,  2 Dec 2026 15:56:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796227012;
	b=PAMlS55u6JgHnR4rMQx0sD/+5YgsFZ7dO0llvXFbovzh0DDHna6zgt8Kowl2nda0dZut
	 lRtoplJKXHPIhbXuqodUyrehmzNTOcaXf+Dh+eGBDSczd984T2bJ2TRulhWBNMWoV+GcB
	 lC/zopti1PxQKrkP6bx7HIYBdGacw6FLz9OXfP44gEp74ZwvAW+/A8LJyDOqmVL2IO/o1
	 YewAr2JsAJHKzZttvd7bFQpPLPX4YKgbwUANHe8ePcRjmtnMhViluABeVKFDOZh8Mt5pJ
	 ngeNCke1TH6OwRWcKx/1umLLxByPg/b+9wqco9rZcrH8/GKv6L451PLYC7zT/p5B3sQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796227012;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=K8RxIJ7LaoJGx8xrq0Dtsj3lqDlfpfRe9U+70SHcnUQ=;
	b=GqYKPRU3b96qfqSqdjocoWBTAGfolWBN+q1AFlPzI0Gf0s4kh3yY+I5CjQCYRdwiURle
	 rhTV7Jq2XKLqMYUDZiF8f+KYBwJbv1tnC8WoGt0Oq+1PY0ITG8QamBtyY4W7cSc1v0YX5
	 IYKhnhulcJ6hmQgWiadwCkpiTnmmSeF0Fo9rWnbbPtBr8RKBpjchW2TGpiFI8clcjErsS
	 FOJ//+o3kZNwt6TJuWQdJ/wJIGLbm/6TpoqVOnBo3cQ9y7PoDxtP/RsOzMKBHBVTEe8Ln
	 doKRmI0yAdGL6nrEp4oSJr2yDs+qcpm6wEJl5eN4kchwqHzwj/ORK04YEb7rpVLDRRA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8864D1F00896;
	Wed,  2 Dec 2026 15:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227012;
	bh=K8RxIJ7LaoJGx8xrq0Dtsj3lqDlfpfRe9U+70SHcnUQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ZkMTVUo47ri79WT0lAOGkDCCUMK60F+ebxWKlw+oCQr/qrOI5Hz/JKM9p4A28DlWZ
	 o/kRyzIzm0r3WHFcBxiCOV87NBsldFWRcMYpQLFrCNcULS19RGfBvXKoIwY+cNWaXq
	 ciS8wTxzvT/DnYZUYJX2hL8KYY5+7+GVDK6AzMWvvK5BhDDwjUQkEcjIvJqYMl5eDA
	 KmgEIakLg2mvRQ6+wxIQPU42KWFn7iuO5BQRHZjLnfmm6TwZkkJ42bPg069R4Yzm/A
	 Lej/d/fHaST4N8yurrlAUNANhrtPPYAf+J7/2lECOTuNtjsUfK2+uegqhIpPKr1mgm
	 zDjdmgaiY4fNA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DC7864F4DB;
	Wed,  2 Dec 2026 15:56:50 +0000 (UTC)
From: Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Subject: [PATCH 7.3.y 0/3] nvme-tcp: consume TLS records without
 application data on a live queue
Date: Wed, 02 Dec 2026 10:56:00 -0500
Message-Id: <20261202-live-stable-7-3-v1-0-a1c81558f118@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QqCQBBFf0XucyPuLmj1K9HDaLM1IRo7JoX47
 635cuFcOGeBSVIxnIsFSWY1HYcM7lCge/BwF9JbZvjK1y4P9ToL2cRtL9RQIMfsjtUp+hgY2Xo
 lifr5Fy9oylB+cd1ve7dP6aathnX9AXDTQ4h6AAAA
X-Change-ID: 20261202-live-stable-7-3-1aa1809f2f3a
To: stable@vger.kernel.org
Cc: kbusch@kernel.org, sagi@grimberg.me, hch@lst.de, 
 martin.nvme.dev@gmail.com, hare@kernel.org, linux-nvme@lists.infradead.org, 
 axboe@kernel.dk
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796227010; l=976;
 i=martin.nvme.dev@gmail.com; s=20261014; h=from:subject:message-id;
 bh=6UrYv+Cuo6Q+WKiAWSJETa4r8l9av7rHSyIgWq3Ngts=;
 b=zcFRolJD86Pvp471jmLeogQU2tZU5vfWZYjuAU/TQ9x6+u2CGIrIecH97bWpoh51njLyHpdjk
 cn0AnzI1qBPCFMIBQmnD09qFL03jkg4PzNwouXan+9AUwFYufIkNNyt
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

Backport of the three patches that failed to apply to 7.3-stable
(FAILED mails of 2026-12-02). Patch 1 had a context conflict next to
nvme_tcp_cpu_queues. Patches 2 and 3 then apply cleanly.

Tested on v7.3.7 with records injected on a live TLS queue:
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
base-commit: c75c928bb4af01748aa107d9fb254e7ac79c49a9
change-id: 20261202-live-stable-7-3-1aa1809f2f3a

Best regards,
--  
Martin Belanger <martin.nvme.dev@gmail.com>



