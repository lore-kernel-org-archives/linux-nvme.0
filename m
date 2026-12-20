Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B60606A333
	for <linux-nvme@archiver.kernel.org>; Sun, 20 Dec 2026 07:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Da9UMsq/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wh4wfm04
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=N2YdqYCXBawNSdAAGOU1N+8xSWN/itPmEGe9GIBLv94=; b=Da9UMsq/FDre1VLpT9pQyvbBwj
	i2SPUWB8WmQ6sSWejfaQcjYS5YDFyZeudKsvWZgt8Zf9dswHNFAY7cDANAHatrm6t1QzRbDfFLTpQ
	aEywHMABNL7VkIhwIFGFLJw2CdO9FF+A35JE5h/nH6/KsKXBB/NDhuA8nx78vEIKDbafnZJsppMLu
	jw9o7iY5h58VL/W650tQZF67oyt14ZtGF2IOHcTFISAWiNdDY35o9przPJxRjEvrXMwtleIhBAy5s
	JEohdK4sYAkv70mldMJi0qOeVg8THSEAu8M7zwFHgKo42Wr788DLvS9MwxOCmBSzfNV+4rad5Pe4P
	loTgcUFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfBl4-00000005pov-1lPx;
	Sun, 20 Dec 2026 07:55:06 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfBl1-00000005poR-4Att
	for linux-nvme@lists.infradead.org;
	Sun, 20 Dec 2026 07:55:05 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1603260f8f.2
        for <linux-nvme@lists.infradead.org>; Sat, 19 Dec 2026 23:55:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797753301; x=1798358101; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N2YdqYCXBawNSdAAGOU1N+8xSWN/itPmEGe9GIBLv94=;
        b=Wh4wfm04pbNANZ8mFpXpsJXh7pUol4tND0TznJ2hxucBTg+oIeZ5xe6VXeihwKgEAa
         XGZogbeFJftuQ5t4eoIcyMdKLrBDxKIIYW1HRva5au01PnjmM+Av/ylGSm4oMXM/aA9g
         LJo3NVHeXJxpkNlqkmct879GgVnSwH1yfG1HRvx9YGZsyKdMXCc+ClgSLKxvqCdXVUWv
         lChBcR5+PwTxZ6ExzEHWXP+C/G5I6jrDebewzmaEqd7BqsKOcCYsm6henFUilgT7wEwn
         eBHP2o6s8zUHrixuhNMDEEiRERSeTRkmn6jYujFkL2BMyN3rTk4bA75YqPA6M2F4Yo9C
         9TaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797753301; x=1798358101;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N2YdqYCXBawNSdAAGOU1N+8xSWN/itPmEGe9GIBLv94=;
        b=zWOBdnb1ysmS1W/nrNajio7zIupGuoI3tpz82mhwDVBe5/OiHtYJ6nqfHmBT4ztVjm
         qmHZxcCniliOYuMmjp9Du5gXelbjEldUhi/eMYcEPmApYY55KJyPKWLcNFuoHIg9mioD
         1ufEBuRxUgvK+oP+4rySch5o1qEN6U2lIIaKMJIlyya6m1tXDoWaWCaJ1IGC49bx4F2U
         EpIi5Ez4nsZsrHQlvUAui2ZK3jIf5dHTjZx9wW0lH9PSGB5MZo1gUlGS8G6oRp0Y+yhQ
         2tnO7kk4Np05venw/E6x11LP6r+NoXSatjrMyIVYcnhTFff20QQLgoIyV63fhbC9PYr/
         HGmA==
X-Forwarded-Encrypted: i=1; AL+hErHcPFuXdYy1vu4qUFqvIk0Z5i0c34aRAPGqW3U6riQm7z+QxrmPV41ouPg8SdNfRwOGQO3Krk62W83q@lists.infradead.org
X-Gm-Message-State: AB4q+uHII3pdR4BDRztD5v/RHVKzk17uhyw7kkJYhf7A7ZVEHlE6sYX6
	Nrl7BxHRhK5RloGPJjm/qPGj8R21GYBBaJcvhiOEThIBs/MGXp4wXsxh
X-Gm-Gg: AZFdTZfq5372gUE6fBIAv1Y4DzJhxgTakAE/05GXwZGwmX6wNdZB4ARWZiB3qxk5Dhc
	bqSYgSaA0rIBU1awgalydvnfKiWlTSk8QeVqmaHD0tLXIYiTrjx3epAtJd388bPboj8ew1bSeD3
	dmJ1V1S+H5Nlrjried79GsngZ2LUzh9qoGa6IFQUFIRSLHMfIYvcXXuTRaD2IEeQvOj8UO/4+/4
	yHGnMsBAU9ZGwTeDHIUcZOfryWEXAEYYb3lEuBSLmQNW99fjDltQ96TYk/YupdCZkJzuTPQRBMp
	Xu2szWRCj/vx2qNd3EnKATDj5Fcs7CYvk7PfgzaTtxTdJrlf5HgmWS6rM1x5TJVtqPdmn4CNu9K
	VZrA19En0bm6bLYyzfwZ92wHzyH48xu/5bY3vjXBMpG40MJjnhe2q6EAnQycZCvTIYozVt+Vch7
	vVgnomcnY80KhXmccbzRk4zcQ701PCcBOERbOlo2xqRa4PHAV1ke6/mgV5ZxIjtpyUfG3AxYBzU
	ZXE9VdXxzDZgsJfebPW4toK/x/UT6DGGMyvojMi6FflZYqFcXS1hiiUaXzLwf1XWAvBcxGrtaYc
	alPf+BcfXZ0U7t86uMhe97+VEORujDpduBwQZ3K3TlL1KrW0kwy9zGJGR1xUmQqeiI4kSo19v3r
	S7M+Dknid12ypetlS8CiXGzTmY2I7AkvOvJdd0Urj80o/BC2p4a+j/zET0uSItw==
X-Received: by 2002:a05:6000:25ca:b0:492:3176:3d6f with SMTP id ffacd0b85a97d-4eee38b520cmr5876677f8f.47.1797753300759;
        Sat, 19 Dec 2026 23:55:00 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cce81dsm8774143f8f.46.2026.12.19.23.55.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 23:55:00 -0800 (PST)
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
Subject: [PATCH 0/2] nvme-pci: two hibernation fixes
Date: Sun, 20 Dec 2026 07:54:33 +0000
Message-ID: <20261220075435.1269722-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_235504_079138_703564DE 
X-CRM114-Status: GOOD (  10.16  )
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

- 1: do not request a normal shutdown in the boot kernel before the
  jump to the image. Here it was followed by a platform reset in 16 of
  69 restores; 0 of 73 without the shutdown.
- 2: free the host memory buffer on freeze/poweroff instead of
  re-enabling a stale one with Memory Return after restore. Found by
  reading; no failure reproduced.

Patch 1 makes the drive count one unsafe shutdown per restore, and the
cause of the reset is not understood; details in its notes.

Tested on a 7.3.9 based kernel. Builds with W=1 on next-20261218.

Written with the help of an AI coding assistant (Claude); I reviewed
the changes and the results.

Ramon Jesus Miranda (2):
  nvme-pci: do not shut the controller down before a hibernation restore
  nvme-pci: free the host memory buffer on hibernation

 drivers/nvme/host/pci.c | 49 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 47 insertions(+), 2 deletions(-)

-- 
2.43.0


