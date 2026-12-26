Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E04606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 07:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oqdEQXJX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nktYunDU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fWbGOUzx9ZyEwJJwoshwK1v2zIqS+raK4ihgPBG+TNQ=; b=oqdEQXJXciq8p7tWHmRb5VXX1x
	dVPefa8Xy72CnkcKJcu9pd7lsEZpnA3hR7EW7GgBKUlZm+rgiFEO/cUOfLfCSQui87SGz4krHUMDs
	uvZCPU1LJZ94hdRSNooYBjXmF05KEIzD+NES8Nw7zUQHoUSI+J4aZhyLElnN1g+nWYuEGA1guKbF0
	KD3X8WYNDY+21mxOmcqqO96ouOcrYlx3kJ1j1YkFRY8lM1jKz3mVf+DsRfwPd9XBnzrwoM13tUstV
	ivhJMKEwFznxYB9+yd7CeAKAHgai9TOyynpDBYijB9G3FtXrodX6NdC02slj0GtB0zKGfPFCCLt38
	3UbeT5ag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMQR-0000000H6Tm-2HpO;
	Sat, 26 Dec 2026 07:42:47 +0000
Received: from mail-qv1-xf2e.google.com ([2607:f8b0:4864:20::f2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMQM-0000000H6TS-0jT9
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 07:42:44 +0000
Received: by mail-qv1-xf2e.google.com with SMTP id 6a1803df08f44-9266a65edb5so7436356d6.2
        for <linux-nvme@lists.infradead.org>; Fri, 25 Dec 2026 23:42:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798270960; cv=none;
        d=google.com; s=arc-20260327;
        b=iDUrONSLY8/EbBIhqBCZ1ESatdX23eBPyEYIt+9dbNvj86NhGc55ap+TReSM7E1qrx
         rxdQ1+HE/BFDQse3AV84dKsmtaMA0/xUBwBgEMtt+v8Yrybh56Zj++eVVkcKCG3rHa1j
         I0kIA+scwPDtReXgx8/X5nT/MQNM+nc5bLUrwA3tJ5rCdenG6AMO/5eg7r7exee4jLAz
         XxcbqoUKcDmWFGnlnVzF82RRWp/H6JY3uzCJNrSKHjPDam+rngQAu4GpxrznR3bQN1d1
         sgQF55q2IN0BsWXf9GRsle3s6FqXh4uzaIt5v0ZOuC7tL2wm5zLjT+WrERsP2wAF7XAw
         Brcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fWbGOUzx9ZyEwJJwoshwK1v2zIqS+raK4ihgPBG+TNQ=;
        fh=4stEu25Jv5tOM++6jfaHImCwCF+ATydLi6++xkBsBO0=;
        b=beNGs7a1kpsW40rbj1a7EfRBVDd5JuDNssnly6jQ63MsLKjsrnWKCsST0Yl51fmgEd
         6iXccFiFtzYn+23B9++Y+hMDo7EA+m6qqRrcs96wd6G2XOWsW2JjEZeoapZvmdj4hUGU
         yevVHUFak4sY0zfy6AyHaf8pmZvJdpeoP8aDnDE/bHo7DD5KjdXqQ9IsMi6WI1JYQENZ
         s86MaPB9Pi60UsXn7eNz9e8ug4ES1Y/fp3XZ3lPtwwzs4FjxykMXCgoQNluMY+HjnauK
         31kQx0Grsia4E3M/yQl8P8mLK5vFwnp++mxIwwnBmgytaddDAXB9yNTPm/C0LXQNi4S8
         49Ng==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270960; x=1798875760; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fWbGOUzx9ZyEwJJwoshwK1v2zIqS+raK4ihgPBG+TNQ=;
        b=nktYunDU3hTMh+BvMryYEcA9nRLIs89KeY9anl5glSamM1AI2yJCtPyVCBHV+kPXsY
         e+macAQ0NiBQxvsybip+Aj3McFlPuEjCyKruoo8biTxh5wZYLY4bXewTiHvfy4H2DCrj
         Ap/OZqYcf5K78TfvkhExySe0gL/+szb6h+r4LJQ/BU5QNXZmuM3m423XzJahkvOidEE9
         7nZluW4baEMd2ABRl214XHohJ24Tl5VO3UhxuQQpIVKG+LGZDA4HeTIC0gS5cHFBRitj
         MFFiIztXgDxnP2HZWhXviigzZUts37SRv3g5JDCGb/aj3iH5WXUJ0t7/wyK6Q1oQ+NXq
         az4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270960; x=1798875760;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fWbGOUzx9ZyEwJJwoshwK1v2zIqS+raK4ihgPBG+TNQ=;
        b=ngWlK0tAZbxYCxtSFtPsZ4WT6VuDe2Kh05BSdxiRUA343b96cd6s/NWQqbV1xbfCej
         6MQaylhW29r/NzLYGyEHNyEoOKsffTXw0+RO3JO9M0tjvEdcpGab4uMYK0yHZDXxrF2h
         adB/hPs9tqKeONO4UgYs85O2ubR2T7Y8IJ4DLLPex58c+/yLXpm1XNJeI5P2X8YDURzo
         t34f/4CSkROP9hKP3tSm10ynM+pfPTo7TYGbPen6jYNLQrMlOnA7cYBaVHveQ9SIs3wI
         b8hzoZXSFbv4d+AGuhxQc7FEBN08uVA5tEnGCHJb57EFKZ9XifObn/WQQIXBz8cSIDd3
         vXHA==
X-Gm-Message-State: AB4q+uEc6t4fC/fA7oKixicPyLTzGxYRXNSwso7qWb1qAlvBqrs4kr59
	2i9SQxfRN2h+NnYhAPFkic5dwWN4+8FVcUiNZOkkvrp+KNSNafdSUXCthpPMeoauh/EgrMMGtoi
	EBbow7XGE4R98WjDMe9e3/PjUGzze/S0=
X-Gm-Gg: AZFdTZcugbmQxJSBXG/Z+QdqZuFmjcKNj487Y0Z1PLuDLuxQex8ejnMeuckcVUcAwcy
	8DIYhzqZxr67c7gNTLdv0OhLnq/4UapuN4zyVwtUQ5hYEvu7NVyzYPB4NxaYuXq9bToVrt8lB6e
	clFX1dTmIiqa5L2iok1D6pGyqKAlm7LeYB3zBAV9cCHTTEShgT4VVKLzDfqdTOYi7TpOkjxnYDj
	KMYs+e4KxwBfjcPaw59cBGyymjGqq/RFvSn8fHQyjbGSBZ/uROyBdOsfIcnUHYXkNLlXwmK3GIY
	2gYXsJvmYpBXP/RkSbyKqqjdoWZlcJ8XAdIC9uMcusr+VTKgDR4G60wXY4O5NJ2EuKUbG+SCO/O
	YJRkX/RJsun5RrCq6ywKZ2B8wRvwY+FIvfaxhsAlCBMF+mcEfra18jpjgFaF8mJYNuGOoDxrZRW
	THjWPQjhXLEYRbPhWRsGgMosrg67MXaiAQRobm0w==
X-Received: by 2002:a05:6214:509d:b0:921:db80:45e1 with SMTP id
 6a1803df08f44-9249fba21dfmr258095736d6.8.1798270960130; Fri, 25 Dec 2026
 23:42:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226055119.18189-1-soumyadipsaha1990@gmail.com> <sashiko-outbox-288693@kernel.org>
In-Reply-To: <sashiko-outbox-288693@kernel.org>
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Date: Sat, 26 Dec 2026 13:12:19 +0530
X-Gm-Features: Aa3M54qZFlzF8bdkajPLzCDLudM2nnUox5A3WytKjuBJUDttlw2LMkNwn9ky1H8
Message-ID: <CAF+NdqHd15SswW130LUnnVTTjexj5JVcyi_WqAF2jsZ-HFub2w@mail.gmail.com>
Subject: Re: [PATCH] nvmet: fix hang when an AER runs during admin queue teardown
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org, hch@lst.de, sagi@grimberg.me, 
	kch@nvidia.com, kbusch@kernel.org, nilay@linux.ibm.com, 
	zhangjiayi1014@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_234243_125338_21A97963 
X-CRM114-Status: UNSURE (   7.58  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Can percpu_ref_is_dying() race on sq->ref.percpu_count_ptr here?

Yes, it is an unmarked read that can run at the same time as the kill.
I think it is harmless, because both results are handled:

- If the AER sees the reference as live, it is added under ctrl->lock.
  nvmet_sq_kill() calls nvmet_async_events_failall() after the kill, and
  that takes ctrl->lock as well, so the AER is completed there.

- If the AER sees the reference as dying, it is completed directly.

Once nvmet_async_events_failall() has run, a later AER always sees the
dying reference, because both sides take ctrl->lock. The DEAD bit is not
cleared while the request holds its reference.

KCSAN could still report it. If you prefer, I can send a v2 that uses a
flag in struct nvmet_sq, set and checked under ctrl->lock, instead of
percpu_ref_is_dying().

Thanks,
Soumyadip

