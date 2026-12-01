Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4D3606A325
	for <linux-nvme@archiver.kernel.org>; Tue,  1 Dec 2026 11:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TtmuLnzR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gP8Owq37
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=05wO8ZgcdumS1rlxEMHJPxNNNaM+kLdjMrlxhnOKvI8=; b=TtmuLnzRDWZ3hKcuIo+ftX5riv
	SyqLLBVg+gLNvuxxviEuy6bqdp+gOmYc8ha3yH9E6mZcZyP2SOlJUiUnxNEhH9+8VBh5cOmdVPsRI
	tW/AW+UMZBDZaYRejl6wUOIZV0x7gy6SrRMtNzolXDF5rqjqXnbXQYl3xNl6/Laj0Cg9Xc1Q+XoMr
	4+03I4qkuVcpQ2hgusr1wvhxg5B4OtPOn91OxsZ+KYmV7a8GB/O52J5ewnKY92MMNhUK63cRIuogK
	A2VeJlCSyhNKPiNFSw8OzQu9Vs1KWFzIkGzzOblPYb8N/gDJ9wBZvXwHKY7up5XBwaPabriOkHTt2
	dmz01hIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLfQ-00000007VCc-30gP;
	Tue, 01 Dec 2026 11:05:00 +0000
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLfJ-00000007VB0-1lfx
	for linux-nvme@lists.infradead.org;
	Tue, 01 Dec 2026 11:04:55 +0000
Received: by mail-pj1-x102a.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so1349028a91.0
        for <linux-nvme@lists.infradead.org>; Tue, 01 Dec 2026 03:04:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796123092; x=1796727892; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=05wO8ZgcdumS1rlxEMHJPxNNNaM+kLdjMrlxhnOKvI8=;
        b=gP8Owq37MBKlNTTA3HvssFhoxuUGTKC5W0MrjQVQkrO8bvZ/xJzPZ3VZQEKhab4nYh
         EgacmmFovzPrwXtJUBIBztNhOGpUDOHX2YYps130xLJ0wVEtCnjPta/+byzFSNYLeSxC
         OpYe2m2J9VTBoIX+9Puwbfh02EgAnoAeRYKy+U4y2aZR5EVbP7JSx3QIa3hyzlWLSUkD
         i60fm0XO/F6BBho6HRoKKxUHNTpAqQJdBDAJ4HyDkIBDvaZ7u7RLVDqJcKZmEuPQin6F
         9/FhNZSujQsL/h/zh74O74XPIWGZq9p7IZVBVbbN4v+sW4oEo/5kMbk7y2bNJeatmyGx
         sMdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123092; x=1796727892;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=05wO8ZgcdumS1rlxEMHJPxNNNaM+kLdjMrlxhnOKvI8=;
        b=GdgnRg0Ua7T0kMeryxghR3UoWoANm4H578jrOMcHRuF+3gfZdaxH/f+JaA/WSlU7KY
         nCVmfRjLPP5v6LCTmmSbEvy4K5pPDDJwlLDChFQBsgkZWvrOssnD0C2LzI+swnPtUgsc
         YhjQCse7V8xgQEltIFFmBECIhlr5IwRTue+/w8FIEsmZD1pOdfSlmQgMj3XmoVdd/Q03
         zkh6xyayxz1LCmk7YcMdAUreFSynewCdmSiYM6WsKKIzmtpIBvms6aq9XpKt6rESKUv4
         a6Wwr3zsbm3oFTQVd145B+lLOzjxgHyItWc8PvKJIh0UD5OqGsGxfYNVT5ukAOd3qIKe
         46UQ==
X-Gm-Message-State: APuU4Z93S5He8/8LgxVKEk9tUIvZ9IikCrvUKooAk6Rwcg4JoADeWNX9
	Q/0lvzv5JAWyUvxE61i6H1ISL57EZ4qDTxpKPMdBKOCnuxaIjLFzjoh0AI+FH+NK
X-Gm-Gg: AZFdTZdiIDmiy7cVAtAoQfkcwWKN1BYruILZAdMzAV5GhPa4nwkTdL6Te6oefM14QZs
	Jm7rBZnBpTNV1m4GIvCnsfq2VG0N2XISBF9WjpGHk1/JsmWdcKX8D5pNGNsp6rqnUi5hIddhfi/
	x7WK6LG1H0CFZfD0qEG4qIoogXLKnlcnEJs0vB/WiQJ4F3/Ejv/bbNUq+6ZkuAWvQmcyA3aHoy0
	sSP7dkAZwaEYxCtY7iKUg7J/dJL0Iw4uVzbUGoO4JFakxroOQFJKNrD6n5HpYkzI3k8KSF1wBxL
	/OpPLmRMVGspNR4YznY5LMkaBe++UhabMLEXFWa1n46FNeQRhJOj5HbPzcKc9fiLEHFgENqPGBp
	sLTxAnlMaT84+oQUOcB82MPb/6tfNkjUOkH7yNuANIc0bp7dsy+R9Eg01h9PsT/XAILw/13yUVr
	2HuEJv2RSgQs8KVAtWzDyhngWaD3EpSDGM/KX3+MJgmk5czVKfA/O8KeL5Etau0H/qRYlkJ1At9
	Fwd5vR1387jyDE6KQRmYhInpcYTn0xkLKZW6Sd2cWY+Ki+OxzcOJWYCw414KiwfznOJ+OGQVpyP
	tinMJIeDEWtdxkAUea6TrZ/C/MxQGtu646VmKJ8eT8T2WJHvh2xQiseC+foIyaIyWPY7D79ZFBn
	Q0o0Wsy24qarNbh7Qu2W6cvTi34hC
X-Received: by 2002:a17:90b:5109:b0:3ac:97bc:4c98 with SMTP id 98e67ed59e1d1-3b41c9bc501mr34937305a91.64.1796123092128;
        Tue, 01 Dec 2026 03:04:52 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad46ef5sm57779256a91.8.2026.12.01.03.04.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:04:51 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet: use scnprintf() in the passthru device_path show
Date: Tue,  1 Dec 2026 19:04:48 +0800
Message-ID: <20261201110448.893469-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_030453_893339_DBFD7B03 
X-CRM114-Status: GOOD (  14.54  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvmet_passthru_device_path_show() returns the value of snprintf(),
which is the length the output would have had. device_path keeps up
to 4095 bytes, and for such a path the string plus newline does not
fit: snprintf() stores 4095 characters and the NUL, and returns 4096.
configfs then hands all 4096 bytes to userspace, so the read ends
with a NUL byte instead of the last character of the path.

Use scnprintf(), which returns the number of characters actually
stored. A path that does not fit now loses only its trailing newline.

Fixes: cae5b01a2afc ("nvmet: introduce the passthru configfs interface")
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
---
Follow-up to "nvmet: fix one-byte overflow in configfs string show
callbacks" (20261130114711.842577-1-rongh7426@gmail.com), for the
attribute Sashiko pointed out there. The two patches touch different
functions and apply in either order. I checked the other "%s" show
callbacks in this file: the remaining ones print fixed-size or
length-checked strings.

Tested on configfs-next 2e0fad9d2eae in a QEMU/KVM arm64 guest.
Writing 4095 bytes to subsystems/<subsys>/passthru/device_path and
reading it back returned 4096 bytes ending in a NUL before the patch,
and the 4095 bytes that were written after it. A normal path such as
/dev/nvme0 reads back the same as before. Build-tested with W=1 on
nvme-7.4.

This patch was written with the help of an AI coding assistant
(Claude). I ran the tests above and reviewed the change.

 drivers/nvme/target/configfs.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index 27c50fa533..ad36bcd90a 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -915,9 +915,9 @@ static ssize_t nvmet_passthru_device_path_show(struct config_item *item,
 	ssize_t ret;
 
 	mutex_lock(&subsys->lock);
-	ret = snprintf(page, PAGE_SIZE, "%s\n",
-		       subsys->passthru && subsys->passthru->ctrl_path ?
-		       subsys->passthru->ctrl_path : "");
+	ret = scnprintf(page, PAGE_SIZE, "%s\n",
+			subsys->passthru && subsys->passthru->ctrl_path ?
+			subsys->passthru->ctrl_path : "");
 	mutex_unlock(&subsys->lock);
 	return ret;
 }
-- 
2.47.3


