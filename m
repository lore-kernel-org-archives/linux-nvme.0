Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BAB606A31C
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 00:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X+OMcdeE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X72nKLuQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tGQWpuwFSuSHV7po8Eu8xNDv+6pR9wdjIF+X1vJun4Y=; b=X+OMcdeE+5pTlCLzug/MEmLg9s
	6QN69D7Q3gMAV9pjugfJk471jePgRjrzcXLPevcq6WDAmek3zyGNSNCe9Unnvt4KE+lP4Vf6MBeMM
	u2i+UtbBna0GMyKF+gun+9fTsCPCxzEhqoRkZp0xnmXTHVhbKZeUNY8s9RNOX1oxpnK+jie+FjXj8
	nNyq1A2vtixOkgvFnnDTBXunEyuK2i3af0P4ov6phQgvbnD1LG05AiJAOsB7jGp7e8xTbW5gYJg9f
	9GAacvTzP6jvMqjhy396XB17aSrhBjip4Vx80Ap/yWdkN+7oJjoDY0NPHgfW+/+cWaqYQRWb9VOpa
	TRVu82ng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXp5d-00000002f3i-2yKK;
	Mon, 30 Nov 2026 00:17:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXp5c-00000002f3U-0WEG
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 00:17:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A1A5040E52;
	Mon, 30 Nov 2026 00:17:51 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795997871;
	b=hH+3XVqj/rqYl9EPzkbYHhHwS12pcu86w6BnsJB5WCo1GFvOEYwJjmqVwSocrELdet14
	 9r7gbjYEphf0dwTAfrLIPx2yoP7z8vCBRv890OObSY21ziZtG6tL3a4Rf0Px0o91oKh7y
	 S8jBdQCC7dl3NErmlrAlxIqDWa0z3TXz7B/cKoN+LBUyJGBe/j6Wsg9wgxfST3ioUZsqX
	 3V7sYinc6e9e/K+1GWxzNms96Q40+bE7gx4prypHCBK8VFWkObZnjMLzRtHQ6CI4zKVrY
	 t98nNq2Hyu3TM2eDBvVHUexBPt+gmliv+2zNJryM1um1u7v7Ii+dhX0m2x/eBu+XMdA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795997871;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=tGQWpuwFSuSHV7po8Eu8xNDv+6pR9wdjIF+X1vJun4Y=;
	b=Ihji/cLt1UGpGZ86NoAjPInlO/1u7TLdXr/m4zasx4utM2vGVesXd9xnFZhFoHg0ldUG
	 7bMlxsvzMUn9NPwNgaho5dGKs7VJxD7w+3MK+Jt9DPBdXDlnE07y0zt1gZ1TrA1TqErWT
	 uzhxS73Ud7s8aWi7I2TUWbVUfpN8HpN5xFRMzGKot0qm1TWD2VlOgHlyA/aOBCqtmQ5gX
	 YqxTUugN0q1e0lKzKtqtkBdkB4GooWBeMhbGDESlUDb2pEHQrRjwzjyrDHt+8gF+gGFVO
	 lSocLDaN/HYyi3QyA6YJe8DTiZyWQHvKBxrbf+bJiZgWJyhjaIFbiNuUmgmURGowamA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 638DD1F0089B;
	Mon, 30 Nov 2026 00:17:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997871;
	bh=tGQWpuwFSuSHV7po8Eu8xNDv+6pR9wdjIF+X1vJun4Y=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=X72nKLuQzAFm3ICwwvHXmveQDAnNdSwUvc1FxVEWdcwIBU5GBhxcrGxc4QUxKsNu0
	 ZT6+10B981VYcCIAmAndyjXD26r1ineT62uo72RRqtvn9C9oUHPCI9euK8y7yyUBie
	 OKbdvPf8iGcusSQRW0wfVr4fspqTfIDVL3v7XbqyUjKdmyb5+9ERm29kzciuL8dHl7
	 OuRqAKNDawWS/szJn2douaXxxxmnMz4d+xD7mY+WoSkr48JSZEHGim1+MCzjKcbH1i
	 DY+ag1UW1QsOfpAHZWnDbsjVtx3V1dyO05b9lAdxp4lPqEt2e8FiANS4JznXUriu69
	 bWIWWW3Noxrsg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EC5864E5FD;
	Mon, 30 Nov 2026 00:17:45 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Subject: [PATCH 6.1.y v2 0/2] nvme-tcp: sanitize request list handling
Date: Mon, 30 Nov 2026 00:14:00 +0000
Message-Id: <20261130-nvme-r2t-61v2-v2-0-bcb5d92ced96@certik.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMi/DGsC/1WNzQ7CIBCEX6XZs1u7WNH4KsYDP6vFKBhAomn67
 oKePM6XmW9mSBwdJzh0M0QuLrngaxCrDsyk/IXR2ZpBDEISbQb05c4YRUZJReBodqPaWiWI9lA
 3j8hn9/r6jiB76t9w+uH01Fc2ublaUavEqKPyZmoosbc5hBs2vv77gGX5AD0B0R2mAAAA
X-Change-ID: 20261130-nvme-r2t-61v2-4c74a5da2118
To: stable@vger.kernel.org
Cc: Hannes Reinecke <hare@kernel.org>, Sagi Grimberg <sagi@grimberg.me>, 
 Christoph Hellwig <hch@lst.de>, Keith Busch <kbusch@kernel.org>, 
 Jens Axboe <axboe@fb.com>, linux-nvme@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795997640; l=1108;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=HCJlug75gBOep6bH5yTTHWPHwLvqCnMVv1lWcHCmX3M=;
 b=ZOikphyCev+ryv4H8/hzdNRuqHTICQ1hSS0fnwmI6+Vi6vX0DkCK6MFdasDjzJeAyVCwBSryv
 VyK99lyo6cXDQnUS0z/C6XlmZEDbdJ3b7CNLB++2vfcarq3AWgPz4Qt
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: dickson.wu@certik.com
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This 6.1.y series replaces v1 at
<20261128-nvme-r2t-61-v1-1-2c1875964e5c@certik.com> per Sasha Levin.
v1 open-coded the llist node helpers; this version backports the llist
prerequisite first and then applies the NVMe/TCP fix in the same form
6.6.y carries, so 6.1.y matches 6.6.y.

Changes in v2:
 - Add the llist helper prerequisite as patch 1/2 ("llist: add
   interface to check if a node is on a list.") instead of open-coding
   init_llist_node() and llist_on_list().
 - Apply the NVMe/TCP fix with only the 6.1.y three-argument
   nvme_tcp_queue_request() context difference, matching 6.6.y.

---
Hannes Reinecke (1):
      nvme-tcp: sanitize request list handling

NeilBrown (1):
      llist: add interface to check if a node is on a list.

 drivers/nvme/host/tcp.c | 15 ++++++++++++++-
 include/linux/llist.h   | 42 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 56 insertions(+), 1 deletion(-)
---
base-commit: 1ca1436ccc68275d0b43b6a730b3940fcc46b7c2
change-id: 20261130-nvme-r2t-61v2-4c74a5da2118

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>



