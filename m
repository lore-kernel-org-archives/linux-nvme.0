Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55682606A31F
	for <linux-nvme@archiver.kernel.org>; Thu, 31 Dec 2026 20:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t1eoX+SD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1GyT4l8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vNTLYssXCnzrK39V16sUQdM+sdxpJ2jRsvNuf7WZI/Q=; b=t1eoX+SDikcs2zbGcji9JfiyI2
	YKgWX0C7ayqD3CXVSes2Q30VuXpU42dEwqkB0XuLHS2hleiTKR71fcvmXkmiz4EHDRN1j2r5vpUWz
	4akXrsy/VFUQS+NjYhqm8KQQz6i3bwTH6HbzOZzwEncXw2oNn/I/j4wSCwk0xDfvfWFBHt3pFFgPc
	2QiFesciZPjQbMuleAZe7blEaIlIvX0G4ibf31G5lbVyL/tlxNvcV8ZRC5GHBswGdQNfDVfp1tihv
	8VCbewvCfzYP3LH4G5y8/EZNVJJ/JfKW1w0tT9XMsl/toE1PEBC8v+pcSr/gnDPSKhbeYK551y3Ss
	I/84c9IQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjMob-00000000Vot-1IMp;
	Thu, 31 Dec 2026 20:32:01 +0000
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjMoY-00000000VoK-1i62
	for linux-nvme@lists.infradead.org;
	Thu, 31 Dec 2026 20:31:59 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3bb73499772so5411289a91.0
        for <linux-nvme@lists.infradead.org>; Thu, 31 Dec 2026 12:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749117; x=1799353917; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vNTLYssXCnzrK39V16sUQdM+sdxpJ2jRsvNuf7WZI/Q=;
        b=Y1GyT4l8I7EyQGsWoemAU28metT3Q1rkZnkST4kjp3BAa69ZxmhA3ynrXNZrKROiG5
         BvrHrXOerkyjdt206EdVcYe1snmrgos/qNEnHQqFusR621HcQn2wLmocJ/4U1KxVw7LM
         Ia3HxtrtoEO+6nzin2dtAKG6aN3trhM4whCMkcIjWddDb2hM7BHgohF0il/eYIT/dnQu
         LDAOnUkty5KQWT1aEN36YvYU92OvvQuDEyhiC/TUI0Nm8/hDiE03jQhWQ8OFVHULnckd
         zTK/XVBeHqoKliXK0OIli9I7iSJnCNqrfWfG2lzOAwS0Qm+DiGQtQktUlX7V1n/GoNsk
         nnqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749117; x=1799353917;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vNTLYssXCnzrK39V16sUQdM+sdxpJ2jRsvNuf7WZI/Q=;
        b=e/ttRAvDTZR9S1s0u390rk4F/5XgitBIgAS1VbkYyjR4Aha7uoeeN+aZjs5gUnVWgX
         d3WOHQ7vYK77glzRydol2d5P389du6HttJM6+8PU/zJ8xjslZNZ9DbNSOXs1O9L3XU86
         bMuWwyMH06OiaPhPnVpKRFOsnfCMQW6+Q7OVsIP/WNA1CKY5qFL0RwISkZFnCtpZ8WzH
         mKQRiGreX0vfncAszrSD0aEKVFpCV95dd9v7781Pag5utsYvKXk9pnzcpHYHoTrS1pey
         yG4KIgEZ44Auf1wddDYSD4dND5wmKNTNNvnnUjeqmHaO3P0dTLaneTghRjUW5E4buDCu
         sE9g==
X-Gm-Message-State: AB4q+uEJbQDSYT/0z4cNm4i94hpV+r5pFaZj0H6Pm5ZVnUUlOh7jyzfG
	Kx7S9y5DAciOWuhjbcY9A1NF2gU5obksYAIveb8x+Ds/I8ZT2sTz+Nvp
X-Gm-Gg: AZFdTZe0de+rc1BIE+m1cIcTMlEEYt8c+o57JluCESjEHBaHIzxRBT9zUm5MYDDasGd
	AdEWtNqpgNJW0ljSRKirpDzjC38ISSjYvn99SfA5UzakDtFr72w7ydC+xm30A/Tecm5zy9RsPg6
	l9rRHSSZFrR3jSxlJXNkYJXLmpRnx+mwsXh14Vi5Rmphrai4IHKitN2D4bG8ezvGVlmS10rwTb/
	Sm8wJG5ChsXvEMwbsQnfzwF10qWSuTsiLWvQEzl5A6r0N4ECHItq79GcB+fxcsH8ID+TL77g/tx
	E1gjVDvqcSeoE7gCoj635lyq5yXLyJgh/zzzgz5vFO3Aa8t2GdliJa7f/gfPDVf9/mqWGT1TQ7+
	C/qIdn9vmGj2G4E6ar2XxShTj2NSaBmy6vjkl2WGsH3QCmtANZdHD2Cwd99Os8Mh6xcwl9JOF1P
	s8ErvXP1CfAXOt4/X4bgAJugnRV6ePk1ojjQ3mgbOedQBw60MTfBa9XaGAGKQvJs5KgBAXW/X2l
	apl70lTeUdWrzLCttm0x/DYt/qjINfCJABIqigbwdii1Gi+uSf4n5Hyrv9+bZ9SUiKsskXW/6Mu
	rCREWyp3P/KY8bYzEofvzyC/7UFdVYt4O2k=
X-Received: by 2002:a17:90a:ec84:b0:3bc:348:4c98 with SMTP id 98e67ed59e1d1-3bc03484e52mr21449855a91.55.1798749117428;
        Thu, 31 Dec 2026 12:31:57 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm62032709a91.17.2026.12.31.12.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:31:57 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: linux-nvme@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] nvmet-fcloop: flush RSCN work before freeing remote port
Date: Fri,  1 Jan 2027 04:31:52 +0800
Message-ID: <20261231203152.3229042-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_123158_446464_B4C04078 
X-CRM114-Status: UNSURE (   9.83  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fcloop_tgt_rscn_work() reads tport->remoteport without holding a reference
and calls nvme_fc_rescan_remoteport().  fcloop_delete_remote_port() clears
tport->remoteport and unregisters the remote port, which can free it while
the RSCN work is still using the pointer.

Flush nvmet_wq after unlinking the remote port and before unregistering it,
so an in-flight RSCN work finishes before the remote port is freed.  Also
flush nvmet_wq before destroying lsreq_cache in fcloop_exit().

Fixes: 4cf7c363b415 ("nvme-fcloop: add support for nvmet discovery_event op")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/nvme/target/fcloop.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/target/fcloop.c b/drivers/nvme/target/fcloop.c
index e0ce7c5..ede4e59 100644
--- a/drivers/nvme/target/fcloop.c
+++ b/drivers/nvme/target/fcloop.c
@@ -1535,6 +1535,7 @@ fcloop_delete_remote_port(struct device *dev, struct device_attribute *attr,
 		goto out_nport_put;
 	}
 
+	flush_workqueue(nvmet_wq);
 	ret = __remoteport_unreg(nport, rport);
 
 out_nport_put:
@@ -1807,6 +1808,7 @@ static void __exit fcloop_exit(void)
 
 	device_destroy(&fcloop_class, MKDEV(0, 0));
 	class_unregister(&fcloop_class);
+	flush_workqueue(nvmet_wq);
 	kmem_cache_destroy(lsreq_cache);
 }
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0


