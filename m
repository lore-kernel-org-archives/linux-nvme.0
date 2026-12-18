Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40432606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 11:46:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YauarqZy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SqBPPaYv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=j1028Db5tMzaQ5Jlx/hQ0Z2o15u3+53GaNhxqgRqLRY=; b=YauarqZyNOc6Es
	mOEO1cxxnoMtuumEnOud1n64EkpjNYtElYUVa/sUYHFlv65R0FNaOgGd95cYqc2CN2HtExbGEkZ8x
	Zb7FiNWKIiJ3uPHWBLiQrTao8qLLOz0YAF61Vwu0CH6hgEpSU8kHmVix7pselCHN3x6ri2rCpZpTf
	Wvz8d0t1IcAVbHVqoFXgDvsHfzKJwePwgSvEkk2ctdxyl7Qe55AXw+0aP7aUNddf1MBfv1YErWqDZ
	4hBfud8FAMh0KgPIuN/iJMoivD7nk7+FwV40rha703fmOWPIa4FrnsGNlaoWZTOaEH0kazu7n3efn
	pxCk5ZH2inet2Vij0Qpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWPZ-00000002EtW-3eza;
	Fri, 18 Dec 2026 11:46:09 +0000
Received: from mail-yx2-x09.google.com ([2607:f8b0:4864:41::9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWPW-00000002EsN-1qCG
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 11:46:08 +0000
Received: by mail-yx2-x09.google.com with SMTP id 00721157ae682-8b7d1c50fddso3405277b3.0
        for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 03:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797594365; x=1798199165; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j1028Db5tMzaQ5Jlx/hQ0Z2o15u3+53GaNhxqgRqLRY=;
        b=SqBPPaYv6I8j1lqpHxNetZHuU6slz8iFeg0KI/lIvq8n4NkCR+qCehiWGKKUPDEVmP
         r7/3BIdxdL0B7xmkdwrgUY8COCj/WV4FJTUjWoeiosUvnkiO91OwpDcAalSrQnmq02v2
         cmSWthWsnSa4W0h1XyTjD9BtOTgV5BbPFiPtCWHCgAzqYEDPflFyLTP1xHIOHZrOSEhK
         Ywjm50HuRtOhfQN2egfCmTxIVu1N+O9dfx8GEJ7u9Y0cydDzk9Tj+U3P4d0aLLEWkTih
         OB3qoiHCm2dl+BRgNNG4E0P5o27M64RfbgRWCtvahALFDjA+o9sho1HQR1heAvmPsNdV
         9yoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594365; x=1798199165;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j1028Db5tMzaQ5Jlx/hQ0Z2o15u3+53GaNhxqgRqLRY=;
        b=rAOUGYeCPBzFWe2KtIDei3Wyx6WQOuYZsmm66fzEpPHv4iYEBFq44Uogma8Beh3Ww6
         lrSp56NRWtpu0ewWWt64rFE2cVtB0vJfL869PKzucw9HOf8suHz319HZRWXXHbelM8/+
         MoWzByrn/gqN8TEzT4Y6k1kfiTZKwjTwDOp+MbCSrU4zgkSEY76ZpbthewM6xZW7SPMo
         ga46H98oLYMtqWnQbN1I9I35Ues7DxUubaLAdmtzPcv66RspUFqE4T3LngYg1SeO7Q7l
         3Jzu0w/xWV/U19nPtUrq6r1dXrxqk99o96RQ/TWsh8m0UgT5QINkC8kn064q0FZ6mXBd
         lnnQ==
X-Gm-Message-State: AB4q+uEzIjbe3bI3bf5Iqet+stdz6tMlh4n+izQp06AUrPGs49hp/GSL
	4A2BjCG0o/XUN+FOFXeNJRxwdjV83aVpRW7v6nuNC1c8ziFlER9AA06T
X-Gm-Gg: AZFdTZdZ01nanRmbNYUFKZjtWlq9erwn7mAmUyrCqBvtwIFm/iSmqO6MJfYMZdx3dhy
	u1J/3Wsaixc1r+xXtyn8w/ZGKzUt1XEiMfeZeEk4t5DYKgTCIPhCElnD6uzl+1PsOj0i5oOxjuv
	0jsqGtTuUpPbUfnWgkM1lL/Y1GeSeS/KQvaZBSsSb8ws4OC9Hr/0g2ySM72A3Ys5eAJPgH1dxTM
	WfZ/2EVepcVh3TlHDgpGhGx9SxDSWQQaGrbSaqFmBW+FS9rM3WAsST6eRoHZeLJArFRLI10bbpI
	24dQMevYjbTDFOXGPKBl4i6lSYKQx5LsKlhMW3OVAkPw0dUJ1dr+uT0obIBBJhHOktr2w2c9tsD
	rHcfSaYnx0YJ6GBRB66oQeJazOe9IJyBhDjMTsMvZ/j/vxhd87nrLZNfRVNDndhhdFIjf570AMc
	/DNVMIyPSGrDkZ5tOqb6NcdwWIXYxaYbNrCcaNiV2b+ZzbLcAjLQQh8x1QRk96WULHhhEcXzy6b
	cQYHUrgLfagDYvd6KMNusaw5JzVE6piZHioJ/BgjYx8Kmg6x+P/DNLB1vj+/54l0sk+RNoD3lBt
	D22ynV53XUJP9mkRtzNiwBLYG4LtnY5aDqx5j9VRw8Ppq/v/pOwZr4rXRQ==
X-Received: by 2002:a05:690c:78e:b0:8b0:f116:122c with SMTP id 00721157ae682-8b7f3ae89d4mr7454157b3.8.1797594364928;
        Fri, 18 Dec 2026 03:46:04 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7d04d8515sm27465667b3.4.2026.12.18.03.46.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:46:04 -0800 (PST)
Message-ID: <b6678338-15b7-4eef-9b7a-f3a8d5f52bf7@gmail.com>
Date: Fri, 18 Dec 2026 06:46:03 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 02/11] nvme-keyring: use user_describe()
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
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
 <20261218-dhchap-keyring-v4-v10-2-12bb3090bc9a@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v10-2-12bb3090bc9a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_034607_061687_DE1DF359 
X-CRM114-Status: GOOD (  15.32  )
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/26 04:30, Hannes Reinecke wrote:
> The .describe callbacks are indentical to user_describe(), so use
> the generic function.
> 
> Signed-off-by: Hannes Reinecke <hare@kernel.org>

Reviewed-by: Martin Belanger <martin.belanger@dell.com>

> ---
>  drivers/nvme/common/keyring.c | 9 +--------
>  1 file changed, 1 insertion(+), 8 deletions(-)
> 
> diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
> index 87cb51e1f5a7f330af4705f4058f661d15f5984a..04dc2f6007f2576519d6c7eec112fc37137cbbd0 100644
> --- a/drivers/nvme/common/keyring.c
> +++ b/drivers/nvme/common/keyring.c
> @@ -4,7 +4,6 @@
>   */
>  
>  #include <linux/module.h>
> -#include <linux/seq_file.h>
>  #include <linux/key-type.h>
>  #include <keys/user-type.h>
>  #include <linux/nvme.h>
> @@ -42,12 +41,6 @@ struct key *nvme_tls_key_lookup(key_serial_t key_id)
>  }
>  EXPORT_SYMBOL_GPL(nvme_tls_key_lookup);
>  
> -static void nvme_tls_psk_describe(const struct key *key, struct seq_file *m)
> -{
> -	seq_puts(m, key->description);
> -	seq_printf(m, ": %u", key->datalen);
> -}
> -
>  static bool nvme_tls_psk_match(const struct key *key,
>  			       const struct key_match_data *match_data)
>  {
> @@ -85,7 +78,7 @@ static struct key_type nvme_tls_psk_key_type = {
>  	.instantiate    = generic_key_instantiate,
>  	.revoke         = user_revoke,
>  	.destroy        = user_destroy,
> -	.describe       = nvme_tls_psk_describe,
> +	.describe       = user_describe,
>  	.read           = user_read,
>  };
>  
> 


