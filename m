Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA77606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 11:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=itpmh2O9;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=ncAL3h6d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:Subject:References:Cc:To:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Twkxbqk9ppVKReu0L3B5443WNzlhE6cxmESev5Lqyl8=; b=itpmh2O9brrHI+
	7Ey21HDTpCdU/9FMGj3bt/PKSxNcCozsHwEskvRddvqJsMSXwuRHDbXU/9hi2cDVdvImOiYe42bX/
	sbHNkKYt5PsXPhnhfdOedUlYDUhyd9DStA0hzM+Vcovklat0KSG/V4RJngg5cH3PT3aR4Jy4UegLp
	VfxhpPUuP+TuCJA3e2tg7JVFGvRA5EllU1ZmkI8p8cLsSxkGtXUuQzxGdPBGVyOHHYezMhQ7Af8dO
	dWoUYyM/jYpXqq8uXcAw2/S86eAJBSmdfrsUB+w5TVUrNrmeG//RYJ18N2acctMs34OqijeB8agEd
	BfJLhZBsNVqSxW5VL7tQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgh83-0000000Ezs9-1AWU;
	Thu, 24 Dec 2026 11:37:03 +0000
Received: from mout.web.de ([212.227.15.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgh7n-0000000EzqV-2vYw
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 11:37:01 +0000
DKIM2-Signature: i=1; m=1; t=1798112203;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LW52bWVAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:LWJ64+PYTCrD161nU2a7ytsaA5WO
   WjTAYPSN7N/DPcgo00LjXSyqwvU+XYjQ6zr4BaRTLFUNMINzrgxAdrBHH2rWkYJtNRrrKkM7FGJ
   3Ph3E6UT44rrLgbBH7wMlcu/2fEXjclWvzgJmh59cONeZacS4FF2W4FCHhRjAJcualVLIBPDvJp
   qQv0LOQE+doYiSW2/QOTWxr08f9lL86y8hZEcBz1e0YHo5d++4w4u+vGCh/1xyR35y9vlp3liIB
   mLqD9v3zcFll/dqVFyPufvBgWjqDUiZ6qUFUewa2D5hXoPKfKSxtCuDzcUC7N7tbiKRXr9M5DOY
   VghgxNQ512lq4g==;
Message-Instance: m=1;
 h=sha256:
   xOH9itZn86WAy5mQTaFs0O6d/jbGlxLv1lgvEQxdRzY=:
   IFvdj+qsZhMKcV055fiBWhKIrwsXW7PheJ57m68uPO8=,
  sha512:
   t5oUfxsxPmQGojz4QVVV5gTZuh63iiHqAETibWj3X4ue5U7x76eI/aZCaP3JEW6wFnC3tUKUI+m06M/fpTQXaA==:
   8Znb4+38JNwT0mD/ZU5xjWeDYXXmjmeCJrudkkOqU9WkLoB34Z14wM1QRd/7MSLQMzVx+gTXSfGWboAQFGi/oQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798112202; x=1798717002; i=markus.elfring@web.de;
	bh=Twkxbqk9ppVKReu0L3B5443WNzlhE6cxmESev5Lqyl8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=ncAL3h6duz56LI/OXWT5hll3w1E8jSwXhqccXuBIxKfldphkwdqyC9V1cgmkMjE3
	 63i3rI//PqGTry1MZEkut16wx740MGfE93lF/98hF/ITSJfa2i0vroU3mc6y+B/pG
	 2I9188tfnK8Ij8RI9AAIaWkgY+k3JZM3ZpmHrZ0pKg6u+EiJobW0vC3TMp1sm0Xcy
	 vJJfqMnIakEzci6vNp2uQ/QBoc4o786gLZgruEg/dB+w8kE4qV15dT2tVpZ4yN6T3
	 uRjohZEXSKYnMqyIAL+EN25JrTg2ty5zJ/AGvBzo64XdDvHR4J3ixEknpbwPyUeMS
	 G2Lf9E/y/SzSIbRJBA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1N01di-1ybZ8e1lbi-00xFI8; Thu, 24
 Dec 2026 12:36:42 +0100
Message-ID: <b42dfef7-fb55-4c9e-b59c-3037b7ec90de@web.de>
Date: Thu, 24 Dec 2026 12:36:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Guixin Liu <kanie@linux.alibaba.com>, linux-nvme@lists.infradead.org,
 Christoph Hellwig <hch@lst.de>, Daniel Wagner <dwagner@suse.de>,
 Hannes Reinecke <hare@suse.de>, Jens Axboe <axboe@kernel.dk>,
 Keith Busch <kbusch@kernel.org>, Nilay Shroff <nilay@linux.ibm.com>,
 Sagi Grimberg <sagi@grimberg.me>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261224094732.2312887-3-kanie@linux.alibaba.com>
Subject: Re: [PATCH 2/2] nvme: handle sanitize asynchronous events
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261224094732.2312887-3-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:nruxTfILNi6kSp7ULtAsKJaolBbF8HRCz3yaOM4w4hN9fZa76nB
 /2+kxI/RwVYx3dqQpLae8EIGTDbC6cokCY4kCTscwD5dhvms5N70irvAyr840cOc3DQYroZ
 GhJWFeB+sunzn94wSsYNvDBLJjqNo4+qps/YAxtlKI2XO8wyUeBeEQ1fmDv6Ntc+d6nlx7H
 FL+DjzB854TW//Q2iVnbQ==
UI-OutboundReport: notjunk:1;M01:P0:Si0zw2ZdiUA=;H9ip9g0ULQeh36fl9mdI3INv5qZ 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
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_033648_131520_B40AE124 
X-CRM114-Status: UNSURE (   4.74  )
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
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E2=80=A6
> +++ b/drivers/nvme/host/core.c
=E2=80=A6
> +static void nvme_sanitize_work(struct work_struct *work)
> +{
=E2=80=A6
> +	bool live;
> +
> +	spin_lock_irqsave(&ctrl->lock, flags);
=E2=80=A6
> +	live =3D nvme_ctrl_state(ctrl) =3D=3D NVME_CTRL_LIVE;
> +	spin_unlock_irqrestore(&ctrl->lock, flags);
=E2=80=A6

Under which circumstances would you become interested to apply a macro cal=
l
like =E2=80=9Cscoped_guard(spinlock_irqsave, &ctrl->lock)=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4/source/include/linux/spinlock.h#L642=
-L645

Regards,
Markus

