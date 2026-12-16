Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2381606A320
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 14:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2ep1tnUE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z/zOjG8y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3bp+w4cgsn7zht+OsV+Mw959Llzxvz+RBAPk7n27YHI=; b=2ep1tnUEhdW3hI
	2yizvhH9onj34ewW5Zi9x5zvFXJUbuD5/19msjJCfgkvrcwWHVIKMVzKNV+lrHMB7Do3mk99nN4OK
	/4Bt13CPM+N7+WAeGDQfPQZfwZABm0yA1pfGQLyf0CpYwKkulh2JQeRutJbuivcjZgSIzZFmH+qbu
	ZDkwBw2bZPZERIF3v4YqMhNXroxCwVUJ2CxOW0L45iJ7bNvgvRL+1eht94wr3pouu2ieGua9fJxE7
	A1E989MAUvIl/oCzcqbiYIPtypktoL1r6x3ZzWTdOxxD+x+vlJ1HDWYGbdoXSg6zIUgSSJjyseh5L
	gImFVynMRc8Px6PcrO/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqLM-0000000E5wh-2ips;
	Wed, 16 Dec 2026 14:51:00 +0000
Received: from mail-qk2-x0a.google.com ([2607:f8b0:4864:34::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqLJ-0000000E5vL-0emf
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 14:50:58 +0000
Received: by mail-qk2-x0a.google.com with SMTP id af79cd13be357-94d596d59d9so48621585a.0
        for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 06:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432656; x=1798037456; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3bp+w4cgsn7zht+OsV+Mw959Llzxvz+RBAPk7n27YHI=;
        b=z/zOjG8yZN2DY8bJJtWAIJmDSdM7NlVsfjwDMxEcZg0TTv+bWyeua4Af1TJOTh/Wxt
         0V40YuNI5W+ObBcD/vX6Z8X6cUCeolwj9N6EFkLNiNJ2ooULce4FVeOM3WoIBGaYID74
         0wvpaZLtqLf2fWkavBdx/7/c++28WZDjLLROk/rF4p+IRIHi4kTKKBjVpYMlYoIppVbO
         /hrgIrX4g0IFSv1b7DO3bZYy1IqD+Zm6jJQYYJIHBwIJaH0a8gsPwpFi+rZzLzaXiXDH
         C/r/UgLAUIG5fH9+9yzVHokb8Y4rNLTvXynGEjQowFrOjAHzmWns7IjVrbq6AhP9ckF5
         1zLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432656; x=1798037456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bp+w4cgsn7zht+OsV+Mw959Llzxvz+RBAPk7n27YHI=;
        b=FYt+Vz+wM+pzNrHrepMQP1Abte97HtGQfuY4ChCWJ/miGlIoEmhyWFDcUOCc+h00Mm
         R8tdwDFDkkKBz1BGpOiTW67k5bRfO7hxfaisnaLVkPrE7JmrB1kB3dGZ88uG3EboXJE1
         KhHvRbUxLnQo7crVG11iDw51DRDTYcnYrpx1XnUZ5fIP3bjmGilMjpZh359EOTae4UTg
         GtaoKv3c2NZuQ1gWiVL2GtvBZLSuk7vaShYCOMF7dbacGv2iDjaejY2l30/uZA+lCRmU
         c8YU283kxbqv79rrf8SRfQSG2pmvwxhTVgwK2bHPNxfOfFPf3C/tz3tKSBJDjkZirfp3
         pBPw==
X-Gm-Message-State: AB4q+uGMMFgoHCm5KKfHJaHkpoJVPiBBMEBcktaun32R5M5234zTZWlF
	36Box+SE+E7vck6J3l93HVFMYNsg4SjUUACf1RzOvvvphXzkEjD3OWU4
X-Gm-Gg: AZFdTZcRZSXeNa2TGn6U0e/kLJZWt9ilULTmFI8v7dcVhLB/DfbWnbheqKjtZhErOqv
	q7uw8lNLHFZFBIFDIbd6O/Idxy5pM3cV1XWuWbAPGKmRtdYH+56SUqZygzIkX5mLHqLlogawUxY
	2/uLJ1bXg6ZdDDoYDtCCjgFO4jWxrEjU7eGUfXl30pye6uGWErREillIec3kk9fsw5yhbvzTnfU
	M147wRMQYVlz+JyM6KqfgM2RTx+F++hdPre8+2OsXvsUXnpxz/hCWla5LmFVktYil4Zruw6IKiw
	11X/5LFejW/N1j2nEteBuOjsuitz6/WIsyPCGNX3Kq1Q6Luf1lCIh7ZNf3GF72uJEUGuyH9HybF
	NrQ0yJe0f9pM5b432uUDTZjXoART2/4KW4r77oixGiLBFWr1l5oQvMZ97xECdReo/Vp5lXWz11H
	uRCNZKSHJXFAztAAv0ZXg96H3QSQWC1Jy8/VIdIYJe4dUrQ1PT7ocxRWYNn/8NtfApQP9p5STGA
	ekMgTYrTP7a0ZzqRVi626dnh4n6LyVXCLVmDJzwYttos6j35jsDFkNKjWtq41VPIv7sr7ZeYrI7
	PgbvY26/qJ0rFjnW1cV103V+F+cQS/Y7yMoEXCDVgTux48t3+3U5iC8YpQ==
X-Received: by 2002:a05:620a:4550:b0:94c:981a:7431 with SMTP id af79cd13be357-94d807173c1mr376026985a.53.1797432655707;
        Wed, 16 Dec 2026 06:50:55 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm20242666d6.15.2026.12.16.06.50.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:50:55 -0800 (PST)
Message-ID: <8f57a7ac-ebf4-498b-a06f-96b52689fed7@gmail.com>
Date: Wed, 16 Dec 2026 09:50:54 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 02/11] nvme-keyring: use user_describe()
To: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Hannes Reinecke <hare@suse.de>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-2-6fa48550137d@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261216-dhchap-keyring-v4-v9-2-6fa48550137d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_065057_204560_C1141A36 
X-CRM114-Status: UNSURE (   7.15  )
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
X-Spam-Status: No, score=-9.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/26 07:04, Hannes Reinecke wrote:
> The .describe callbacks are indentical to user_describe(), so use
> the generic function.

Looks good, also with the seq_file.h include removed.

Reviewed-by: Martin Belanger <martin.belanger@dell.com>


