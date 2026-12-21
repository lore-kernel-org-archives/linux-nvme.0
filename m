Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D88F606A333
	for <linux-nvme@archiver.kernel.org>; Mon, 21 Dec 2026 13:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=go+kwGw0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=edf4QzbU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mfUp8i3ztsgNUqF3vTNpgZ2KcucCPm54MdT8QzCoi6Q=; b=go+kwGw064cLEiUkEiYmIjpCod
	L0dKcQqFjs5i8dRr3vZzFtZNZONcAyhYbIUrAXupdRbOzpr28K7f3sIfw5Mx5mEuGX+e3MbPVyJOe
	kmofH99y31lRJW7Kpz0mKGBTMSNn3oGWQ03P3HCo44qSJZXGT8lak72aNXAX9OaJIfEbsQBTHCcmJ
	Ul7h/hvHdLl3xgJpvuamkfcc/CiO+m55J4/gvEu5o6QI5LdBoHNBcYWMbuH3sy9P1/V/ovEw1Pd+Q
	HrRHWHlcnMmqC2a0q6mHm2aMeYtu9Ps3RY5QDYsgJXjA8d93K84roxferC2X4yQFwKHeKjzXRyZIy
	0H/AousA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdKH-0000000862X-0uai;
	Mon, 21 Dec 2026 13:21:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdKF-0000000861g-3mom
	for linux-nvme@lists.infradead.org;
	Mon, 21 Dec 2026 13:21:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 734DB41738;
	Mon, 21 Dec 2026 13:21:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64CF31F000D9;
	Mon, 21 Dec 2026 13:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859275;
	bh=mfUp8i3ztsgNUqF3vTNpgZ2KcucCPm54MdT8QzCoi6Q=;
	h=From:To:Cc:Subject:Date;
	b=edf4QzbUu/yLO/X4jHRZ97K52dH/sXzlZzHYIEn0P7Mowq4R4rDMsNZAeUf19+f37
	 JZozI6WaOxMfhQDIbe/SQd+Q9L8OBbe6OBYEzlVBClnxrU5ekgZilhjazQKG/QVhn5
	 GSsVZ+blE+NdmtEoSnWDRmUTe8D1x400oc95G4CfIXZnmB4Uu51+N2FLhjeYBKOAF+
	 N9pUATiyWSiNL5OnI2kTHML9/Y7zBfoM5H4UIU+HaAo4Jc+/th7kpVKv1gfxVmlBVL
	 xcJTe4nyQyO5aDIXRpDCxf7sCHLdOxmAPh3z7dXmBAFgUnfP7Z/40iMVYJxXZOxzZl
	 kMZYOEL/uJYcw==
From: Sasha Levin <sashal@kernel.org>
To: Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>
Cc: Daniel Wagner <wagi@kernel.org>,
	James Smart <jsmart2021@gmail.com>,
	linux-nvme@lists.infradead.org
Subject: [PATCH 1/5] nvmet-fcloop: drop the last nport reference under fcloop_lock
Date: Mon, 21 Dec 2026 08:21:09 -0500
Message-ID: <20261221132113.1887818-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rmmod nvme-fcloop while a controller is connected can hang, printing
"fcloop_exit: Failed deleting local port" forever.

fcloop_nport_put() drops the last reference before it takes fcloop_lock
to unlink the nport. fcloop_exit() stops its first loop at an nport
whose last reference is being dropped; the nports behind it keep their
ports, and the local port loop retries a local port they hold forever.

Drop the last reference with refcount_dec_and_lock_irqsave() so that no
other task holding fcloop_lock sees a listed nport with a count of zero.

Found while reviewing a fix for a report from slockdep.

Fixes: b999efc8cf41 ("nvmet-fcloop: remove nport from list on last user")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
This series goes on top of "nvmet-fcloop: drop fcloop_lock before
putting references in alloc_nport", reviewed but not applied yet:

  https://lore.kernel.org/all/20261216155349.896087-1-sashal@kernel.org/

5/5 does not apply without it. With it, the series applies to v7.4-rc7,
nvme-7.5-staging and next-20261218. 3/5 does not apply to nvme-7.5,
which lacks commit d2590da0412e ("nvme-fcloop: initialize port
structures before publishing them").

Not closed here:
- With 2/5, an rmmod that races the teardown of a connected controller
  can return before nvme-fc calls fcloop_localport_delete() through the
  ops of the unloaded module, as nvme-fc calls remoteport_delete first.
- With 5/5, as before commit d54a9d7f6d74 ("nvmet-fcloop: refactor
  fcloop_nport_alloc and track lport"), LS traffic of an old remote port
  can be routed to a remote port of the same name re-added on another
  local port; fcloop_h2t_xmt_ls_rsp() queues on it without a reference.

 drivers/nvme/target/fcloop.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/nvme/target/fcloop.c b/drivers/nvme/target/fcloop.c
index 32a26ab5ee51c..8cb26c436e1a7 100644
--- a/drivers/nvme/target/fcloop.c
+++ b/drivers/nvme/target/fcloop.c
@@ -1076,10 +1076,9 @@ fcloop_nport_put(struct fcloop_nport *nport)
 {
 	unsigned long flags;
 
-	if (!refcount_dec_and_test(&nport->ref))
+	if (!refcount_dec_and_lock_irqsave(&nport->ref, &fcloop_lock, &flags))
 		return;
 
-	spin_lock_irqsave(&fcloop_lock, flags);
 	list_del(&nport->nport_list);
 	spin_unlock_irqrestore(&fcloop_lock, flags);
 

base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
prerequisite-patch-id: d7d970fe37286672f49b06883b574ddb110ed631
-- 
2.53.0


