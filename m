Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 433E5606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 08:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J0Q5YQYW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPcPN+K3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=au0bzafQS+GSKc+EigxjH4RodP9ck8Qb5kqzUnjCTso=; b=J0Q5YQYWPNhHBG
	kJKHj9XllF/MNag/LKa4Pg9P0AJIcL53LuIzGsHET7lkG2HyNAeF0WGfn01o/2QgEnqp9hlgne0M8
	u0rUq/o+vTlRjAfmI4mELy2Wp+/O1ltV/f7j7kgy0v/jKWNHOjrN7FJI2oUQC3Xl0pnvpaIvVEqTq
	d9wVEbfuRFzquHOU/C61ZDkdFpdgoOR5f312j3jG4s4N/IQ112v99BpJV7dk2L+7pkpChfnj//e9t
	jTC1CJuOeFDUJx1w7NF7Ck16ssNjGoIqDU0Gxeeo51daZSWVozhxoSNGPif+hB6/IqRbj0E/ZAq6s
	fA3rhW6IK6WDbba0/3Iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN8K-0000000HBsG-2gW5;
	Sat, 26 Dec 2026 08:28:08 +0000
Received: from mail-dy2-x09.google.com ([2607:f8b0:4864:36::9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN8H-0000000HBrh-1Txj
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 08:28:06 +0000
Received: by mail-dy2-x09.google.com with SMTP id 5a478bee46e88-33e5ae86ff2so912733eec.0
        for <linux-nvme@lists.infradead.org>; Sat, 26 Dec 2026 00:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798273684; x=1798878484; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=au0bzafQS+GSKc+EigxjH4RodP9ck8Qb5kqzUnjCTso=;
        b=YPcPN+K3w4qtLfPhbPVg5azBjOtwbeijszkhWmWw0vpB8ZbyW9hWc7MnQDC28ovTgY
         EX1KllvjwF5gnBuywEpsItur80tH4Z+x3KNObJw0K6c0by9Cy3apSwYNH3/iwPj2sAgk
         mH25Tf3aGjA0GMZ38UI4CFWWSCGUjdcxdJCapcyR5r5fDcHNumNl4p2RnKDstOBJtLn7
         Jh235gaHpnq3NxHz4/d4zU2HdJjKYwLVpwjDQPQjbnTU2OD0s+itY2BfjWkOp5Vwa9VV
         MU5Ty8gx2VB5X64ITQjYMuDF5/6zJinlO7uRVWveRlh4mg8vol3Oq5/4ILVWmG6LHlWm
         ft9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273684; x=1798878484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=au0bzafQS+GSKc+EigxjH4RodP9ck8Qb5kqzUnjCTso=;
        b=wFcWXyQqB3rLqDPPtXxdlF9sxrBeomgFZOUB4oUaA8MvZoJR8bpWq228qrb4N4mJJe
         1FFxuDZroRBb3H8pHiFiF9soG6PY76i5WdoJ8bKiF/LFz2AuWkZfCDEik3q/v/JMFk6+
         dylDABuqW3d2bCNLBbolebmc4atzniQeOf4/sGrO7u5oiuniTR3zgM0oJuALJ8x62JP2
         MpZSH3A4UzvaNaZ/suZT9VIrRoUl0ObIRWosQJRo8Flbie/2ObS+Lad3dvEPmmhIzFb6
         ykNwKwyOBPRIGWg6Fgdfh6lTp2XewLBmIi4KUSMfNAwNONWrdi0RmUs5tY2A90BKAaKB
         F4+g==
X-Forwarded-Encrypted: i=1; AL+hErGz4S6jGw4hziGyppJzdOpKGqHgdnErrps56Biq3hl2jNVl/isfKvuLZBaf6zplr5+grJ+4y5i5fI+q@lists.infradead.org
X-Gm-Message-State: AB4q+uErR4NGdMbYHmJfL+EwsN0QOdkvL4Fc3ISdpty7bWEMs2ESag8j
	1h0CrU6VqTu9+bVRFbb8YqVWiUT0FLzLB9eCd5ihh0omguRlSxaaiYdc
X-Gm-Gg: AZFdTZcCSpCeP2iW3eq0iSiUih4dGhN07rYZ+UjPwO6KBXDXSRl5IcMupBKJDdVr3S4
	jZsGGH0UYepom24VxDYzaZ3LordciBZmfI4wAhdT4ekOnhEb/gT/LEjrEGb6JdivIWw8+a98XB3
	yDe2AnNrPaqPpwkSrJ32EIrFTIvAfBM7Gvw7IMlkDlRBfuAvwaCEp1D9rnuB1QbHhK83RwIcFbL
	DBde5k9pfk5FfxlTCH6uhzKmOqMiH2vomrFQ9rKaNo7f1GZY8g8F372w6Pbrk0D4HfoCg1a3d+7
	hD11U4Tg1XmWkb0FfbZqPUFvZUATXhsiAtx1Arw/P88K/35BhshQHckzCSG6SZTzPOuaQ6Uonxv
	toqRwOQc+RdzLD9aVMay2KIttiC6tl/Sru6zPHPNE3SQW9S1oU0zNjMXx9sd5byoBAVViNeLXX9
	yjr/fng0t01nbmeGYXvxKKaa6OYKPqdOUPq/tM/QXSiWc/pK6jYt3+R5y4Vqt6jwrT00N4HMOuP
	cgIjFZAh2Pu/HkVq9NxmJ7IIf25/FLlGcWZGs0CMEeptVk3HzHBYO5F+CpjeNIAx8/e5VDmbSEW
	Uqfsk/92w1IQtIolAaur3adzV1/7zBevRfij/xKOXe8vuf/9A5me7OX3KsCjo9eAEZAwoNUjo0h
	4zg==
X-Received: by 2002:a05:7301:4195:b0:386:b894:f6dc with SMTP id 5a478bee46e88-38b181e771cmr21433071eec.2.1798273684423;
        Sat, 26 Dec 2026 00:28:04 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm21064027eec.7.2026.12.26.00.28.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:28:04 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Cc: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>,
	Nilay Shroff <nilay@linux.ibm.com>,
	linux-nvme@lists.infradead.org
Subject: Re: [PATCH] nvmet: fix hang when an AER runs during admin queue teardown
Date: Sat, 26 Dec 2026 08:27:55 +0000
Message-ID: <20261226082755.2120071-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226055119.18189-1-soumyadipsaha1990@gmail.com>
References: <20261226055119.18189-1-soumyadipsaha1990@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_002805_419532_3956C5F1 
X-CRM114-Status: UNSURE (   8.35  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Soumyadip,

Thanks for the quick fix. It works in my tests.

The kernel was 7.4-rc6 with the NVMe code of nvme-7.5 (aa83af9da4f6) and
my discovery NQN series, with KASAN and lockdep, in QEMU. Four threads
connected to the discovery controller and deleted it again for 60 seconds.

nvme-loop, with nvmet-wq limited as in your test and all CPUs busy:
  without this patch: all 4 threads hung in both runs, after 12 and 13
                      connects
  with this patch:    no hang in 1903 connects in four runs

nvme-tcp, without these limits:
  without this patch: no hang in 779 connects
  with this patch:    no hang in 835 connects

There was no KASAN or lockdep report.

Tested-by: Jiayi Zhang <zhangjiayi1014@gmail.com>

You already have a test script for this, so I did not attach mine.

Thanks,
Jiayi

