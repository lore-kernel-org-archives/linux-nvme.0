Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5791606A32D
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 15:48:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4Wnpl3Ba;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfNF0fsn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xy9XCmVTuzInCuk1G2joAG84LPBWqb8ZaqT6139rfrc=; b=4Wnpl3Ba2CyAOn8Ksrn0boq0BZ
	crg8boN87sOw+bqWXCZVgmjweNOVl19yqsQfYO5XdGHfGcGfs74EZ5Uc9avEAAJlbg4/km81FBhxc
	FCqgdv+o0rDHoxe1FOmSZDzp10nOe9DxEET34h8QnKG4n8Y6Ezn1JEDDNv2Ymv8r7LDHO6IrKfpRh
	pgVNEASZfoteJK604xQ8/6xQQYDAweAswdAfxmNaYJDEiz3vJLSFiXyMGwoMym3zA7uOdMhGih06h
	7kx3fDYZNkOaSI/n+lAenrMiXleJFlvdvq4m/ZbS7jnYNP8bgod/dodJV229ZUUCYI0fUg10LAXHE
	l0VSxG4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPKn-00000003GW2-0Ove;
	Sat, 12 Dec 2026 15:48:29 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPKk-00000003GVh-1D7g
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 15:48:27 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2efe591a1f6so7156475ad.2
        for <linux-nvme@lists.infradead.org>; Sat, 12 Dec 2026 07:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797090505; x=1797695305; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xy9XCmVTuzInCuk1G2joAG84LPBWqb8ZaqT6139rfrc=;
        b=zfNF0fsnViJxQkMbye3r2d6NFw07lot1Q0Pb9APxVQAJwoYVK0YUTyJJYtvr86WFk4
         rgqmjXy8vWDwgDA241zz/R+n9UwMuZQmQqs9xsih63Iq2JrTqTZxH0fOVbK7sBxwT6fj
         Gu0cZZQKGiOc6K461VyrshAq4MYvxJiMGRdQUO6UqiMOXkcF4pUaM7HBgRZRZDzBxtOc
         OllyWOhGGb1kxisJkcyWzBTwfGyrdqRQXgyoQCVK4hKuwYCZALGxpE/QYMJBxDkmad7V
         TqNVXbZxlRCoYyMeM6IIAl3diz7tpfbOfuB7xD982oJkUtA90+XRBHmaiV/UmHYIcUbf
         lJ3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090505; x=1797695305;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xy9XCmVTuzInCuk1G2joAG84LPBWqb8ZaqT6139rfrc=;
        b=LQLz+uQA85Rkm9gEoP8l3CCoYaNVK0fHiLzqALRLoNOtVOLBUXHibtZMuVLmB975o9
         IveMtui0hfo/QRZCeBL+X7e1OIfb7jjR6h3KrPXQtrfC6NuZsfOvpra52O2EmZUmMJUo
         rGpflM2UjEzgnIUmkQlQoH4bJIwd99JDCSkR9+LJiymE/kCmpICXsY7jfrJj0PGKyINk
         qL+PpCQrbzdR7LWax5FKJAuGG3yTkMAsfJrm/ZSs/oAmkEW5Y/B1vobydJW4Zv9CBkQa
         g/D5Vak8nljpQiWW8NEMBdCN+XfjzjBQQ1cyTrBAlQoGiJAKTLeW12IBJViSf4dsKpFG
         1Zeg==
X-Gm-Message-State: AB4q+uFQYYEI5gKANkO2zyBz49LgaoBdqnhjodKJBz3NMp2Ro8cl5SeN
	OOecTrQXm2af/QpnLSjC+6I61D18edf9XRhIujM683kZd/L/QoPhuiscmfPaww==
X-Gm-Gg: AZFdTZe+bt4Bn7jWCqEegmQYF3fAJsi7kpHrXjZcWCyQoTQVBs2Z4Y1rjmQl2RQVhZ2
	k/o2OeVtpMAf3YW6xQ+GehxRF89xgbSj4R4mA9zPdnS3O/QLIhE3mJfikwYmJpyZo8i2wzqa0vN
	bCvukn2j2HH2B7jkERPUO/lPRZfFKCqEa/HFpHhPoCZPZwv5VVdUjHgQap4Np/KB8Y/iKBRUePU
	Dt308Lep1/hJ2uTBNEnaz0Z7eILZ4N6mhEUxwngv2eLH0u8JhccSRYbs4zs1knhxj3qey6+hADw
	wOr8hlvGjNB959aKpHf8w8DV5Zct+d5bg2iezlPpkenSZx2hzuEMZBhKPCzBMW2+5SmxIg78s08
	jyDIvjHQ6gB32c7Erpr88rN9CyZkjaU07JZ21lU/YN3dEfUOKbTyPOhlqln6ZNzG4hesDWE1Qq7
	IgWj0COIIypBmeUJuS0+EpeNcDHlMjexNMk+bl06gb/LaJO58O3qjQIOqaXFb7y0xVddEIzbuIs
	256j0n6o81byBQwdSdZ7eJ34WXYykS14KSXkOFrR6kY1R3rBNdgtGSzkqRZL0Huvq+TgtGvvG6D
	A0uidapH2NUyq9rAtxmiv+ESAmpgbWZJ9o41bYW6Y2jCcoNbg+vsU1rIBEb22E6xADEwzCh9KWp
	52+XaFqtU+qZYkCGTZ6hg3Fs1slzJNIHrKF3nYn9PrOYU1hMnaWC30K0355f8zw==
X-Received: by 2002:a17:903:11c7:b0:2eb:1dd7:3aa4 with SMTP id d9443c01a7336-2f4a92b79b4mr10133425ad.34.1797090504689;
        Sat, 12 Dec 2026 07:48:24 -0800 (PST)
Received: from localhost.localdomain ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30788c3sm4994275ad.16.2026.12.12.07.48.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:48:22 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: hare@kernel.org,
	hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] nvmet-auth: fix use-after-free and out-of-bounds read across queues
Date: Sat, 12 Dec 2026 22:47:59 +0700
Message-ID: <20261212154801.1981-1-ihopenre@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_074826_395662_043A73F1 
X-CRM114-Status: GOOD (  12.60  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DH-HMAC-CHAP keys and the negotiated hash live in struct nvmet_ctrl
and are shared by all queues, but each queue processes AUTH_Send and
AUTH_Receive on its own and sq->auth_lock is per queue.

1. AUTH_Negotiate on one queue frees ctrl->host_key in nvmet_setup_auth()
   while a Reply on another queue uses it (KASAN use-after-free read).
2. AUTH_Negotiate on any queue can change ctrl->shash_id. A queue that got
   its challenge for SHA-256 and replies with hl=64 after another queue
   negotiated SHA-512 makes nvmet_auth_host_hash() read 64 bytes from the
   32 byte sq->dhchap_c1 (KASAN slab-out-of-bounds read).

Changes in v2 (patch 2 only, patch 1 is unchanged):
- A hash change seen on Success2 now ends the transaction with Failure2.
  v1 set Failure1 and returned success, so the host considered the queue
  authenticated while the target kept waiting for a receive that never
  comes (Sashiko).
- nvmet_auth_receive_data_len() sizes the Success1 buffer with the hash
  of the transaction instead of ctrl->shash_id, so that the host gets the
  Failure1 instead of an "invalid field" error (Sashiko).
- Dropped Hannes' Reviewed-by from patch 2 because of these changes.
v1 (RESEND): https://lore.kernel.org/linux-nvme/20261205004816.2017-1-ihopenre@gmail.com/

Tested in QEMU with KASAN over nvmet-tcp on 007722b8211f. Both reports
are gone with the series. Both Sashiko cases were reproduced on v1 with
a host that authenticates with a valid response on the admin queue,
switches the hash from an I/O queue and then receives Success1 or sends
Success2. On v1 that gives "invalid field" and a stalled transaction; on
v2 the host gets Failure1 (hash unusable), and the controller is failed
right after Success2. The in-kernel nvme-tcp host still connects with
dhchap_secret, with and without dhchap_ctrl_secret, and reads and writes
the namespace; a wrong secret is still rejected. W=1 is clean.

Not tested: lockdep, DH groups other than NULL, TLS, RDMA, FC and loop.

Both patches were found and drafted with the help of an AI coding
assistant; this is stated in each commit message.

Lee Seong Hyeon (2):
  nvmet-auth: serialize the controller authentication state
  nvmet-auth: fail the transaction when the hash was changed

 drivers/nvme/target/auth.c             |  2 ++
 drivers/nvme/target/core.c             |  3 ++
 drivers/nvme/target/fabrics-cmd-auth.c | 41 ++++++++++++++++++++++++--
 drivers/nvme/target/nvmet.h            |  3 ++
 4 files changed, 47 insertions(+), 2 deletions(-)


base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
-- 
2.53.0


