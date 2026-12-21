Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDDF4606A336
	for <linux-nvme@archiver.kernel.org>; Mon, 21 Dec 2026 06:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vWrWjS5/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVC2C95t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=F+jiBwqSE35j+kabKHeYqd/6AWDABVfwokTxqr41mzU=; b=vWrWjS5/Z7hW1l+bEtHwMW0lx6
	gR4+0zaKUat+3Dt0rmtxRFTWAkD+9TbXn7SnIowgazMbRMgcIZugXkK3pUroxAMJQijbRYzKgLD6R
	XXBEmL4Ke8NfiWKfKfVLqYyGylISkrmESuqtFkkxB8t/l9TcagztkI+Ha2MRR6UPqD9RJaHiyXJ5B
	wWwDVr3X7/+umIIs7T++ewrFv0VJse0sj/x/T0ZtbgGwJgCsZweeJ+vd2/tJJCANaWPvxA7ZDOM2N
	b7l6+nqrIAnEmW/o1CAMdct7TDNR0TNeIYeWZs1pBa2jbGGAeiKBizYRxzFlXqnybXsjx8L+HP1Z8
	Rl50Xyhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWmx-00000007GCA-1Uh6;
	Mon, 21 Dec 2026 06:22:27 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWms-00000007GBD-185A
	for linux-nvme@lists.infradead.org;
	Mon, 21 Dec 2026 06:22:25 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso23561355e9.2
        for <linux-nvme@lists.infradead.org>; Sun, 20 Dec 2026 22:22:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797834140; x=1798438940; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F+jiBwqSE35j+kabKHeYqd/6AWDABVfwokTxqr41mzU=;
        b=GVC2C95to5wP0eVlujV12aTCBgpG+nqu73k6lIDy5jiyHUsv9YL0GFQzO5Zwz1RqtO
         wr8y1T3DH4amjEI6cXVmNbc7gLAbIr0Q0Z+J49gtMvBv6WGewCXu6i1tRs42S18KU7kb
         t1gnjWvOoP5y+9T8calx0PdDOarwZFcd7oQ6pibVXtoOHY85jDJCx3k5hujVhW9cqC1A
         8akUGkvyV/BT+sdOeyuSoWnPMbxL9EIdh2e3sFpoLa/lzoW0D1QdsnO23ApZ1+3OiaRN
         lyxR+tgr7UY0fgxlqDDyXTbjrdQ9yTxtIpMhePnj9vT5B9qrCyMh7hp05kpx2j4brVyV
         nFiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834140; x=1798438940;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F+jiBwqSE35j+kabKHeYqd/6AWDABVfwokTxqr41mzU=;
        b=f7JFKRoh5Jtot6h5Lt9fR8fqihh8w5iNxnOMt2cTQHJuDOSKwdTMUQRgYPOunexKnN
         qveS+ttoAcmGSipGzccKa8GA/xXjWD1qtT3/XQU0NxRG252LHfsOzM65UhIBrlFNVHJe
         F2h1mmnSwSwcCShiGkmAsIy0S85x1q7Zdpfc9pQ31sB6Hj2wsT8PuEkJoT33N1IRrZJ1
         AJsqEZF14csHtFUhkObYo7BM2SDOwra3RXqOdY+ybsK5oIssNT/rVsHh4HRg8i4RvvCk
         rcg5AP+RABZs2X4tZjLpKINj3svn365ETCI6mRRefS9rqSyGq8SUT3xXKlkaVl+eDsIg
         hMrQ==
X-Forwarded-Encrypted: i=1; AL+hErGdHsRUFUG+ss6DObqLmu1xJ2eD1/WqidZ8okoRdNYNo28j31t3RyLjswDI7AcpXgphkfxgktl0TAdP@lists.infradead.org
X-Gm-Message-State: AB4q+uELUeWmh0TMK1UfFZGx/xvibwlcg7oe6K5sCazTz9Q5N3kPKlI8
	S84Xwnz/HQs487vQmCRB/LWiKZ9MGaCkiVz4J9uKpgLutE1nV4t6lPrJ
X-Gm-Gg: AZFdTZe5fIR8z0mMF+vUvvgTfQKzrPtsNhpM28RxSr9g5zaWwG4uzMEXfBRCEa0Xt0S
	5+uWqp9KZDKBqh28dAu+HrC1IrvoKhVpWTzNduuOVovBYj2vQ/5e3l47eZD345uhm7nInDTbHsh
	kqAjX8xDWudju+Wr9lov2KS6g2Lgg+rtkwcaNkWO62Bq2X9nhDuai4s/GzdeSeQwRG4da5XuPGT
	nc6tc4NuQCEUjKNu29zylbxcEm3PUzPcNhbvBFIlXwlkQ3u/65t2jEef7dunsyT7EiKUqFodoH3
	KeIklXCVFaP+i9kre2NlwO8Tbaoh9WEb2nZa7KAlWKZ2+CQMIiHrHNqCenLRx/kwseba5bXmWyf
	/txa7gJCp68F14XI6zXSCnmlrxAkvdZIeIihGvGeDtUBCfubgdF1iNpePsJGZ/hjZiB8MWFS1ci
	XYpxgQK2UcOS5Lhx2+gjzpRbDP0Lz+hEIwng5EWe5vOcCctm4plrfPrVYjB/C8rmgoVVgALxHWL
	di3tb4c7zowhR2585bHn1ZxUiXnQWQlJ6dUwe3lJDWpz4Jc5ABj03/CErChjxs9FhZaKF43r5Ur
	H2qIiH3XDoX7ebwoO26jjVhvnmNwbNZlJpARbftF5LHZxVBVeU2fohD5/JV8vLOdfriORPcvQRW
	ISRy2nGWGe6lCO4ZUZPmEmj6cHvBJJ1+x5pt3laYtpquCBuTdCd2Pa2FGSY5FSQ==
X-Received: by 2002:a05:600c:4f84:b0:4bd:c354:3892 with SMTP id 5b1f17b1804b1-4bdc3543c3amr19550585e9.2.1797834140116;
        Sun, 20 Dec 2026 22:22:20 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed191sm178584335e9.9.2026.12.20.22.22.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:22:19 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH v2 0/3] nvme-pci: hibernation fixes
Date: Mon, 21 Dec 2026 06:22:00 +0000
Message-ID: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_222223_730087_EE989B2F 
X-CRM114-Status: GOOD (  12.70  )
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

Found while making hibernation work on a Surface Pro 11 (X1E80100, WD
SN740, DRAM-less).

- 1: allocate the HMB with NOIO in the reset work (new, needed by 2).
- 2: free the HMB on freeze/poweroff instead of re-enabling a stale one
  with Memory Return after restore. Found by reading; no failure
  reproduced.
- 3: quirk for this drive on this machine: no normal shutdown in the
  boot kernel before the jump to the image. With the shutdown the
  platform reset itself in 16 of 69 restores; 0 of 102 without it.

Changes since v1, all from the Sashiko review:
- the shutdown skip is a quirk and restarts the queues
- the HMB is freed after the controller is disabled, without Set
  Features
- new patch 1
- order changed: HMB first
- notifier under CONFIG_PM_SLEEP (W=1 warning with CONFIG_PM_SLEEP=n,
  reported by the kernel test robot on v1)

v1: https://lore.kernel.org/r/20261220075435.1269722-1-ramonjesusmiranda@gmail.com

Tested as a backport on a 7.3.9 based kernel. Builds with W=1 on
next-20261218. nvme-7.5 does not have NVME_QUIRK_APST_BUF_512 yet, so
patch 3 conflicts there in nvme.h (context only).

Written with the help of an AI coding assistant (Claude); I reviewed
the changes and the results.

Ramon Jesus Miranda (3):
  nvme-pci: allocate the host memory buffer with NOIO in the reset work
  nvme-pci: free the host memory buffer on hibernation
  nvme-pci: add a quirk to skip the shutdown before a hibernation
    restore

 drivers/nvme/host/nvme.h |   8 +++
 drivers/nvme/host/pci.c  | 107 ++++++++++++++++++++++++++++++++++++++-
 2 files changed, 113 insertions(+), 2 deletions(-)


base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.43.0


