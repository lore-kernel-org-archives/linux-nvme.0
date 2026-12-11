Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A0F606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 15:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FWtbC4rb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cprwz9OB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MFJ7e8rG1Dam9L3Mjnp/Gud73dgGPn0lvPNHqs8fUqY=; b=FWtbC4rb0eSMGw
	15jyMrULPXEyF+3kwTwI/w+TLAWOUnoKtC8cYgewac6iQKC8BIONCInZCJemSFChJCKkG85QkY8uq
	8uWA1AFddAwGtQ5QR2sl1QJUcaZLKbtwY6VTb+Hrl15GriOCYk3+4gE6yWnySd51fL25t5HrF22nB
	300Kv+t22+bwaiGD04UEtBaJiwI1OEyj93JWjvvFrTRbxV3twVZheWx9xCqXCUSi8ufoERVQkHwo9
	lhsLtxw0j2QJyhgn63hSK3g+MFTt1lQTrgQ9Sjc3fNGQsQlfguVKhRTIxFQaUOjJw7aMTNlIybh1b
	s3UFl0+fJxTljRtZTnjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2HM-000000017G4-0p7P;
	Fri, 11 Dec 2026 15:11:24 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2HJ-000000017Eh-2Upc
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 15:11:22 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so12080215e9.1
        for <linux-nvme@lists.infradead.org>; Fri, 11 Dec 2026 07:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001879; x=1797606679; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MFJ7e8rG1Dam9L3Mjnp/Gud73dgGPn0lvPNHqs8fUqY=;
        b=Cprwz9OBlZvpPtPygnKvUta4DRXrYxVNjGBoKcHd1yXRkomEphnPyKH/bSanfZuhae
         MVqZhJgfakSY8D70MTsIePvjrQnB4hzkZp5irNAr3um6+/eoQymWFHTWWF8lWHLMOWoZ
         y2MjQIeMc6AAiJn8R595Ug3NT3x7TjPUeTJhQT14NuyJHdSN4kQ29DCQ+JX84e2LwHQb
         JQ/W2C1zT6XOo52v17jiUKk18Lzd5vdv2x8+J5BPZXlurGbN0TKApsfp0KsqKJSY06gb
         +xpvnU5chWZZYOPfu9JeydQx9goAw6dW7EYjwmFfofauGJH+Q8vFab/asdWUjh+7OSPQ
         Etkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001879; x=1797606679;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MFJ7e8rG1Dam9L3Mjnp/Gud73dgGPn0lvPNHqs8fUqY=;
        b=Wg/tsnerVq14oieMhZ8KjJGjDhxukt975JHJHkm6op6rdEzc/7lTYoPiJB6fnUmqPb
         m26gqguNESIs3ECMOa5KALijvEtBTevYNjFN+OIk/JRZLnz8WIo9CIWPW96Mccifu6ni
         1vYEEm1OsKeUfsIxX0EnxS1otm21+3bdy+Y1OhbUd1Fh4EpTnTsNBm3yRFjMKFsGXVRK
         5UHA8e7aqBGzPTs9k8Xi9deK9nRT/2aW7KiOD76QLEwPW2jhI9PEhU9RZoRvyY3VTU01
         Y4s1mkB/bjOvD9UlICJOuEU574u03+Rl8uxfm7wdCt0L9zeWYdhc2l7+vXOzjNL5wLIi
         6u7A==
X-Forwarded-Encrypted: i=1; AL+hErHgiRm5wQ8F0oQ2OwetBV1+DJNyF0aKH5eEOD2Lb503y4m195n7PlHUTBHdau+pYqcMw9CJH333BDtl@lists.infradead.org
X-Gm-Message-State: APuU4Z9kBLPzfibLUP1lRjhW7F+MCSJMDpxDNHNq2+3u/p1n9pocYhH5
	0CyLlSLWT67LqxVEFuMfJs/W9hxYXyWRrQxx9Gfi+Einr2U4T948Xdwi
X-Gm-Gg: AZFdTZdkUB/gzY25vlbq51esRYdiS8LKwJOtQdpWxVScE3vH7XVK5tazAIt08oUCA6z
	cpJDWpPhkwLwzdizMIXJS+zpKPhIpItQVPNc2oAskRGQFb8eP3NcSxe0o56slyOwiVFgwu9Mv3q
	QKxv22Mp/wRN+5C6ISK9mUrVN47UtSJlAQJFIwqRRIj8o6Viowvoi9USkx6Wk6oRmutAJhM/xOl
	eDUhaK6sbQtuw7snI1Df2KXCTDRIhOFN3AQ7wIftoMEVCBOmZg3+23qVqwUimPAhCZmnZz3J4Cj
	+3n/6U0rsPeGbs/8NcPdeF6egihi0yYg7YBJP3ZoxGyhSTOZZ+OB0fh97L7fyLPCNxvejmVItIs
	YmAEbd+CVppWh9gZfAT2RVyfWj1Ezwh13oqD66p3othqiLWdiuYqfZzi7oSjmiGHf3WgvbyotcS
	n3ihNHdP0MkxUK+Ya4JXtWIxAdsm8CwoQpIqp349XyeCK2f3iylF7w6OafSUBvVy0PsLP/KfBKb
	duUXOvAywY+HHkhZSYtIzEfI1rFQJAlsqXWAwCWYIoqVcWzjyj2OHMyWxJVWF7UJ1BiYTKIqO/x
	UktooFFhkb46U5eThgD4Vqyre2wC7We2Abh9THt+HZbZiUpGhEy8m7lI4XnCU4xkXg==
X-Received: by 2002:a05:600c:3144:b0:4bc:1ec2:10a5 with SMTP id 5b1f17b1804b1-4bc27a30d95mr58495185e9.27.1797001878917;
        Fri, 11 Dec 2026 07:11:18 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm55451255e9.0.2026.12.11.07.11.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:11:18 -0800 (PST)
Date: Fri, 11 Dec 2026 15:11:11 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Martin Belanger via B4 Relay
 <devnull+martin.nvme.dev.gmail.com@kernel.org>
Cc: martin.nvme.dev@gmail.com, Sabrina Dubroca <sd@queasysnail.net>, John
 Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Chuck Lever <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon
 Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, Donald
 Hunter <donald.hunter@gmail.com>, =?UTF-8?B?QXNiasO4cm4=?= Sloth
 =?UTF-8?B?VMO4bm5lc2Vu?= <ast@fiberby.net>, Hannes Reinecke
 <hare@kernel.org>, Christoph =?UTF-8?B?QsO2aG13YWxkZXI=?=
 <christoph.boehmwalder@linbit.com>, Eric Biggers <ebiggers@kernel.org>,
 "Jason A. Donenfeld" <Jason@zx2c4.com>, Ard Biesheuvel <ardb@kernel.org>,
 Herbert Xu <herbert@gondor.apana.org.au>, Alistair Francis
 <alistair.francis@wdc.com>, netdev@vger.kernel.org,
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org,
 drbd-dev@lists.linbit.com, linux-crypto@vger.kernel.org,
 linux-kernel@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>
Subject: Re: [PATCH RFC net-next 1/4] tls: move the key install out of
 do_tls_setsockopt_conf()
Message-ID: <20261211151111.4f0c9007@pumpkin>
In-Reply-To: <20261210-keyupdate-handshake-rfc-v1-1-42c927f5b26c@gmail.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
	<20261210-keyupdate-handshake-rfc-v1-1-42c927f5b26c@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_071121_677593_65CBF383 
X-CRM114-Status: GOOD (  29.08  )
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
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 14:11:28 -0500
Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org> wrote:

> From: Martin Belanger <martin.belanger@dell.com>
> 
> The next patch lets the kernel install TLS 1.3 keys for KeyUpdate.
> Use one function for both, so that such a key takes the same path as
> a key set with the TLS_TX or TLS_RX socket option, including device
> offload.
> 
> No functional change.
> 
> Signed-off-by: Martin Belanger <martin.belanger@dell.com>
> ---
>  net/tls/tls.h      |   3 ++
>  net/tls/tls_main.c | 117 +++++++++++++++++++++++++++++++----------------------
>  2 files changed, 71 insertions(+), 49 deletions(-)
> 
> diff --git a/net/tls/tls.h b/net/tls/tls.h
> index 60a37bdaaa25..1e7b2d1568ad 100644
> --- a/net/tls/tls.h
> +++ b/net/tls/tls.h
> @@ -147,6 +147,9 @@ void tls_strp_abort_strp(struct tls_strparser *strp, int err);
>  int init_prot_info(struct tls_prot_info *prot,
>  		   const struct tls_crypto_info *crypto_info,
>  		   const struct tls_cipher_desc *cipher_desc);
> +int tls_install_crypto_info(struct sock *sk,
> +			    struct tls_crypto_info *crypto_info, int tx,
> +			    bool update);

You've got two 0/1 arguments, one 'int' and the other 'bool'.
Being consistent would be nice.
OTOH lots of true/falue arguments get pretty hard to follow when reading the
code (of callers), named flags read better.

>  int tls_set_sw_offload(struct sock *sk, int tx,
>  		       struct tls_crypto_info *new_crypto_info);
>  void tls_update_rx_zc_capable(struct tls_context *tls_ctx);
> diff --git a/net/tls/tls_main.c b/net/tls/tls_main.c
> index d24e86e7f42d..71977a8f4860 100644
> --- a/net/tls/tls_main.c
> +++ b/net/tls/tls_main.c
> @@ -618,6 +618,71 @@ static int validate_crypto_info(const struct tls_crypto_info *crypto_info,
>  	return 0;
>  }
>  
> +/* Install the key in @crypto_info for one direction: offload it to the
> + * device if possible, in software otherwise. With @update, replace the
> + * current TLS 1.3 key, else @crypto_info is ctx->crypto_send or
> + * ctx->crypto_recv. Called with the socket locked.
> + */
> +int tls_install_crypto_info(struct sock *sk,
> +			    struct tls_crypto_info *crypto_info, int tx,
> +			    bool update)
> +{
> +	struct tls_context *ctx = tls_get_ctx(sk);
> +	int conf, rc;
> +
> +	if (tx) {
> +		rc = tls_set_device_offload(sk);
> +		conf = TLS_HW;
> +		if (!rc) {
> +			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXDEVICE);
> +			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXDEVICE);
> +		} else {
> +			rc = tls_set_sw_offload(sk, 1,
> +						update ? crypto_info : NULL);

This line isn't long enough to need splitting.
I also think you could kill the 'update' flag by making the caller pass
crypto_info == NULL (or have I misread the code?).

> +			if (rc)
> +				return rc;
> +
> +			if (update) {
> +				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXREKEYOK);
> +			} else {
> +				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXSW);
> +				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXSW);
> +			}
> +			conf = TLS_SW;
> +		}
> +	} else {
> +		rc = tls_set_device_offload_rx(sk, ctx);
> +		conf = TLS_HW;
> +		if (!rc) {
> +			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXDEVICE);
> +			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXDEVICE);
> +		} else {
> +			rc = tls_set_sw_offload(sk, 0,
> +						update ? crypto_info : NULL);
> +			if (rc)
> +				return rc;
> +
> +			if (update) {
> +				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXREKEYOK);
> +			} else {
> +				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXSW);
> +				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXSW);
> +			}
> +			conf = TLS_SW;
> +		}
> +		if (!update)
> +			tls_sw_strparser_arm(sk, ctx);
> +	}
> +
> +	if (tx)
> +		ctx->tx_conf = conf;
> +	else
> +		ctx->rx_conf = conf;

That code could go inside the other 'if'.
(The old code has an if (rc) goto ... between them.

David

> +	update_sk_prot(sk, ctx);
> +
> +	return 0;
> +}
> +
>  static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
>  				  unsigned int optlen, int tx)
>  {
> @@ -629,7 +694,6 @@ static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
>  	union tls_crypto_context tmp = {};
>  	bool update = false;
>  	int rc = 0;
> -	int conf;
>  
>  	/* TLS and sockmap are mutually exclusive. A socket already in a
>  	 * sockmap (i.e. with a psock attached) cannot be upgraded to TLS.
> @@ -707,55 +771,10 @@ static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
>  		goto err_crypto_info;
>  	}
>  
> -	if (tx) {
> -		rc = tls_set_device_offload(sk);
> -		conf = TLS_HW;
> -		if (!rc) {
> -			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXDEVICE);
> -			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXDEVICE);
> -		} else {
> -			rc = tls_set_sw_offload(sk, 1,
> -						update ? crypto_info : NULL);
> -			if (rc)
> -				goto err_crypto_info;
> -
> -			if (update) {
> -				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXREKEYOK);
> -			} else {
> -				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXSW);
> -				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXSW);
> -			}
> -			conf = TLS_SW;
> -		}
> -	} else {
> -		rc = tls_set_device_offload_rx(sk, ctx);
> -		conf = TLS_HW;
> -		if (!rc) {
> -			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXDEVICE);
> -			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXDEVICE);
> -		} else {
> -			rc = tls_set_sw_offload(sk, 0,
> -						update ? crypto_info : NULL);
> -			if (rc)
> -				goto err_crypto_info;
> -
> -			if (update) {
> -				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXREKEYOK);
> -			} else {
> -				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXSW);
> -				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXSW);
> -			}
> -			conf = TLS_SW;
> -		}
> -		if (!update)
> -			tls_sw_strparser_arm(sk, ctx);
> -	}
> +	rc = tls_install_crypto_info(sk, crypto_info, tx, update);
> +	if (rc)
> +		goto err_crypto_info;
>  
> -	if (tx)
> -		ctx->tx_conf = conf;
> -	else
> -		ctx->rx_conf = conf;
> -	update_sk_prot(sk, ctx);
>  
>  	if (update)
>  		return 0;
> 


