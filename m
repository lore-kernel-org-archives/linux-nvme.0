Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4783D606A339
	for <linux-nvme@archiver.kernel.org>; Thu,  3 Dec 2026 13:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BLy9OGvL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbQNGsGI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7vMIm8t/fvFh7qgygBmxsKH/AcxACk1jAAcybxJK6Js=; b=BLy9OGvLRDhPAo
	G0eYv8takzL6xAkd8osUsnAIvAH+NvzkuseA1+RHjymgcunfUSImSOhYu0OivqMaTDu4W+kzs3Ur2
	30uWIJu9dvMvWvvPJ6Nl9DdlGTsqGy0f/XBmP+nMY0alw6F4rtE3d4j3xDoOlMjZ96rZ4tsjMVisl
	mtFMbqekXN9h8YdzMsE9be09oIU8nOt056W1jUWNXLpRVtdjEdBb1mnxP9xzwFawpV8G1/PaLhi6F
	aPVq6oaS/cqpVgGywGlwoQ2AQIfmo+Q+SaY2LcSq2pVo5WXnRZ4VKbaiSeR59d/Y2pdnoiX29r/cf
	IU3EkUM0n1F6ANpdwCUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7AV-0000000Enw2-37PQ;
	Thu, 03 Dec 2026 13:48:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7AR-0000000Env4-1wIe
	for linux-nvme@lists.infradead.org;
	Thu, 03 Dec 2026 13:48:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6BE29625BA;
	Thu,  3 Dec 2026 13:48:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D90541F0089A;
	Thu,  3 Dec 2026 13:48:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305690;
	bh=7vMIm8t/fvFh7qgygBmxsKH/AcxACk1jAAcybxJK6Js=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jbQNGsGII85mMc+/Hu0OpRb5Ez8uAovf2/sb7dROi6vzeYevIUF7okqBOGtdgWglu
	 MzU1eTWJ6rV2mAEOcRL3APwFeDHKirRMVVK6neOenAzZtT+PboIVZOnShbd3GQJjR4
	 eQxMPaYl79iUnHIo3ya7Qpo+q6qTvoBg13sVDqZe6OYOmLG3Owa5kovXcqtLFsZ+t+
	 jOpcHxmxNSlkWWpHN0XQSuQzzDqsEUcJ+mTM/VBphdY/a++TJYv10egbKlTnAQhG+Z
	 K2YLGlK1ndH+YMNq9ETD8/hUby/1cM15jNr5wdvku+u2wBRbcx5eDwJwvq4CrIuory
	 jTIKspobkWXYQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	kbusch@kernel.org,
	sagi@grimberg.me,
	hch@lst.de,
	martin.nvme.dev@gmail.com,
	hare@kernel.org,
	linux-nvme@lists.infradead.org,
	axboe@kernel.dk,
	Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Subject: Re: [PATCH 7.3.y 0/3] nvme-tcp: consume TLS records without application data on a live queue
Date: Thu,  3 Dec 2026 08:47:41 -0500
Message-ID: <2026-12-03-1-daily-reply-0013@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202-live-stable-7-3-v1-0-a1c81558f118@gmail.com>
References: <20261202-live-stable-7-3-v1-0-a1c81558f118@gmail.com>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Backport of the three patches that failed to apply to 7.3-stable
> (FAILED mails of 2026-12-02).

Queued the series for 7.3, and your 6.18 and 6.12 series for 6.18 and
6.12, thanks.

-- 
Thanks,
Sasha

