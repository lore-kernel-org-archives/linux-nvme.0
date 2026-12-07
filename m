Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7130606A334
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 22:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SIa60ab/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2QEBfTA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mCWjG4wnJpaEHNB5rCIvDV0wKcjxfo82gi8JDEeUveE=; b=SIa60ab/RDquMugIM3RWO7D50x
	wy/ubR1otZcBIYZq9YnS/VBLwdkh6eDGW6TsJdithpj6yDUudlzpj3z/zETvKjgUiLHuFaBKv3T99
	MoKS3HwK09Ym5grKVr7IqgvALad7bB91iprW0oSNjeZxNhMY59Wug4/NmY6d5ITi/0+1AL9eaFYZB
	6H8B2jhkcrfTtLbJDELA+OD5nwEuY3SeMvqbAKwyunuRGAi54AmPwTsITE2qoRo/1oZBYtcU5cvVc
	tOVu0KPe+xom6dDrzXssdS5L15oJNrs7bxYdqTZmNefPIIvLs931lJ+IAN9kWVVLG2VJXc1Wjt2vd
	120QrzGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahIW-00000007eUA-3U6S;
	Mon, 07 Dec 2026 22:35:04 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahIV-00000007eTo-2OD4
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 22:35:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0BBF6624B6;
	Mon,  7 Dec 2026 22:35:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A27B11F00A11;
	Mon,  7 Dec 2026 22:35:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682902;
	bh=mCWjG4wnJpaEHNB5rCIvDV0wKcjxfo82gi8JDEeUveE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=k2QEBfTAWgYOtVYUpZX2pmzoF5EX18zKtw/3BUDCaCMhsb0V8Ldfgwyv9NkrjjFjK
	 UdVcFo8E7288cCws1Zro22auLMP4hRZKqVFfUXUK39yK7KChvCHFIB/7wlXGtPYVCd
	 qRzgpiDyBsc/XsjhUQax6BEE3VazgPbfBnrfwpw/o6rAjVN1KLybHFpZ6uwuMCH75X
	 z0ZsLpQ1L1phy/yRcuUI0DQwmFS8+zEYlpWtAIeoCRj/b8NL9rTSPTSvbvZTcmqqp2
	 ttVmiBIQXOlOARFhhozyGL7iCrWTyZdyXE0N0SMS14ylAaP5ixisycSfSWAUGxq7MD
	 7DqOb0GuvJjIQ==
Message-ID: <sashiko-outbox-255301@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] lib/irq_poll: add timer driven interrupt polling
To: "Keith Busch" <kbusch@meta.com>, linux-nvme@lists.infradead.org
In-Reply-To: <20261207215220.2842115-3-kbusch@meta.com>
References: <20261207215220.2842115-1-kbusch@meta.com>
 <20261207215220.2842115-3-kbusch@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:35:00 +0000
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] irq_poll: irq_poll_timer_start() calls nonexistent
  disable_irq_noflush()
--

commit 9658ac08b784017f597389c1522da88a2ecc9c10
Author: Keith Busch <kbusch@kernel.org>

lib/irq_poll: add timer driven interrupt polling

This commit adds the irq_poll_timer helper so interrupt handlers can
disable their interrupt and poll on an hrtimer until the poll callback
signals completion.

> diff --git a/lib/irq_poll.c b/lib/irq_poll.c
> index 08b242bbdbdf2..fd54b1fb3061f 100644
> --- a/lib/irq_poll.c
> +++ b/lib/irq_poll.c

[ ... ]

> +void irq_poll_timer_start(struct irq_poll_timer *ipt, u32 period_ns)
> +{
> +	if (test_and_set_bit(IRQ_POLL_TIMER_POLLING, &ipt->flags))
> +		return;
> +	ipt->period_ns =3D period_ns;
> +	disable_irq_noflush(ipt->irq);

[Severity: High]
Should this call disable_irq_nosync() instead of disable_irq_noflush()?
disable_irq_noflush() does not exist in the tree, which breaks builds
whenever CONFIG_IRQ_POLL is enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207215220.2842=
115-1-kbusch@meta.com?part=3D2

