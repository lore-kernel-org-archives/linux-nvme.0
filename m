Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 589BD606A31F
	for <linux-nvme@archiver.kernel.org>; Sat,  2 Jan 2027 13:59:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kkiqzS4k;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8AbJ59W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6vYcgzxDKOxMt6LBO+p6WF2aaNpOilX2Os+zU9KEiX0=; b=kkiqzS4kYnxMZMn/oXUzUi4vMU
	/wO+3ptFY9XWvLLUsT6ZeTFevxvtsXUTt5oENXS+EazeJ9RhTN0SHlSecfxLbxMBlDGGm1brntSL5
	zNnUG1GpR56IeEOa1028Q6eR6u1q4+36rIG68xaDS6xgB9tqnCoOkfSvr4eTr9i/wzaGKA+BkhIot
	1XqcMbcHuFfTE4pEHijJ8ZDPRzlrgi5j2cn24XD/4SjXdgLfHnFdmk/5gzbFgZTDW9p6T+kYh2xgV
	0i3a4PAGf+Ian0NmiAtnS4h+BEh5C19M4fq2Z2NX5pKhxV3VVK//0l6u+OdQ4H0p9NY1ETkEkTyhA
	AeNbQ0Aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzdv-00000002a1Y-1mBC;
	Sat, 02 Jan 2027 13:59:35 +0000
Received: from mail-pj2-x07.google.com ([2607:f8b0:4864:39::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzds-00000002a0Z-2tMc
	for linux-nvme@lists.infradead.org;
	Sat, 02 Jan 2027 13:59:34 +0000
Received: by mail-pj2-x07.google.com with SMTP id 98e67ed59e1d1-3bcb3fd35bcso2690301a91.0
        for <linux-nvme@lists.infradead.org>; Sat, 02 Jan 2027 05:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898372; x=1799503172; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6vYcgzxDKOxMt6LBO+p6WF2aaNpOilX2Os+zU9KEiX0=;
        b=r8AbJ59W8XEk6n+79TwWs43wZLSusn7L+k4AJl7JDmNOPwOH5Tk0RQcmNXY/72QliF
         rpofYndGaM+/ukJdUAygflFiI06+sgJ1bbnO7dYw5kCvckFm/Vfttgiu+ocs8EzZgPfH
         kXZ7862EpAICTnQM7nH6SyIYzeTd9ApI4zL8H+tDBsuDmP5Z+khgXBnpZ2UlYqQTbgH4
         SjNJyLFknA0ZeF6Be40XEOthaS0GsOXVVcl8zVwtwuWUnUTc60YjW9JZVjEfsaG4lGx4
         SduPla3ThnyLAbppGUY+w4PaPEZPiV23T5HzC8sZG1xTRM4SuAsJNzu6yU6GbZfQsz2J
         ckBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898372; x=1799503172;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6vYcgzxDKOxMt6LBO+p6WF2aaNpOilX2Os+zU9KEiX0=;
        b=FZoRUUQ3gqaiYsUJH4rJ2dDYt/wdsjooJdFQMmJ213j1/ab1205fBY2ZHdH7L47259
         O4PB1xk4blhJbLqOSf8FdAOoTlEHcuV6hnw/Is+zTQ+Z9VwhjfStUcf17vxZazFVTX35
         jyfPXwPWJ2PKiZzGnAn/q9ut0dlkOrFlksPrn2EPKeLFbeac9ADyjX9PaApWu3LHmTKc
         y6lvEK8C2BEbrRlrpHq4VkLTUGxjoKOGOPKkbIY/2NXgUEwXqfiC8eLG5ttwZpySg/aM
         mocs7psDEVFJErGI4i3MEY9CJSo2EoieXj+fJfdpI5Ya+UfZsbcy1ouiwJFHTyD+nQEa
         k5rg==
X-Forwarded-Encrypted: i=1; AL+hErHoRXZ3TM9Hoo2ljEDMrWB+QEGW+old+IYwz7o3IPJZQC0BEGZt8tPFKWfyk5NlKY+gxr/5Uaqk0Lcv@lists.infradead.org
X-Gm-Message-State: AB4q+uFMTt60vibnNwOo/4tdmmXjnufG33TsJqbsZJ1Wo7qIOG9/+Xsd
	4ClwKYSQEKv5yoQyvYe/JVNQjGW1mRFXgQJ9QXRkX7QlkytOy7nTliFg
X-Gm-Gg: AZFdTZdK5GqU/ZDTPwqaSCTR3hRq2gusKKxaFTK+cRt+EpaLQsHEr9gQScCRYYq3QWe
	IOeVqe1SVkEZt7bjPNd094OHs48XbGe1wZNR84Or+B/tyWtblHuk2MsbOg4ZyUI3FP0+HTl5KV/
	F00BBpuB7M/u7Z4n2NVMrdMGw+XZtj2/c+RN2CN63Kh+9PiGRPSTgg7r8/n//JQ21PDsGDbvnRk
	nIktAoW/Sz/xUXgCIHrkiAjz9aAdBLuHwIzLICazwV2vHyDqa/bBoO7uZcPVX2gpO06MaSjFwWq
	Mtn5Q2aufEzJKxLEMGgSsBkM4pg+A5ybHqF4M8dbYLoMr3wcqgt88TOfeB43y8zr4mzAugwlZPX
	wgSE4MySNcAiPRUoiyU3WdCIkKT1Ir+Z0B9A45VWBGexllfbKVX3Y+n2TxR4OqERIMABjV5sT31
	s14p7w4weN7oqrlmivGhT1RSSl0Wp0DOMusmJCKOVnqk1JloEzyH5S1imkuSLF/vFoBlUJ5zX6e
	sl9dGv0kIsXepk0ViNTSM10gPHas2OrNLe+Ohy2ktko3s06rHxIGU/LHFZV9rnSxBv54qDDAMfL
	7xDDkwN4ABF3J75S9KnMGLdo4K39gK+Kl7X680UoJQzgQEJsoVsmYzZJhBP/ns2PAV8BaF9ljLt
	Bvt7/t088pHYCHJQKmfg7aHP5XZBhTrBcb6xIXVV6iQ9UE+a0Sx8mJBcAfYQ/pF2D27nls1OC0S
	xSrlYs40PPSi93BO/XSosOfadBpekqtFwas1OM2nIT4/hm0KU+rlM5d77uSDveLw==
X-Received: by 2002:a17:90b:4f44:b0:3b9:5a39:fd2b with SMTP id 98e67ed59e1d1-3bbbaeb7d3bmr28693299a91.9.1798898371646;
        Sat, 02 Jan 2027 05:59:31 -0800 (PST)
Received: from localhost.localdomain (111-242-183-85.dynamic-ip.hinet.net. [111.242.183.85])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm30779691b3a.21.2027.01.02.05.59.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:59:31 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	Logan Gunthorpe <logang@deltatee.com>,
	linux-nvme@lists.infradead.org,
	dennylin0707@gmail.com
Subject: [PATCH 0/5] nvmet: fix data buffer handling of passthru commands
Date: Sat,  2 Jan 2027 13:59:15 +0000
Message-ID: <20270102135921.307144-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_055932_734962_C6262A6E 
X-CRM114-Status: GOOD (  11.94  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A remote host can make the controller behind a passthru subsystem access
memory of the target at an address of its choice, unless an IOMMU blocks
the access, and can read stale kernel memory.  The passthru code sends
the data pointers of the host to the controller, and does not compare
the buffer length with the transfer size of the command.

Patch 1 stops sending the pointers.  Patch 2 checks the length of the
common commands.  Patch 3 rejects I/O that needs a separate metadata
buffer, which passthru does not have.  Patch 4 lets the controller check
the other I/O commands if it supports SGLs.  Patch 5 zeroes the buffers
of commands that may not fill them.

A remote host can still misuse the buffer length of Get and Set
Features, of vendor specific admin commands, and of the other unchecked
I/O commands if the controller does not support SGLs or if the buffer is
empty.  With an empty buffer the controller uses address 0.

Hungyu Lin (5):
  nvmet: don't send the host's data pointers to the passthru controller
  nvmet: check the data length of passthru commands
  nvmet: reject passthru I/O that needs a separate metadata buffer
  nvmet: use SGLs for unchecked passthru I/O commands if possible
  nvmet: zero the data buffer of passthru commands

 drivers/nvme/target/nvmet.h    |   1 +
 drivers/nvme/target/passthru.c | 121 +++++++++++++++++++++++++++++++++
 2 files changed, 122 insertions(+)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.43.0


