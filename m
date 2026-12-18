Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45BA3606A334
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 12:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l8wXVKh8;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qIXIP03P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yzO3lNezJ/leudL5/SiCyEOxtRmZA77CElIESsqY4Ls=; b=l8wXVKh8IXwQPW
	Sjk+pm7vvLKEV/Civl94kdIUatjMa2y35G+TiMXSNgOInk4F/ZFuRSsiyAoRDCHFvok698U/0/7H3
	5ITtLJo9tTAVj5QGZFi3yxASxhumsyWrMiY2qR9HUVdWuIjjePdDK6nVRb++6ZBGvvYfBi9msuSyv
	XME5LzuiLKgZj+Kd/n0ArQ/nsHsL1RqPOX/gr3Q7E1aIwJOp7pWFuZjNhqwSKw5P9kyIL6/qentC1
	XF6Xv7NPBHO6T7I1MihFxgnztNAjaP7QGP89zp1zJEN+gpvK0drb6UzaqCBk7WnJvCl6sy/Vnntsy
	voYu8jB27mXPU3xGBC5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWd1-00000002JrO-0w0I;
	Fri, 18 Dec 2026 12:00:03 +0000
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWcv-00000002JoP-2xc3
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 12:00:02 +0000
Received: by mail-pf1-x430.google.com with SMTP id d2e1a72fcca58-8f2384e6587so177344b3a.1
        for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 03:59:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1797595197; x=1798199997; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yzO3lNezJ/leudL5/SiCyEOxtRmZA77CElIESsqY4Ls=;
        b=qIXIP03PLyGDq6viCQKTYVuD1frKuysHiABjvtHr6x+5yxkXa5D1p7LOXZrGzoalI7
         wKx7SB3lE4bEioa2zpfkUJaipkfc9nq1pKuKqiX1B47RpddSfrqda7uQUKSYtyn2bJWm
         nLkNIM/XBE0uiyeka01GT12YJyvJ7rrIB1qxybR0asm55nQumcW6nUrwdG1TC+pIRWqf
         XMajkCXEUBZWSw+WQ4VFiU34l1c9kSzvQlW2QMTS0R3Hg7vE8MCSkScfXrWZWrOZm+U6
         v88QeWVXvy7WwKqF1Pu/HBDU7NSBDAeAkIq5mkMDANSaGN8eijJPfY7UXqJHIvmxoxKf
         cRbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595197; x=1798199997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yzO3lNezJ/leudL5/SiCyEOxtRmZA77CElIESsqY4Ls=;
        b=tGU3Y+2YtEDHx1qy48jJw/nr3mtyKu0VXy0LC3FmzjAnHgVZg7a0Mqao5iraDS78IE
         aGwergX0vbtOHvm1iM7S/ZGdH9ej61+PYfWP4hfSpnbXxW/pZN0lMZdRS3rxzSnSgKhl
         FZ0knzTx/25/OcIBSLAd8rDMXc9+1I0LbRyisfrW/MnUZ7kmOn3byHQNgFykUmh+MbZ+
         e3qNFVNWOa8uU/yxAXDvptxOxnKdA/wBOABjGWwgZEippWfY0KZxvy2aIM58EltvHQNF
         bKxQ1eLWFzW08EZHEEkJSOHTp1TAbYwMSlUpGc2C0PulQ2FU6VeN9Iow6+Fq8cjWl0OI
         ht0g==
X-Forwarded-Encrypted: i=1; AL+hErE/cFSFlefWlYlMq4DNI7wzN+iC3FU2Rls/a21pKEvlDrbrlkGSfg7rTnfunP8f4eWrkt6ihmUnvf+g@lists.infradead.org
X-Gm-Message-State: AB4q+uH0V57KIFxvA6Y9tu1qUMAmf3BxaDm/zmjgj892u+WIrhFI+dzy
	iLti2oK8iBthJT4GXySAYgqcp1cDaqvhqAgLEZ00zjwN31sKxZtemYUXdXKTe+Yt8eMckKxAnVK
	YP1r/s5A=
X-Gm-Gg: AZFdTZfJQ5jqqHW3oh6XD/4fWpDXnqUshJ1E8/Avur0FDuoUwawRK1EqTqnz6kFHqU5
	e/q7fvB0/GrIcpn53aJ5tDfeJQoax5Kmi2Lcyvi0elbnSAE3uM5ibRmRYUaXcekBG3l7cS0ttoc
	S9wcCspIOiuy7xvUDctoct8LT8uKtJRTbRfroRfeN/fZIbH2VGiVu7t6r/6jcLKoeJn4X/M6Jr7
	3FIxA2qBp7cqrwR50hbun2J69E3jnkPughVBcyMI72wjD56pU6b7mx8SDGcThWCC0hkHtj53964
	xN+LInc/UT5ij2SR0Rtc3+Pmj4ML3D5/tdAEYkyFIqpMHQn+EoX9VYL1Aq7QyjSPM99/vgQSSxQ
	fOrSwxI/Ub+f0zHKBKoJ64VY7+HoM6I2QutMf52NWAXMcdKETfeo3L7wUJDfwIjsEiYP5jR3Hr0
	iOK7h3DVTc+RJwnRbIOuhziyKcD60ndMikEOVTwiRBkhwM6SWc9ynjAg7Ny90dvzqM7LSlRx3Jd
	LyfscDrshRuTUWDcfmyOYspxz8ZwiSaMaTksSK3vhgZF2EvX4byWzq69Q1f/D1C6p6FAa8CouYl
	WhWraFni0bjX0rxRgZxXDx2abv69CZpNKQwUPl2TnMP2V9XbEC+wSbkkbNdnnkD1OOIBZUx66tg
	bYlRAGE050OaqIpykDnH4UXV0u/Pp6R1GadDixPP46u6BJDaYCAnnDjyBRKw=
X-Received: by 2002:a05:6a00:ae06:b0:8f2:25de:785c with SMTP id d2e1a72fcca58-8f225de7c36mr2174828b3a.36.1797595196673;
        Fri, 18 Dec 2026 03:59:56 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:1cfb:def1:920c:6c9e])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a6a27acsm11054123b3a.54.2026.12.18.03.59.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:59:56 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: axboe@kernel.dk
Cc: hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me,
	linux-block@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] block: don't hold the RCU read lock across ->poll in iocb_bio_iopoll()
Date: Fri, 18 Dec 2026 20:59:51 +0900
Message-ID: <20261218115951.1417776-1-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214063941.GB7377@lst.de>
References: <20261213034847.723872-1-yhlee@isslab.korea.ac.kr> <b975a6bf-d391-43eb-bef7-c7511e3251d2@kernel.dk> <20261214063941.GB7377@lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_035957_758489_83683ED4 
X-CRM114-Status: GOOD (  11.65  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 07:39:41 +0100, Christoph Hellwig wrote:
> On Sun, Dec 13, 2026 at 07:13:46AM -0700, Jens Axboe wrote:
>> Let's fix it where the problem is at, something like the below.
>
> No a fan of all the extra code either, but much better than the
> blk-mq side.  Either way it needs very careful review from someone
> familiar with the TCP code and good testing.

I tested Jens' diff unmodified on linux-next b9e6e52465c9 with
PROVE_LOCKING, PROVE_RCU, DEBUG_ATOMIC_SLEEP and KASAN, against an
nvmet-tcp target over loopback, nr_poll_queues=1, io_uring IOPOLL
reads, 20 s per run, base and patched runs alternated.  Runs with any
splat (sleeping in atomic, RCU, lockdep, KASAN, hung task):

  PREEMPT_RCU=y               base 5/5   patched 0/5
  PREEMPT_RCU=n               base 5/5   patched 0/5
  dm-linear over nvme-tcp     base 3/3   patched 0/3
  target removed, reconnect   base 1/1   patched 0/3

With PREEMPT_RCU=n three base runs hit a refcount_t underflow and a
panic, and the other two KASAN reports in the scheduler.

On the poll queue nvme_tcp_poll_recv() completed 55.7% of the
requests and io_work the rest.  The sock_owned_by_user() check skipped
20% of the poll calls, and no I/O stalled.  strparser queues its work
when the socket is owned (strparser.c:360), while this returns 0; is
that intended here?

Not covered: TLS (no tlshd here), and busy polling, since a loopback
socket has no NAPI id and sk_busy_loop() returns at once.

->poll was first called under rcu_read_lock() by 3e08773c3841
("block: switch polling to be bio based"), so I think this wants that
Fixes tag and Cc: stable.

Jens, do you want to post this yourself (Reported-by from me, and the
Tested-by below), or should I send it as a patch with Suggested-by:
Jens Axboe, plus a separate one documenting that ->poll must not
sleep?

Tested-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

