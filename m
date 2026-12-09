Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D3E606A31D
	for <linux-nvme@archiver.kernel.org>; Wed,  9 Dec 2026 04:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WW6R8V1w;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WohMdNDe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tTMisofFeOSGh8RspERi6trxjGZq/rFSJdG33v2y2cw=; b=WW6R8V1w8wuPLW
	blhDOS7GLTYXD8iBc+c40Bi+kH56o6GwNb2SKL6FMKt0SLzn9t1fKtxSOfpFZKk1SNL5QtI+I/vpb
	6ysvxUFb4Sj910TZh+vQ8l4pd1Vz+bkPHMjoc7Rci0Wbud2mKTOsS46QScQHNiLWVEOue0mpBFIve
	lJjOtcj6XarwxM+i07ctzKYph5Tgow6NwC3pkhshQYBL6WdoN6xXD5BnoPA3GdloGN9Z6aIqJhSFg
	3HgYW2XbLyM8lG4CyCSmpIJ/AWoxtYfHJJaXeJVaFObsZQv1znUYklAmNRGuCBuD97X4s4TFM5Erh
	NwlMV8ZGblmNaPzANXsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb9HT-0000000ApOH-255n;
	Wed, 09 Dec 2026 04:27:51 +0000
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb9H6-0000000ApNS-1mEY
	for linux-nvme@lists.infradead.org;
	Wed, 09 Dec 2026 04:27:50 +0000
Received: by mail-dl1-x122d.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so419676c88.0
        for <linux-nvme@lists.infradead.org>; Tue, 08 Dec 2026 20:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796790430; x=1797395230; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tTMisofFeOSGh8RspERi6trxjGZq/rFSJdG33v2y2cw=;
        b=WohMdNDeUj9LN846kWtTon+mCPh0utq9Sc3Lu+xcFqlURzxHHg5C2WKADRuFS6ORLR
         tpN+r6SvZ4IZm2wQwxLY5w2BNl1W6C9Zd+q9VobxZBf/kvIzT/3jIFQ4XbtJheeqqs1+
         9ap2Z8QQwBrz0W0T9Hg9RurvKWfZ8iU1n63B14hW2UsPtRIcEATgBk52/zTRIP0pmaFM
         OmkbCEpaiwcsF0QNngjqJDqUX2yKxs+rR0avA6LHMbz5ByYqZvxYz2KGMLkiQwkGdi4/
         kyuuMrwErWZ6mEikLeoAliCpPZRFXOOWhMQVrZLHwZra8ULCy/peT2bqCOYZ01wrNBIT
         IkXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796790430; x=1797395230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tTMisofFeOSGh8RspERi6trxjGZq/rFSJdG33v2y2cw=;
        b=Gr4UKjeA8rQFni/ri1+CHlFNvKxNQPYzwg/iyEVUI3/ZULCSONO7iDqOgFCZXgPY+K
         MGKbwQWtcKPKiFEpgUbrswuk/+IjaSvsgx0DplK6i+9gXGrjV5Ie7MvspB1xSHYpgCXl
         v2vlnkaEtBGcFNwSGiYRymSGZp1bt7S63DCK5H41qQm+EqfaHE/jTDYpIybcTPZdNrg4
         JICG5KGjE6+mQn2ywUzQ51PP8gmCwoRWh6VSSUJTeW/ITOSz299/txTQn2nWeXb2EB4+
         Y4GwT8GyR60mEeO+e8yfqitTq2uSnd52YzuA6FJ1ryQfnOB9SkqeGl/9UwVu/ZVSp07M
         dR8A==
X-Forwarded-Encrypted: i=1; AL+hErEKyvOlYT5xJwnX7pPpDmrN9ycYUywbhmT368H1VpOVdASZtfDJMPJ2Zz2/Drim3e5Dzoh+LI/bVcZI@lists.infradead.org
X-Gm-Message-State: APuU4Z9iB2NkBs42AdGiWlyjGTNyABRUILrEWeZcPb8ejhRwq9sIS9Iy
	jHZuBy0AZECOLdtR8tnQkmbugXrVDxS521GO25huGsFT7QJmlswuq1B1
X-Gm-Gg: AZFdTZduIDYg7uvKY5dGmpXguxyg1ZgTsRb/bosxtBA8Uh9ClYHUIPMwXCwsg5OFOKk
	fXowOLUQzeBHWW/kdkMiY+W5VEHY4Z9S48YBkIS4brGrYo6vPeJilX90IEcIvrO/4WeS5yCEv+m
	ozU9YkcvnF2yGLmY8KSv/6bpzrmRr1zj00QBFknS/xq7Av5S68RJx7AsZGWlqLwzz5IKtCTQgWV
	kNJ5Gdnh3LkWPxIz9yL2oYfv46flMtpM1lS102RPGPdO6OnuehMxV229AQe4imgjvqsb35R22hw
	Re+sD07DrjRrDfONPgiioJHrmKR+2Z3OjNiPeK5Av8IKHCTlTGpOMyj/rYe6SFfnNEXT22Qxzk1
	RWsVTE2KKKT7tt+rqGE9JLT0gjk7bxi4Fc2oKYDvmXgXxTol/ycvPXCtWahOHUdmD2e3US946cX
	HguGBgpYPIeIAQV5LSGZI3KRt1ZvPkP7xpmqXJJWWOYGGXyyUX2D1zo12zt0xI9TZ/Sevd4/GTn
	t7s8zj16uMaWNr9bPfc6tTB2EUIO5QwwdJSgngqKq9x7FUIOkE1mrP8eQdVyNU55ZOExhaZQquJ
	DTcnVkK1fTzVkH6vhqD9tCRhYRJy9AsezkbZl/Z5HZ2VD7A8Ks28rASjMCNezuljHhmxD1pZMgy
	GEupTw/Zf6KuN
X-Received: by 2002:a05:7022:b1cc:10b0:1b5:43f6:74ee with SMTP id a92af1059eb24-1b5fe760080mr991788c88.1.1796790429764;
        Tue, 08 Dec 2026 20:27:09 -0800 (PST)
Received: from ChanningdeMacBook-Pro (M027083068142.v4.enabler.ne.jp. [27.83.68.142])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe693ea6sm3751751c88.11.2026.12.08.20.27.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:27:09 -0800 (PST)
From: Chengyuan He <channing1ne@gmail.com>
To: kbusch@kernel.org
Cc: hch@lst.de,
	sagi@grimberg.me,
	axboe@kernel.dk,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvme-pci: add NO_NS_DESC_LIST quirk for SSSTC CL1 SSDs
Date: Wed,  9 Dec 2026 13:26:58 +0900
Message-ID: <20261209042658.99544-1-channing1ne@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261107014305.16442-1-channing1ne@gmail.com>
References: <20261107014305.16442-1-channing1ne@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_202744_376680_F63114E4 
X-CRM114-Status: UNSURE (   6.67  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Keith,

Gentle ping on this one. As mentioned below, please use
channing1ne@gmail.com as the author. If it's easier, I can send a v2
with the author fixed and Christoph's Reviewed-by included.

Thanks,
Chengyuan

