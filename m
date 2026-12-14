Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C62AF606A32C
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 15:37:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fC6WUlzz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7RAX4OY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kPVxE5KvQhtVoxqaWTSP4DTSsZgFWd2jvWkhL6cDVyY=; b=fC6WUlzzV32cj8
	yU9ljyGBvfIbULcioTDDD32BK2tUk2hK/qvRBhK2xXbryySaXcveX8hxBZiY+zQKQqo/YLC1IFyhG
	HZ6RboswBfWdVC9+27eTvSZi5etN8gln9ee6GXTkLFDkIsxDrV7UtEBeIcz/sfUpTkhnbRGIiZx2V
	Nx+7iHKtH3Aaf7ka8zCFJjhWfYnHRJCVM8L3HPQptMdti6pca5p9hKidYPkZ5eyFYDeiPBRRnmpTn
	Y+Tp9ob9KuigvqJ9FdofbscuZaVQnNDwgzEVu6yO8uKsOr97A0sfJGk+xAhTbHDvA8SD6Ph5UOvA6
	FAm/zJgH4z8lb0wUusiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd87f-000000085P8-0BIt;
	Mon, 14 Dec 2026 15:37:55 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd87d-000000085Oi-1NeT
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 15:37:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BB4A740767
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 15:37:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ABC61F01565;
	Mon, 14 Dec 2026 15:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262672;
	bh=kPVxE5KvQhtVoxqaWTSP4DTSsZgFWd2jvWkhL6cDVyY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=V7RAX4OY7EZG7szVs6hWwZaKNO5U6LDPAAhvEoAIojjHIZH1wCQyMfxRQwTjheNlJ
	 E65aBO5f7xKXmH3KbrPfIOm4GOn/w34E+V254jSx/6DXwz3d5KzCvtlH7CQUEvAY8x
	 UruhVGDQExY7Wr41pW96CVo9tly4tixIdTxe11R2ZITN9EMDdJwb6A02WDjHr0RPeI
	 YEcAjD0O6tkfef8hka3Z8JvUycQvA9K5WVzh/FhJBKctJj7XwQIaE5VEroUk4jU97k
	 xIQe+h5r7Li5ablOpG+d1/tTE6JqMGI7PFCI/EbQiuB9/eW/HWPHmwU2Q5idjkY1U7
	 9BICl9xAJXI+A==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id D882F780043;
	Mon, 14 Dec 2026 10:37:51 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 10:37:51 -0500
X-ME-Sender: <xms:Tw0gaxI_zfHR1Wgk6ucR-kqRAekSKuwnaY12spzLNNQdJ6sTHLhdOQ>
    <xme:Tw0ga3_aNPcDTdMPLouG2-mjDTdxyKVOBK-gNIsu3MFJNrrYWkbHb-bZp0igqsA11
    5LCbM1lhqFGiGTtk-iIBGlWI1NsyTnc_ZzmMAdUw6FWFVetNnCPwR9Z>
X-ME-Proxy-Cause: dmFkZTEI7gLQU130uVmHbD3rPbhfrpOJxUVNh5wlO1pAu5RA1hk3Qa7hnOEH+XFI3nLsI3
    jHQ8Qtk9yGcBj8+O1P0Y6nbkGaOEqUAk3GwmrqRyoeAHol+3Jt1o3NwYYYmqmWHht18KI4
    kIshI0xpBzXCbQOKYXL2Xkq5fneq0DVcv06oNyTsBpJBtGTbHCKQVNADP0UIl0v9IVX70O
    K5GAUbD7tli8UvUADf3nCaHdti0IDI/zeBkOSmeYJACnhK+zfsr1K9RGJ/e4L2MwZIOM2Z
    5D2EIkpfSuxbFf2E6qW5HUdka41xKqs8NfRQbMFPWAHn437AKF8biKIs3RQ6QXu4m0bpZb
    wr3kMm45UcvjevRg9dpk+iKLCKuwxnW68K8XZYEZQjLYElOqyXfbvlindEx0tTeSxO+evo
    XBCi4gQqmFjngRBrgRlnCiuc3NBtcpmSCoB2tKTcfvD9eNUhNYtiUp6zrlKZqzd9HYSmgs
    JusoBaXvk+ElT1kxxlat7IsMFx4dJQ74XKyD5bpxM6j4KN0RFwURcqHiJZ0pFLwgSnS2ny
    mWQIqirONP88shQL5jof0lYkDOKS3bhdRZnR7yonkgfo8IDmti1OHd0bKx5WqimLo1Qbiz
    1Ndn5ET/OivyE1F4ENszFq01AjnqISStv77aruAY9c8XzyY9I8TWJKqXx8cA
X-ME-Proxy: <xmx:Tw0gawb77rILJg3YCkYl-akPBQTfmCNSdP4gUhj4EaTSeqgK4BOH9A>
    <xmx:Tw0ga737cZTStem2-AFQH2wOl6Vnb-JVlJTpAYibI2cMtwRZVlFMGg>
    <xmx:Tw0ga7r59l1kVLl5vSBjArGXDZbK9w-CD758CMI9czijQrE3lNKP4A>
    <xmx:Tw0gayNXyeHu3GaeZNP9ABMOTC-qC4X-iXkMrFOfMMYRDjn-S4-0Dg>
    <xmx:Tw0ga8rE7Si--lwuwRlQhawjqmAv4jxbWKmk7814DUUr-Xo8KLyGqhQb>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id A66A0F6008B; Mon, 14 Dec 2026 10:37:51 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A2LqfJvyQVf3
Date: Mon, 14 Dec 2026 10:37:31 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Christoph Hellwig" <hch@lst.de>
Cc: "Keith Busch" <kbusch@kernel.org>, "Sagi Grimberg" <sagi@grimberg.me>,
 "Jens Axboe" <axboe@kernel.dk>, linux-nvme@lists.infradead.org,
 "David Hildenbrand (Arm)" <david@kernel.org>, "Josef Bacik" <josef@bacik.io>,
 "Hannes Reinecke" <hare@kernel.org>, linux-kernel@vger.kernel.org
Message-Id: <7968d151-1981-4b2a-8fce-66b0f2260252@app.fastmail.com>
In-Reply-To: <20261214150717.GA3494@lst.de>
References: <20261214113736.31744-1-mason@kernel.org>
 <20261214113736.31744-2-mason@kernel.org> <20261214150717.GA3494@lst.de>
Subject: Re: [PATCH v2 1/3] nvme-tcp: copy data if splicing it fails
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026, at 10:07 AM, Christoph Hellwig wrote:
> So we're not getting the proper networking fix for this?

Maybe I misunderstood, I thought you wanted this form first and the networking one as a fixup.  I'm happy to send only the networking bits.

-chris

