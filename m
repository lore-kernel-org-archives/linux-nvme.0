Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5772606A31A
	for <linux-nvme@archiver.kernel.org>; Mon, 21 Dec 2026 19:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l5gO/hYf;
	dkim=pass (2048-bit key) header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=Wz8CkFwW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PEFG1rBxnDwLSkMKpJBvlCCbUW2au3Gih7xP3+qtRgs=; b=l5gO/hYfvNm76/
	7exISt5O/Yr4v3MsibFcPtNn8blNPnBgB6VfHAfcW0onJF88kzSPsFuke0EO0kCHWSUXkKZkjGe+w
	nBsrJkF24v7K8BNzuJDaA4ibHUj/23+QWdcnAvRjv9lJ9sWGK8dT9wGz2tiuW6X3ENpZlzQ1lzMs2
	3vy3KgbQZcPylAcPQIGtOc5eD81bbdnUcNbRZCk/U2W0/jDE1NcWZyyE43FObdH5NrDzj3gR8cLtA
	ehnWNk61SK0puY/wC2veeZ2tYrqna1s10JKw+INzzmRDE0nOg9IzAYPbq4ZkBXwVJPv0YAzeP9uiI
	EhBfdi+5hXVcb3v3tI0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfj1q-000000096K6-46cN;
	Mon, 21 Dec 2026 19:26:38 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfj1o-000000096JG-0ryd
	for linux-nvme@lists.infradead.org;
	Mon, 21 Dec 2026 19:26:37 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso801255e9.1
        for <linux-nvme@lists.infradead.org>; Mon, 21 Dec 2026 11:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=meshstor.io; s=google; t=1797881194; x=1798485994; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PEFG1rBxnDwLSkMKpJBvlCCbUW2au3Gih7xP3+qtRgs=;
        b=Wz8CkFwWUpb9LHG7/I6SEUt0XaAEX0efmzyS0QpIfVUeLkS2owcv3r7K0xMs94lbCl
         GgwoUGPSDjpiXFxIit/gb+tAiU4xfRXUwcicwFzzfT5vkLuDYOjd8Ni2HsMT4k0lZ2DI
         0mrJM0Y3IlMRO2elC9zvPeqMlqBHSAfGsTQGPkN5SM8tFaK7iUTi0UFUYxepSxcx5Nuo
         btk6TgvX3XFeyyZHphMPRmpWuG33kKdOFlF/0VsPHlmlBPOTbmi8EHpCHDHJ8TfDkTxt
         4E43wlslR7Sri6+MPoKIGXLYcIKemBd4gnxQ1WZFFVxer83mtcez7y4sq9/f3+cmDNiS
         bdqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881194; x=1798485994;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PEFG1rBxnDwLSkMKpJBvlCCbUW2au3Gih7xP3+qtRgs=;
        b=dNsXMvN25n7HDzwAbvf+qirkVGLAFUNwzFz+EO6N/5/0ZxOG1xKfJd/xT5MiL48+Yr
         V9Nm4qeP2BTap3h4EbqnmRoeeZWHsBCz5zoROC5aZkymcrsLIgrOdIDmFk5DCilI4/Is
         Gn7VEkPi5EQIBVXS5gyKoqgty/yLr04u2Wb92dbSfd2VhB15oLLXRFVXAjkqk+SBkZQq
         2NNsQXT3ZjJbDLS5I21HxbS4JB6cbhpmJ3+SYNQGNOH4jlkAgvEJacRJBHdK/gIUY8Sa
         QMwKkLQSxJ1jxdsiD/QXeiJYM8V66fI667UTCcManwSwBeJxF8QIfYzDKXPq3zoK/s9f
         IF4A==
X-Forwarded-Encrypted: i=1; AL+hErHeMHk+Blg52OvlLNB2qE2B0d+vloqhkWk+ow3ltm6PO1cvYYn9v+HJ1uFQkwJdE4Wt0Txe6ED7UcDC@lists.infradead.org
X-Gm-Message-State: AB4q+uE9AxtKoGTxgn091XmW9J75PuUgr8OTuP3TBsVt/LIrdLYdVbnC
	Z3WVW1Rt22yeo01gOxIrKsI3qvYDwYKFKdsZytlJA9Fa4WS3mgV7N2ThQspKsHVexQ==
X-Gm-Gg: AZFdTZdYvtVb09tRNOVOww15gh0p2gOXtko9odroN09aeiwDcIMsbWH/cOLs9mHfl/4
	78EQxMJS0ZuOynyOfRdVWTAh6jhusq/4rUM66aA27q7E/sx30f4ruAKWI8oCtxHapeoJ61w5cXn
	jPuYdCNEcKx6+oRzE1B0cB/iZ19qELdrTC4sbjkahHoVhMPUZVedODJsjLPCpOysoNGi0wS6QiL
	Fb+uTO9SOdnVB5PnhCRGFo36Vs1sR15Qmr4aRC/KlpdSGt8n6F+nK4RgpkYHUH4wl+MkY56fA0i
	KLr63PtpAFJI20luaIwuW52cZ7TsXgfJ/F+P/gI98kC21Q5ATwrq1oea/8lV5GE0yjC0PWG7Is/
	8Ac07j+IdzHW4BNFLJOqeNnpW9gLs2D0PNGMPyH154MUfXS4jSe93cLO/Hg4YqDUwzQXz/36Wa5
	iWaprTLg0gO2KaLvPko5Jwbs5IPV/hJg8p8FuuJkuGWAbwR+Di/VLK7xn7wpxHK8fPrPOPTk7Ai
	v+84Q+4sHw1Cz5MR+bOApRh6u20uTbHva9RjPVkYU0MB06d5RR6Xb7Yfb2bKBZihLftT9de5LZ0
	G/8M2lfcMthuEu8C+QXfu9NkZvYpfsCqHx3vPww=
X-Received: by 2002:a05:600c:8b65:b0:4bd:93ff:caad with SMTP id 5b1f17b1804b1-4bdb25a2bcfmr129963385e9.33.1797881193605;
        Mon, 21 Dec 2026 11:26:33 -0800 (PST)
Received: from ai-pc ([85.94.190.204])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm111575435e9.1.2026.12.21.11.26.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:26:33 -0800 (PST)
From: Mykola Marzhan <mykola@meshstor.io>
To: Sihyeon Park <me@7xz.dev>
Cc: Hannes Reinecke <hare@suse.de>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	linux-nvme@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] nvmet: tie I/O queues to the admin queue's authentication
Date: Mon, 21 Dec 2026 20:26:01 +0100
Message-ID: <20261221192601.2640792-1-mykola@meshstor.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221-nvmet-io-connect-fix-v3-1-eab7be900f15@7xz.dev>
References: <20261221-nvmet-io-connect-fix-v3-1-eab7be900f15@7xz.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_112636_286517_7610A8EA 
X-CRM114-Status: UNSURE (   7.92  )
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 07:31:21PM +0900, Sihyeon Park wrote:=0D
> - Mykola's Tested-by on v2 is not carried over, since=0D
>   nvmet_alloc_ctrl() changed.=0D
=0D
I ran the v2 tests again on v3, with the same results: a client without=0D
the host's keys can no longer read or write, hosts work as before, and=0D
blktests matches the unpatched target, test by test. No KASAN or lockdep=0D
report from the target code.=0D
=0D
Performance is the same as with v2: connect time, reads and writes.=0D
=0D
Tested-by: Mykola Marzhan <mykola@meshstor.io>=0D
=0D
The tests were scripted and run with an AI coding assistant (Claude=0D
Code).=0D
=0D
Thanks,=0D
Mykola=0D

