Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC587606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 05:08:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iHI/B20k;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZhSMDyr1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VB9aoIo8HqgTBG6/bNILdLAwPhENY71WnNnx+ifzOYQ=; b=iHI/B20k0MsFjxCOFp9aGtXIJQ
	nv8yutN5K9utGtGwe3ucvlAvWF7uMN06ZZmlYpefJ8mpGf39Y6EyFYCfml/2zgCQz45xDHixmT/bF
	l9k+nQKghaARdmwfofalFFsTlU7S5rP00rsdGS61w0kdwnfV4djWnFd2n+8a5DjRmAihX8LpICNXi
	ss+nYXG/KnHuyErDLMGNMDMuB25NPX8mI3sYkce4dMnGh/2LPg50bWrKQoM67x7QPRqdLztgS3Bol
	Okwzb2y0I/D1nkROBfO9Fme/Zr1BW1Yl7Ax8fv8McNDVbtCaHUF3VK8zo7J09ftXw7eyoJa0YQ8ec
	aRtsIQZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xilva-000000053tv-3TwL;
	Wed, 30 Dec 2026 05:08:46 +0000
Received: from mail-qk1-x733.google.com ([2607:f8b0:4864:20::733])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xilvY-000000053tZ-06mw
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 05:08:45 +0000
Received: by mail-qk1-x733.google.com with SMTP id af79cd13be357-9524f0aecfdso850141785a.2
        for <linux-nvme@lists.infradead.org>; Tue, 29 Dec 2026 21:08:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798607322; cv=none;
        d=google.com; s=arc-20260327;
        b=cZXKy3ovAH2yOtx1+ZJIOd4o6yvV1IMTll5OWOoTy9lNl2/tUYir3QEH4WvaPgFQf1
         kcZcHw5e6bkwbExegp9GQOAYlfN7sI1uos6ZHMUYdOMFHb6nG8Ag/NkZNMksoCsFWiZr
         ppc9TOlyT0J8vehefeiRLF68Hh3qCmU6YRO4sEvuu3l9jNHoMwel5W0RGlOm3s+mTc4P
         9n/13mSfX1KxfMVrKlP59LZH36sz9hjr09wBxADCCsRPraT7k6Yj1As64mOIKMQpSuIw
         N1g+Zce/Onuz4MTAVlSj12nkMm6gIvpk+otP8FXNhG3e3v8xhd5hiqYwlH+o7qaH9bpd
         YZww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VB9aoIo8HqgTBG6/bNILdLAwPhENY71WnNnx+ifzOYQ=;
        fh=c6EKJY7DGKi41KlNwZy2AknCQkKqyv8/2uAReGXoMzA=;
        b=rArTetpkDCSO2vj18bZP+nwfqxTddWQHm2LyL1hTSoKZhH/9F5gj9mnHC0oyDGQFM9
         H9mQMCl9enChT7pi05kFxZTWBp3ziBpKIFREOx7LNYCW5bpfvmusdbCplvVlWVRD7ART
         Ffv2pcvXTeog8SULPLTmGzy8dX+UoHJEkKwsJz7VUNw0SuKUZNynJjdfjrGQZo0qZRLM
         PgbK1PnUnv+kQm2ev+bBy/AegkiXICAMF+RMCAKHwM8Wpf1UitUovhA2l4YzF2tiUe+k
         I+KUxXlgO4nABEhalDyQgTE+2OBiXVfyKindzMelMW9P6BKfRAgr1A33fYVept44tzLl
         DLgg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798607322; x=1799212122; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VB9aoIo8HqgTBG6/bNILdLAwPhENY71WnNnx+ifzOYQ=;
        b=ZhSMDyr16fJqlF3wM5g2EK7QcznWpd6R52/+Lfbj+PDkmMlLMEF21ukf04ov8XTSNa
         LY7gjXvlVqtljUVHlSInoK70TxTDlVmqYxgVgo62LwcUZ4J9aq/jdVFt4J0FV1cg2W43
         Goedie0s9Y47AbuqQcsFLU1YIMouwVZUzBehhntC2cJZfBd7JgPlTvwqGGFCvTwa4yC4
         uCuqRFBbukyM9UgrEJdvhl1AoQvkdl13LRM8fLEuB5WgS2Ng4DAmzavIYplMlGK4wsHa
         eSo9tpPGz527i9Oa4ogz6VjTBynqFcUl7VGjf9N9UjEYg9/iKHUwfxHttQAoxdY4h4hb
         l7Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798607322; x=1799212122;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VB9aoIo8HqgTBG6/bNILdLAwPhENY71WnNnx+ifzOYQ=;
        b=OsSA0QoJPHmzz7KbBrD55Fzk7q1tcqgaZ3z1LZGqe9cwJOYODojP6hil2Zha1s8J0p
         Xi4TbpTAGcsk2fJDgV0Dpm/Tlg/pZWbyJBkB1qabmYlqDmYwcKnbJWfWWAGzyOE7Umdr
         7retAeSG5E5c14aVt+znuQHukz1tHk7ejKMqTbIM3QfZbJBP8/ADk9GAkglvA/0ivWhD
         pHoSG/aCs+CC1pDxAAyt9vDiujWefRsOkEvmhvrHvFq5u5SKZUL8iAL21DuxlBOPjSNw
         tzai1ynqs3t6pJXIBls9/Ny7OpbUyJdphxDreDuZqWoHU2W6ELBifq+ZgyP7EpiAcXTS
         HtRA==
X-Forwarded-Encrypted: i=1; AL+hErGpfm5dI+wm0bM7GGyB1epu/FJDm/CtM9uiNFatC0s+4M7TjnCshVTWEclJIanF3ib78+QHFDPGr8Hp@lists.infradead.org
X-Gm-Message-State: AB4q+uEnQlRiuKv927fNbzEgIl3r7CS90ugFSWjWF+NSdX3Z19Tdnqox
	VgZouI8FpHZ66LtWNxzss+9j72apNYd8wbENP1d2yUhSVPn1D+iTHb0QM/HaQ+Svzoz4e5PsMgT
	TYNy2Q2UNsdk+cJl19h7NDziS7qvheYs=
X-Gm-Gg: AZFdTZdpXOuB1ahcksCr9V33Gz0ig5cz13B5J2/aNabJVqv0WiFbWGPpN1r/5Y5uHRI
	ZVPFsa8yV0eedDnc77EkDrirKVe/FZd2ScFc4ZPTl2x6a4q+7HTg06h3DRb7b2DuxHJf+262dP0
	jWFl1Ieb4/OkjzClNN7FDoyPFlEMFmkfczzLFYTNtBtYk7KPcDODdc5Y5iDazBAv7Gxn90289uQ
	BHrPHHwC5z27J3Z4Y0mw6sTnTVXRszgDrfBs4dGYzSDECMDNBVi5KHwgVd2bfmPg6S9S4DaCJpW
	cN4yUhLOgNbVSDmeLhGDqKujXBm0pec1jagGNyi/wKcMu4K0RUOqDwxQpQjV4XlMOREUoAJfzS8
	i0MJF57BB+zUqOhBu/Ogt0mXHtGNPqt5ZrkZkeIb2a1bQdVE1I+gYRxEteLlVd0dYMfDPft20QV
	qGfLCnxSz7T0MJEbBsImqejJCi7UEvgOwpSF6iLXdDdhid/S8uSOrv1MQvS9wLAO/XTXJsRIpj3
	k1b2XwLfnoODX3iize8kjnD
X-Received: by 2002:a05:620a:4512:b0:954:e28a:f9e3 with SMTP id
 af79cd13be357-9562d1841afmr4742081185a.67.1798607322449; Tue, 29 Dec 2026
 21:08:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229151457.1399451-1-sashal@kernel.org>
In-Reply-To: <20261229151457.1399451-1-sashal@kernel.org>
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Date: Wed, 30 Dec 2026 10:38:19 +0530
X-Gm-Features: Aa3M54ohCsQe9hXFX_Rkwb91RUT5d_ts9hoffM4bCE6bvRmB7fFlPcEXI2isThE
Message-ID: <CAF+NdqFJ=Ud7tQKts4aTLCrOjJXSMqLELCc6=xbfU96L4ThhTg@mail.gmail.com>
Subject: Re: [PATCH] nvme-fc: mark a completed AEN op idle before it can be resubmitted
To: Sasha Levin <sashal@kernel.org>
Cc: Naresh Gottumukkala <nareshgottumukkala83@gmail.com>, Paul Ely <paul.ely@broadcom.com>, 
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, 
	Sagi Grimberg <sagi@grimberg.me>, linux-nvme@lists.infradead.org, 
	James Smart <jsmart833426@gmail.com>, Yi Zhang <yi.zhang@redhat.com>, 
	Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>, 
	Mohamed Khalfella <mkhalfella@purestorage.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_210844_097458_6B410378 
X-CRM114-Status: GOOD (  10.17  )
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sasha,

I could reproduce this and tested the patch in an x86_64 virtme-ng guest
with KASAN and lockdep, on nvme-7.5 (aa83af9da4f6) plus my three pending
nvme-fcloop fixes. The test is blktests nvme/058 with nvme_trtype=fc.

To widen the window I added an msleep(50) right after
nvme_complete_async_event() (test only), in both kernels:

  without this patch: crash in the first round
  with this patch: 10 rounds passed, no KASAN or lockdep report

The crash is the one from your changelog:

  KASAN: null-ptr-deref in range [0x0000000000000028-0x000000000000002f]
  Workqueue: nvmet-wq fcloop_tgt_fcprqst_done_work

Tested-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>

My use-after-free fix for nvme_fc_fcpio_done() [1] changes the same
lines. I have rebased it on top of this patch and tested the two
together, so I can send a v3 if this one goes in first.

[1] "[PATCH v2] nvme-fc: fix use-after-free of the controller in
nvme_fc_fcpio_done()"

Thanks,
Soumyadip

