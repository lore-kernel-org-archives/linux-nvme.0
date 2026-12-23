Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD87606A333
	for <linux-nvme@archiver.kernel.org>; Wed, 23 Dec 2026 06:33:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x9dRa2uu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dpveu6As
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0tgaV25hN80J3WhfRikTVGHFECwQRivZMQIrUHbNibA=; b=x9dRa2uuhRM4dvUnCuDuckwD1N
	fmH+fwO6wbAVzbqjOygVThhGfEWrtcbyY4qMuqlPNQlrbp1Cbu4zE8LDrnU7+jwDIw4IykU4R74rI
	2s+QwesECkf2XuNVvRRY/M5NETUkoClvpKZYznEqSy2/RXsXyQydiPYFrpXMlFsEo1bONO6w0jqE9
	+poC12zA9S+Zm9ogy9Ny6sgCITxXL2KpchGcRqHygLnYvPF+r/+TJlnBO5Q9bg8ChxsqMfpOKB2uQ
	KBcrcLygj1xp7qU+3pag1DJuAnR5P7U2I0p/CPC2icRAZZRPT9uvnUocSNYodnbcsFtYQXN4YoP5X
	GiJ+QGJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFuO-0000000CavB-1FsC;
	Wed, 23 Dec 2026 06:33:08 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFuM-0000000Caux-2GHo
	for linux-nvme@lists.infradead.org;
	Wed, 23 Dec 2026 06:33:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9E17E6189B;
	Wed, 23 Dec 2026 06:33:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798007585;
	b=qX/SBlb2ysq91kS26mBfy2UDrA/y8kG+wKDdIUH3Kb9iatYHN+sPQjf8du+VQoZ/s8eB
	 TM4rdvaU+NuA7I7MUXV10Py59JM0wVq+cBxujR5w9xgYvz+Co/ApQi0IzV7+Zk9FZWdS9
	 sDE/ylzrrw3tDCjGt6UkBAllhFTMWwyH0ACM4oVkjO6pRWddHnz28KkBC6h5OS8KIlFw0
	 qwFQe89hsuRijhvAPzutqdrcHO8CbcaqeuBaI57N9KcfMSnPdrZnbusdBK+PnmY0smj8S
	 4pw8UbCeWTwiROvth0hLrBcDK6Oi/uhyLTbu9L/nKFEQX5CXa8OHD5xIUjJEfTso5ew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798007585;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0tgaV25hN80J3WhfRikTVGHFECwQRivZMQIrUHbNibA=;
	b=tdwjiGrEs49ImH39LzDL3HtJJRri06gwXxA+m2i2hd7DGgUVgUQ1Tacd6Lks3kPl5lLj
	 A3EXOfRrMSzg1fuwcZlKrV/dDY4L9xHZnasyxmHC7lH5wcOcmXs/Why3uA6fN8wverOaf
	 4jJB1/4wZyeAGwdZAcsgVGNOk1KqyeCLCtt5AauoHalm/RnzelBE7RNoIfQ3IRly7dhXa
	 TMjwnuy0MCn419fMGjksHtyPfnqqsQGkxMUFj3LThqCloqB9JR9c8s4zUvo2NikOmONdg
	 80WyemEV+fnucM8lNN1ehBA1sOfZ8M3rMLaNXGetISdED84ZfzThOWotyM7jEajGZzA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D2ED31F000DC;
	Wed, 23 Dec 2026 06:33:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798007585;
	bh=0tgaV25hN80J3WhfRikTVGHFECwQRivZMQIrUHbNibA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dpveu6AsHTCibr82xxkSFwBCzbZn4CjRUomziaovVZ9VHwnj/X9Tnx6rwaF67ujs0
	 qU2zqnTe7tBtNrVe9g1Pq9n2oo+ruw84AButsvbMbU/JzG06jQnkTqF4DZHl9Nn6dB
	 CM0Rpqo1Lcy8fHBOFI9/tdKjqUTYhbAileNt4Uh0APL8YgHtGq7Tj3c6o3JVyJCRay
	 duuKFbSfKtLah9OKbULO6Q/UMlLhCFwuIAB7CF+XL45c/FYc/TqHPBOL8gixuTczb2
	 lGPY42FqUA2EMrk5wL1LZKdBZ/ZgW0NhEAKisX67YeAhTIUxMHPhMjpm8GQM67EboE
	 yfLYUdQwcHsCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 62F7156E09;
	Wed, 23 Dec 2026 06:33:04 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 23 Dec 2026 00:33:05 -0600
Subject: [PATCH] nvmet: initialize the buffer in nvmet_ctrl_state_write()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-kbug-l3715-v1-1-4bc7141fa329@illinois.edu>
X-B4-Tracking: v=1; b=H4sIACBrK2sC/yXMQQ5AMBBA0avIrDXRURWuIhbUYBCkRSTi7orlW
 /x/gSPL5CAPLrB0sONl9pBhAKav5o4EN96AEWqJGIux3jsxxalMhMmaNEGdoaoU+GC11PL5zYr
 yt9vrgcz2HuC+HyvgH4puAAAA
X-Change-ID: 20261223-kbug-l3715-c9d7526924a4
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, 
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: Hannes Reinecke <hare@kernel.org>, Daniel Wagner <dwagner@suse.de>, 
 Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798007584; l=1410;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=5emrQMTpTMt2DQ2JUNUkTUjO0rvB2APf0M4Ugz143eg=;
 b=zG/tNdIVHyH4iCx+KU+L6cw5635p+XNTvffxEyaV7AIwBH9rIxWTVvPXrzg9SjoxY9mysrppP
 QbN29coXddnBbVR/WuhyjfcxgL+69gVGdUyorh2+nPjoR1nIzG7zXrM
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: weidongw@illinois.edu
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Weidong Wang <weidongw@illinois.edu>

nvmet_ctrl_state_write() copies count bytes into an on-stack buffer
and then compares 5 bytes against "fatal", so a write shorter than
5 bytes compares uninitialized stack contents. Zero-initialize the
buffer.

Found by a static analysis tool.

Fixes: 649fd41420a8 ("nvmet: add debugfs support")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/nvme/target/debugfs.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/nvme/target/debugfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/target/debugfs.c b/drivers/nvme/target/debugfs.c
index e85fe1d4c9f8..87d8fadb7bd6 100644
--- a/drivers/nvme/target/debugfs.c
+++ b/drivers/nvme/target/debugfs.c
@@ -101,7 +101,7 @@ static ssize_t nvmet_ctrl_state_write(struct file *file, const char __user *buf,
 {
 	struct seq_file *m = file->private_data;
 	struct nvmet_ctrl *ctrl = m->private;
-	char reset[16];
+	char reset[16] = {};
 
 	if (count >= sizeof(reset))
 		return -EINVAL;

---
base-commit: aa83af9da4f65d3b75e0c7c1012d1423918c45ce
change-id: 20261223-kbug-l3715-c9d7526924a4

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>



