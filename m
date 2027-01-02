Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22550606A31F
	for <linux-nvme@archiver.kernel.org>; Sat,  2 Jan 2027 07:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XSLRGMRo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxeZkRLl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UBgZ/dmC5mT3W9bUWGh2JhdhXXIqa14i8+FK/7bd2tw=; b=XSLRGMRoIvGL5c
	RTtbxbFXSEqoaa/6uG468isvs45tT4wrhlbmfDMz+IEuTjUKBCeTHPJyWBPwgLIHpBwn5KcHbRNfY
	bjfVqxmCFxFCIuPKVSwf7IfzMjZXahqEKupvIegT/SfKXs8y5RXqT3iyOmvlf2iwLSfTyezspVFJE
	l11aEP/G/DN9MW4QLd72bpzkX98JEtIes62C7ZxyosL/wY7w7REafYuFeOvvViXZPImsrpXrjyndk
	TyIE6vLls3AGkPf+wcRLUqJ/fLkIdz2qXL002Yp+Iia4cqTDGfAxGrZK2AqLvaKlqJAlht759s0E9
	hSSlrlNYlubm9q70trOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtvH-00000002ERx-3Qds;
	Sat, 02 Jan 2027 07:53:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtvG-00000002ERi-15Jy
	for linux-nvme@lists.infradead.org;
	Sat, 02 Jan 2027 07:53:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 75C1A60252;
	Sat,  2 Jan 2027 07:53:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 192691F000C4;
	Sat,  2 Jan 2027 07:53:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798876385;
	bh=UBgZ/dmC5mT3W9bUWGh2JhdhXXIqa14i8+FK/7bd2tw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jxeZkRLlW23LseR7VK42gRy5iVnN30XCKCWvhzr+OmqVs2ZSSynU1lisYEAbtYbUQ
	 0Z4Bn7k/sObU1arhlVkcu2YSxWRcp/3Gysfx/Yww+14PuWV1cACsePEt42CnedlFQ0
	 Hk8B/CbMJ1zvsFZxNgtIGlqpriLK0x0RzP1b0cBYzzyGij8svKLenW4RjMDm7YJev2
	 fL50d+ABROB/Qfv+0fxGE5GohY/saa+a6dztrkJP0NyGTHq1pVwDJK+BuO9axvaVaV
	 pAegGzGi4E8jfGmPqSR8xGT8hzV5kqfQ1hnRnOMRnGdRdwwRiB4EZsJGv7AfLG4YXv
	 5/fSSjjtRmN0w==
Message-ID: <sashiko-outbox-295252@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvme-auth: reject invalid suffixes in algorithm names
To: "Sreeraj S Kurup" <sreeraj.kurup@linux.dev>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20270102074630.2769-1-sreeraj.kurup@linux.dev>
References: <20270102074630.2769-1-sreeraj.kurup@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 07:53:04 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvme-auth: include linux/string.h instead of linux/sysfs.h for
  sysfs_streq()
--

commit e135ee49f40ab9378f631289f47f58c859cb1877
Author: Sreeraj S Kurup <sreeraj.kurup@linux.dev>

nvme-auth: reject invalid suffixes in algorithm names

This commit replaces strncmp() with sysfs_streq() in nvme_auth_dhgroup_id()
and nvme_auth_hmac_id() so algorithm names with trailing garbage are
rejected while still accepting a trailing newline.

> diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
> index 1fdc4e4ed0b94..2aee42f138756 100644
> --- a/drivers/nvme/common/auth.c
> +++ b/drivers/nvme/common/auth.c
> @@ -13,6 +13,7 @@
>  #include <crypto/sha2.h>
>  #include <linux/nvme.h>
>  #include <linux/nvme-auth.h>
> +#include <linux/sysfs.h>

[Severity: Low]
Should this include <linux/string.h> instead of <linux/sysfs.h>?

sysfs_streq() is declared in include/linux/string.h rather than
include/linux/sysfs.h, and drivers/nvme/common/auth.c does not use any
symbol from <linux/sysfs.h>.  Without an explicit <linux/string.h> include,
this file relies on transitive header inclusion for sysfs_streq().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102074630.2769=
-1-sreeraj.kurup@linux.dev?part=3D1

