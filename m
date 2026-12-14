Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8C0606A339
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 20:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2c2FS5qD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aZwL0/l3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jc68+TtHYy5bVXoDgztXjjqd+Y7Ei4u22aGIusiFjkA=; b=2c2FS5qDhP4lp6
	S9989rWot8pjK6g5lWZjfXlXPIZ4y2jUKPu8zp0Jq711NUbTRUkBqaW7aAIcVqseosCXRs5TGvG8k
	7KKTB2FZjaGXChYldF7n1/LYHsTRJ1xoJRCwFvLhOyeeLGlVvUKBa3jSqyFKkaB5un5KMgrRFvtHv
	3Ixi7wE0MBsP7ycCUkbM9Fio/Z//V6B8nrvUNBthUTzDMl03V3m0qvLFkz1ggDiAAN+/aHCssHS3N
	/eb69ee6e+UHk4+CUrYLkVTOnF3YQ+3Y2mgD+8PuNMa86eq7MW+g4pq+LsMxKAkdiZPQrEcWA4UhZ
	CcHYvRx7TWADyqwIxOiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCH7-00000008nf0-2T0p;
	Mon, 14 Dec 2026 20:03:57 +0000
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCH5-00000008nee-19AD
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 20:03:56 +0000
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3b5f0fe6f68so497876a91.2
        for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 12:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278634; x=1797883434; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jc68+TtHYy5bVXoDgztXjjqd+Y7Ei4u22aGIusiFjkA=;
        b=aZwL0/l3jhQ7cyEePkB59s2UKkH9CdSGUvxks2DiBzjkkbcn2BoC8GLl41moTG6nbW
         UEytlqj4Yj7/46U5bNX4Ce43nQStbf9momYCyT1QbeMxk4JQFw4UbtRTWw3zI4ooqW9h
         VMmU2qzKNh9lZcH/2vNF4vWCJdYSqs9FdWYrCfRA3hIHgZaMiLI7+aaPSie9tP4Un1ty
         ruzaaV6shyvrrCReuUoQln6k2tvyi+0OaqskFt3ELwT/2wt2obJr+6jkpFZmbjfb5Aiu
         Ln+TXnwJOH3AhxVxOP8rrSXjfnKkkbvA8Mpgk5CkyBCSTb8TmoOLVUtBmVjG0Ulep+ay
         hU7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278634; x=1797883434;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jc68+TtHYy5bVXoDgztXjjqd+Y7Ei4u22aGIusiFjkA=;
        b=TRG2woFF4RMEYAqnraHBmo7uj0Z3aDIUXEFV6KLRf2jnKnxnBydHR1S77MdP9Z24Yk
         vEu+CofV7DC4DSAUhFB79Jy5Eoe/oedqxeDujcSdAfYxMHS5I5p129Vb9f8Ts3pIfELt
         LTEsYVSvtXK66oXyn1jpvwta+swc8EAvVqTYc1vd1JRDcUoPzN5mIithBTfcQMoU4HOa
         3p4Z2wRCQpzT6dDBydpXCfG+DKhsSTqVbY6de00Z47T5oeSviIu4H48tQWaXeDB8TaM0
         lK5bYwIwyB8AWoxQOOlVCaEAEbwAJgp4IHCyymY7Ls6HAK/9Cv48FYNUvNmZae2Y8e1u
         MKYA==
X-Gm-Message-State: AB4q+uGLuuxPLd1pCOFp6Fux4Iab7Z6wHp9UhMScXX1VDgqlunH0DMN1
	+6ksu70ksK3W3xQoOdmoHusR9HhoWZf9OMPhJg/3FGNKuZ0nXVCxQ8Il
X-Gm-Gg: AZFdTZch9vam5P6M7AywFYlJc5x/IC/HMxIRfEBSbMurg6r100+24ECS8vtxNAVuVI3
	U/hBW7Rg0j5QxM+x8E40qbW8KrwlyhFM6lDbmdjlorHAP4bplDM/Ui4xzPqoDFzyqCoIwkhxQnM
	gy54P7erjN8h1cKMkdal7MJ0S8F1mzKOKkxHZfwpHbXyEaECHs+2cR5boNkqIJ0k4jtDT1LQNfm
	vcYvmJ/x77ViQ2S97oomL0WjYk5d3W6kB+Otn2skNEbePxnw3lcWfZYQdU4HmdnlTM5vmcCuatj
	TwczP0GP+6Fmx1Y69xrH05wb5ynMrAE9kLWOHAh5EUuM5L4BRX/Q7wrG5YNc/lX4Ss42TeXGNiQ
	ncZAqLXcLzHHkezArNv9g6al4upg+CTY9O0/hgPoYh/yT/bp+cGBtOp4vh5kWfAYSWRY+cgSwpI
	wz3dpqpRfSCifu1E5R31a0u1ldr2FEEj+dLb6VTzd5HSgIogbbxHlyxBx/bjSvuwi0jUtvXHEaI
	4Mr5O7MVQ5Yfr8Quh0qvNuuWNZBaKDYBnBgOOBOA5nixR9tzciyRTvA9kZYBvTbJYnCf1AzFwFw
	CS0qb3knHaOG6tio+oYnOpgX78Yk5sufTtVMxob2tvpfTk1yh0HQdoLu9gDo6A==
X-Received: by 2002:a17:90b:3b44:b0:3b4:9d6:5be1 with SMTP id 98e67ed59e1d1-3b8c95b1b59mr15739979a91.4.1797278634053;
        Mon, 14 Dec 2026 12:03:54 -0800 (PST)
Received: from lima-ssd ([104.28.255.57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8eb73dfc475sm3067486b3a.3.2026.12.14.12.03.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:03:53 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: John Garry <john.garry@linux.dev>
Cc: linux-nvme@lists.infradead.org,
	Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Gomez <da.gomez@kernel.org>
Subject: Re: [PATCH v2] nvme: log ignored AWUPF once per controller
Date: Tue, 15 Dec 2026 04:03:35 +0800
Message-ID: <20261214200335.160417-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <12f7f014-4999-49ac-8669-71bd9b601854@linux.dev>
References: <12f7f014-4999-49ac-8669-71bd9b601854@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_120355_330872_C99A79A7 
X-CRM114-Status: GOOD (  10.68  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 08:16:13AM +0000, John Garry wrote:
> > +	bool			awupf_ignored_logged;
>
> There may be other bools in this structure which this could be placed
> besides to improve packing. pahole could help prove it.

pahole on arm64 shows the new bool in the tail padding of struct
nvme_ctrl: the padding goes from 6 to 5 bytes, and the struct stays at
2848 bytes, as Nilay said.

Keith has applied v2 to nvme-7.5. Thanks for the review.

Chung-Wei

