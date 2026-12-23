Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803EA606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 05:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U8H7gsY0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=afuI40uu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Cc:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=l2OMG3PLnkpu+hlOQe/bvYBn61zcY3Bp7rW0KFo4X4k=; b=U8H7gsY0Vke+k0x0TSn2Y0JABE
	Avwxq0difE9z8woF7bo/v2Ri3MJPT+XlvNX0XGC9YxxVhAn/6x/X7fMqworM+ObttY+WGBjOcjVUY
	rlvpWUVbi+H568YfcOs+Ep25lb5pQPiwmyeAPSsjXt/LO5N+ohXSDKTzFa5/tWPE6cJMBnozrB5/J
	5FyOPC5CS8WxIltGxkboNxlqMWTGEfWb9uIR0PQEesp16zq0EOJRM12chVxtZAF2Ynt8dp2MpoKOJ
	i5XUz60Kq4SUX+yu03B5lIxWcPkcdcs5I/5bTnx2n+XR+CRklrDusxLYrTdpOORi33eNatzWiPqoH
	mJmGv+XQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJwY-0000000H1VG-3kGh;
	Sat, 26 Dec 2026 05:03:46 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgUdf-0000000E91e-2Wbi
	for linux-nvme@lists.infradead.org;
	Wed, 23 Dec 2026 22:16:52 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so18998475e9.3
        for <linux-nvme@lists.infradead.org>; Wed, 23 Dec 2026 14:16:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798064210; cv=none;
        d=google.com; s=arc-20260327;
        b=JoKCqW1nS5vWrQDQGpo1eX6PRsLyfCOkhEICChZRxqS6Zuh7Mtv6K6NDMzLc8KY2TY
         S4g8hrQ+fvFf38fwG6o7XcvHDyNtWswNk4c40Eiw4ICwPVURktvntRwtXrf1AaFrjpTz
         iHZHkdeBSf8EzOh2pBwnSFgzOaGaX8anWmXUKGL3FvSP82J0MWj3q7sEXwFGEwrgGCEd
         H3PH056Wdf3edM3fbiPAqBq3Cv2TMNp3NFtgILhwnDdl2EU/9SCjttxNUyEZIrAt5vcI
         /pB0bE5PxfCJsjHz/ElmUeOtvD/QvV9tzfalYZA7iDEfzUEjq0voCaOrv8jfRH0+kiOA
         OEow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=l2OMG3PLnkpu+hlOQe/bvYBn61zcY3Bp7rW0KFo4X4k=;
        fh=F4m/U4jUA6qYXmnO+1KR9EE8CxIUHVx5yj7rlfmBQRc=;
        b=O2FaHcrXrlTJW8u4v+Xg1993BKa5kyALqcApZrH4RzCb+caGvTM4WgQ/vWbnqFH79B
         Vpuu/SknrM27mqmzBxayvQXYomr/2ugy5GRdHCUUvQbDgAeV9hRJzpRwPMkYU+AfBOoe
         k7kCuTI3vNnk+0H6x0V4Rg5CNSGag//bJP76MQJePa8EjiS1PPF98PwxYlmNxxWlMvwZ
         wU+pMm8cnE6FqI2vrkKF5Q+P5LmcCThr0zSL+NmgVs7h2HrNQ+d0AO8OMUy6foEtzRlb
         yFiBJBIFTc6rLDaJlbFcQhBM7OyLI/Lp19Ul3mLfEWVKNqHJkgrn8DyRxShMx1gi89i7
         EXIw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798064210; x=1798669010; darn=lists.infradead.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=l2OMG3PLnkpu+hlOQe/bvYBn61zcY3Bp7rW0KFo4X4k=;
        b=afuI40uuiPcBGvKU1XmwplXqT0UOE4+7MZ0fHLSYWk3xZqnTh6UemJk6kUHTZfgL1l
         SllC+18RUZaLqCouH+4jPSFatK7yzQyG7uT35N7Zr5EfGunBWpldv3qRvpkkbak36Uma
         FaM6KJiElXIEnjUPkd8xR6ixyRNPbL0pFLaoLZZtK0TQjPogea3UAG4IN5fqiRpITlPw
         n96eB/2vGeIPNI7sZ77Nhav/1BYErXtSM65X9DKdRcgfRD4EMkehOMBirPizF+NrYuNN
         X6tXXPTAti0suYgYjeXs79njXIWDsIArihUdtVo1qAVyrrMpuT/ShFaHgMu0IdVX/lZW
         IWMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798064210; x=1798669010;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l2OMG3PLnkpu+hlOQe/bvYBn61zcY3Bp7rW0KFo4X4k=;
        b=TzAZtJRn+VKkH6ohqAHbN94XDTdzTt/Z5RXSVmNcW23lMVjNmZRiKxJem4VldtjQ0u
         1gi83qbhyU71CjuWtlomrWT3cArjmnaF50jFF0zAjz04R5H0DuU+FC8SSf+ERhMA1wEW
         7jr7tIG8CcPDpLpHEKtIQzMnOYpYBq9Wl2jowZPRPHtCr1FoiTnjiD9502CaVZYU2k7C
         9AKtpSLtVS/urI1BpTNp93J1ucuSmvmoPTjeVska/iJYG692hxhef4w3fTZn3jg78RGh
         WjH7TV/A6i9T9sWZUoacDbkYH5sli4AGZWgMUhkEJvc9/FvR4I3Zkk7kNDTsK3yYwuZI
         gScA==
X-Gm-Message-State: AB4q+uEncP25W5AcgK13lNWLiwywatqYk8kY/KSq5DIDD1xLfjc155he
	sbdmPhZ+yydf4a7e2MeIsKVcdiAyqUpL7VWE7buyV+3kRwzava8zF7sZLWqDleHjuFBqBKEk8UU
	VL3nTKCV7rqAAplwB9DAgRxuRL40RjHHUW+23lgg=
X-Gm-Gg: AZFdTZcds0ZHaZB6EHpFC0lSi5pk3fq4KgtX8hpJnWWoCz6arZkwYbuvE1CadDgM4WL
	Ch8ZmOwJ9SeHJwElrQ2GwBvkyGA4UBp5NCcdW/irvvMMcoLx4YqxTA/5++QboXa9bQVoT6SM4IP
	phGgdV6MuR0AYWxHbhJLbyhFjHMwYIfrxfZTKYYyKurdJTW3rDL/Qka7ZL9MLtHuBN+GCKbCHnG
	XjwRsr8SfPwBHLWE6uIsGmAJGKoY7xiB5DWTl5NSkj40KK50Rw80DFuxUNpdZwtNbIv4MytWDJE
	PxcG+VZUrLLHV5t86SiCWQO4OE1B5QTyzqYvOZaMZcwOasiE2pXWX6CLZrSKbXxN9/gkI8DCbKe
	gH+HHW6BvuBvExWuXbpaFgVQP9d9YEdkFkXnY6mTqmxN2MaZdPYj+H8naFUbAHhh9jSkYZ5e9NE
	xsXFAwWPiQ2GizO86up7GCH3E93Mk/SO8MzIIOTPxsvyIQodDAFQQ4OBS1sULPBOwLcIUab/0en
	x328ewTKyeh0Fq35sCIIw==
X-Received: by 2002:a05:6000:41de:b0:4ef:fb02:7133 with SMTP id
 ffacd0b85a97d-4effb7a2434mr13699917f8f.1.1798064209612; Wed, 23 Dec 2026
 14:16:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?Q?Michael_Tesa=C5=99?= <michtesar@gmail.com>
Date: Wed, 23 Dec 2026 23:16:38 +0100
X-Gm-Features: Aa3M54pQzp_Dihuwh8HQfmRCpJxBshASFBjhpbLVY5Q-EHlowTWwuQutjdc421M
Message-ID: <CAC=di4EAOdnxYEM387ckzv6DLzfLr=f0TZ16b5XzVQ6N=25hcQ@mail.gmail.com>
Subject: Re: [PATCH] nvme-pci: add NVME_QUIRK_NO_FUA for Kingston KC3000
 w/Phison E18 controller
To: linux-nvme@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-Bad-Reply: 'Re:' in Subject but no References or In-Reply-To headers
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_141651_681010_3A8FBC90 
X-CRM114-Status: UNSURE (   6.42  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Mailman-Approved-At: Fri, 25 Dec 2026 21:03:45 -0800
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

one more data point, from a laptop, where this costs battery life and not
just temperature.

Framework Laptop 13 Pro (Core Ultra 5 325), KC3000 1 TB (SKC3000S1024G,
2646:5013, firmware EIFK51.2), btrfs on LUKS2, Omarchy (Arch based) kernel
7.3.10. Idle desktop, on battery, power taken from the battery gauge:

  no_fua on     3.53 W    package C10  94 %
  no_fua off    8.72 W    package C10   0 %
  no_fua on     3.58 W    package C10  95 %

(mean of three 30 s runs each; fixed brightness, 120 Hz, radios off, no
applications running)

The quirk was toggled with nvme.quirks=2646:5013:no_fua and a reboot,
nothing else changed. Without it the drive still reports PS4, and turning
APST off does not change the power draw.

Kingston's public firmware page lists EIFK31.7 as the newest KC3000
release, and I found no fixed version newer than EIFK51.2.

A core_quirks[] match on vid 0x2646 and fr "EIFK51.2", as Daniel
suggested, would cover this drive and leave EIFK31.x alone. I am happy
to test such a patch.

These measurements were done with the help of an AI assistant
(Claude Opus 5.6).

Best,
Michael

