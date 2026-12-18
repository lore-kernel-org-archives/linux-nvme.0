Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA8DE606A331
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 11:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MjvIXA5H;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZpNHHLMy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J+QqxIB0OI7gulOD6M384DYmYTBGYbxNruBBn0OR8Ig=; b=MjvIXA5HgijSZ4
	Kja7ZlPZMNor9khDJBWWjcNtz9LcH5HRIrVgWW3BkqEUOGmsjj48BlLihhdxbTFAE0eRRyPEd7X+j
	H52CyiRVjY0Zc9BDaw4eaHNAMbGody6CKDIvRG1XxoFi95J9od8dDShyaCQtGX9Xrz2NtqPABikO6
	3TYafWv1aLGdL/i9icdKUyDy6LdPJVz7OsZTuVrIN/kJANOF8sD/T4uws26jD1/fNf49T1LPxqXHA
	3NCmDtTxjJ6wk9ysIIFKwuY43hm3K9Z7kpcycj74VGIpbSuFIMfOUxywGi6CThCCe4/L1+K5N3dWk
	nXgKmYgS+VKlJDyhaQeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWQd-00000002FF4-1drf;
	Fri, 18 Dec 2026 11:47:15 +0000
Received: from mail-yx2-x06.google.com ([2607:f8b0:4864:41::6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWQZ-00000002FE0-1GXD
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 11:47:14 +0000
Received: by mail-yx2-x06.google.com with SMTP id 956f58d0204a3-680a88b51c0so701655d50.1
        for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 03:47:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797594430; x=1798199230; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J+QqxIB0OI7gulOD6M384DYmYTBGYbxNruBBn0OR8Ig=;
        b=ZpNHHLMySNalxN5i5jBamMrO4ra8G/ihqAZlW8RhFl3ZmRgA+yKPxX5cQdZjC7pI0d
         ETOyHLTS8aaMHac+S3tg3tKju1oOxEWcT6EixtKNvTAltuTVOaU9o2SYdqytbN3iG+x9
         wHjHQsL1BARJVI8kVr/0Z1zFGFX0YNe1iVivjQLZaiQ+ugTLgQD4/tFZGcEzvtdSEaHd
         yJb6qEzwPzzFMfrBxCjheEtZSGKMb9rX7HCg0ERK2OjFqvJMACa4W/pwjRgaSXTJNhU4
         jpGB8A3eivnHfDRlZ/LN/uhX+SA8sFHZiqkc3oG9JETApw1wJDC3W9TDzi0EpEnXq4bi
         f9VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594430; x=1798199230;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J+QqxIB0OI7gulOD6M384DYmYTBGYbxNruBBn0OR8Ig=;
        b=MI9qDzyJ3bPZCKyGm44bFPEsglhCFB3elQHo7xsHqxHYWIOJtl+bCBYqBScAcQrkL8
         ItQjFw/FoxP+qgl3ByTj9uEupJMf+UjHMwnVg8o4jTV4ctlHlDGJt3L+i6z1hLwE3tEJ
         nh/n+kt4heWpyjOcbdpn9qbfOoPHZpVIiXet7bYUHCbwuS7AcNtq7qLmgn/xk/EV7rXs
         FHW+sDZ4Xz+xgKQ1M5n5um74cajLDUHKMxwMNltqfBrnKQYD2DL9nGYRQxOdmSY9ff55
         humr6m80wuQ4C20QQ1tZJWfaPcGy2JjsgcmX7cVYV6p4Y67MFh5dWAg0XW1VoaIX+7nK
         QMbg==
X-Gm-Message-State: AB4q+uGdrqXeLYlQhwQmVJSkAp4XypNi4N+5fID8hgM4RxZg+kBjXjVW
	Im+Rj1O3uwXy5gUNpWCkbRiik2la0v04w9RkBkBH+pbwELQB4J6Yw1s8
X-Gm-Gg: AZFdTZed/5pnXXAR/cbSlESr1Q1o0WqCCjz0+ypFvuB7sm6aekKuOfmiGvh81m+47ZA
	1kqigAUxKMVBjYxQPXhkp2CMdYHUWaC/XB3eX+ezFHxB/Mq05dZXwJYnDwxgO4RWArPkymG/YvE
	fIRY9cdiIfv7NPnIqV2X5phip7q4qb++5E+GjHig9XcwNMpB1OCy0GqBSWl74G/3zNk8v+BKumQ
	Hsi8WDpg/jg2SsfqPK1eWICc3KEZmKCj3rvMjrJiuGmE5v828eZfXp195JjJ6ZOlHJwS3lf0Q48
	2L4K0RdelkTWscJ32UA2MU+XPPn6WVkV5tE5rN3vYjKwKlZ+aktAH9j/alp49KAkWMP205Ys64l
	QQ+CttEZIcKFtciAa8nZSxMeWSdOt9Kf1y2UYbizFJPFttzpuDatWtPjovKycSE5V9yinGv3aVL
	CZF47ioaE41/cYzI6OtasA4cpN2zH44E1QTXcpF8a1eX+wJq+CrQukdhe7A1G3g93ooqGxcwk7o
	5L6rGua1CjupesROFVgRy3Z446c5ysbhyKnaG1ISfU3om1sJ9JN8pohZnp01ETXFmDY2ZE+psxI
	r9a4VNfSujhyGLhouq5h0u70/ccRV38JW0HD5/0fW2iGnrU8/Du/dhqy
X-Received: by 2002:a05:690e:d4f:b0:67c:332f:3fdc with SMTP id 956f58d0204a3-680cf9128damr677882d50.82.1797594429856;
        Fri, 18 Dec 2026 03:47:09 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6809503af35sm4401531d50.0.2026.12.18.03.47.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:47:09 -0800 (PST)
Message-ID: <8bb6c695-51b1-4c5c-8228-ccf35a709a1f@gmail.com>
Date: Fri, 18 Dec 2026 06:47:08 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 07/11] nvme-keyring: add 'dhchap' key type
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
 <20261218-dhchap-keyring-v4-v10-7-12bb3090bc9a@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v10-7-12bb3090bc9a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_034711_568390_F7B5D603 
X-CRM114-Status: GOOD (  38.94  )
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
> Add a 'dhchap' keytype to store DH-HMAC-CHAP secret keys.
> Keys are stored with a 'user-type' compatible payload, such
> that one can use 'user_read()' to access the raw contents
> and the 'read()' callback to get the base64-encoded key
> data in the DH-HMAC-CHAP secret representation.
> 
> With the upcoming keystore rework each key will hold a
> reference on the associated keytype, so we cannot have the
> keyring and the keytype definitions in the same file.
> So implement keytype 'dhchap' in a separate module to avoid
> circular dependencies.
> 
> Signed-off-by: Hannes Reinecke <hare@kernel.org>

Reviewed-by: Martin Belanger <martin.belanger@dell.com>
Tested-by: Martin Belanger <martin.belanger@dell.com>

> ---
>  MAINTAINERS                          |   1 +
>  drivers/nvme/common/Kconfig          |   6 +
>  drivers/nvme/common/Makefile         |   2 +
>  drivers/nvme/common/keytype-dhchap.c | 245 +++++++++++++++++++++++++++++++++++
>  4 files changed, 254 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 5a329c4d10c4247f24542b468d6411d976486515..987250c5f07cbe8b52f115a3ef5f7d500690a0e1 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -20051,6 +20051,7 @@ NVM EXPRESS FABRICS AUTHENTICATION
>  M:	Hannes Reinecke <hare@suse.de>
>  L:	linux-nvme@lists.infradead.org
>  S:	Supported
> +F:	drivers/nvme/common/keytype-dhchap.c
>  F:	drivers/nvme/common/keytype-psk.c
>  F:	drivers/nvme/host/auth.c
>  F:	drivers/nvme/target/auth.c
> diff --git a/drivers/nvme/common/Kconfig b/drivers/nvme/common/Kconfig
> index 069d996ff7491a11a8763842610d4c968eb6d1a6..8317e7185b9ee4305c984acfe9c9bac13b192191 100644
> --- a/drivers/nvme/common/Kconfig
> +++ b/drivers/nvme/common/Kconfig
> @@ -9,6 +9,12 @@ config NVME_KEYTYPE_PSK
>         tristate
>         select KEYS
>  
> +config NVME_KEYTYPE_DHCHAP
> +       tristate
> +       select KEYS
> +       select CRC32
> +       select NVME_KEYRING
> +
>  config NVME_AUTH
>  	tristate
>  	select CRYPTO
> diff --git a/drivers/nvme/common/Makefile b/drivers/nvme/common/Makefile
> index 60369d25a217032492169f5a1eff0be45baca7a3..2b8e94fb5bc23484ea9f14573a8371b10e9d0f88 100644
> --- a/drivers/nvme/common/Makefile
> +++ b/drivers/nvme/common/Makefile
> @@ -4,10 +4,12 @@ ccflags-y			+= -I$(src)
>  
>  obj-$(CONFIG_NVME_AUTH)		+= nvme-auth.o
>  obj-$(CONFIG_NVME_KEYTYPE_PSK)	+= nvme-keytype-psk.o
> +obj-$(CONFIG_NVME_KEYTYPE_DHCHAP) += nvme-keytype-dhchap.o
>  obj-$(CONFIG_NVME_KEYRING)	+= nvme-keyring.o
>  
>  nvme-auth-y			+= auth.o
>  nvme-keytype-psk-y		+= keytype-psk.o
> +nvme-keytype-dhchap-y		+= keytype-dhchap.o
>  nvme-keyring-y			+= keyring.o
>  
>  obj-$(CONFIG_NVME_AUTH_KUNIT_TEST) += tests/auth_kunit.o
> diff --git a/drivers/nvme/common/keytype-dhchap.c b/drivers/nvme/common/keytype-dhchap.c
> new file mode 100644
> index 0000000000000000000000000000000000000000..d282d327091a93f8acfefc091d850563b47668c5
> --- /dev/null
> +++ b/drivers/nvme/common/keytype-dhchap.c
> @@ -0,0 +1,245 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (c) 2023 Hannes Reinecke, SUSE Labs
> + */
> +
> +#include <linux/module.h>
> +#include <linux/crc32.h>
> +#include <linux/base64.h>
> +#include <linux/unaligned.h>
> +#include <linux/seq_file.h>
> +#include <linux/key-type.h>
> +#include <keys/user-type.h>
> +#include <linux/nvme.h>
> +#include <linux/nvme-tcp.h>
> +#include <linux/nvme-keyring.h>
> +
> +/**
> + * nvme_dhchap_psk_preparse - prepare DH-HMAC-CHAP key data
> + * @prep: preparsed payload of the key data
> + *
> + * Decode the DH-HMAC-CHAP key data passed in @prep and
> + * store the resulting binary data. The binary data includes
> + * space for the CRC, the version, and the hmac identifier,
> + * but the data length is just the key data without the CRC.
> + * This allows the user to read the key data via the
> + * 'user_read()' function. The additional 'version' ahd 'hmac'
> + * data is used in the ->read() callback to generate the
> + * base64 encoded key.
> + */
> +static int nvme_dhchap_psk_preparse(struct key_preparsed_payload *prep)
> +{
> +	struct user_key_payload *upayload;
> +	size_t datalen = prep->datalen;
> +	int ret = -EINVAL, offset = 0;
> +	char *data, *p;
> +	u32 crc;
> +	u8 version = 1, hmac;
> +
> +	/* Limit the maximum size of a key to 1k to avoid overflow */
> +	if (!prep->data || prep->datalen < 10 || prep->datalen > 1024) {
> +		pr_debug("%s: Invalid key data length %zu\n",
> +			 __func__, prep->datalen);
> +		goto out_err;
> +	}
> +	data = kzalloc(prep->datalen + 1, GFP_KERNEL);
> +	if (!data) {
> +		ret = -ENOMEM;
> +		goto out_err;
> +	}
> +	memcpy(data, prep->data, prep->datalen);
> +	if (sscanf(data, "DHHC-1:%02hhu:%n", &hmac, &offset) != 1) {
> +		pr_debug("%s: invalid key header\n", __func__);
> +		goto out_free_data;
> +	}
> +
> +	if (hmac > 3) {
> +		pr_debug("%s: invalid hash id %d\n", __func__, hmac);
> +		goto out_free_data;
> +	}
> +
> +	/* skip header and final ':' character */
> +	if (offset > prep->datalen) {
> +		pr_debug("%s: invalid key data\n", __func__);
> +		goto out_free_data;
> +	}
> +	datalen = prep->datalen - offset;
> +	p = memchr(data + offset, ':', datalen);
> +	if (p) {
> +		*p = '\0';
> +		datalen = strlen(data);
> +		datalen -= offset;
> +	}
> +
> +	/*
> +	 * payload is < key | version | hmac >
> +	 * base64 decode will always return less data
> +	 * than the encoded data, so allocating the size
> +	 * of the encoded data will be large enough.
> +	 */
> +	upayload = kzalloc(sizeof(*upayload) + datalen, GFP_KERNEL);
> +	if (!upayload) {
> +		ret = -ENOMEM;
> +		goto out_free_data;
> +	}
> +
> +	/* decode the data */
> +	prep->payload.data[0] = upayload;
> +	ret = base64_decode(data + offset, datalen, upayload->data,
> +			    true, BASE64_STD);
> +	if (ret < 0) {
> +		pr_debug("%s: Failed to decode key\n", __func__);
> +		ret = -EINVAL;
> +		goto out_free_payload;
> +	}
> +	if (ret != 36 && ret != 52 && ret != 68) {
> +		pr_debug("%s: invalid decoded key size '%d'\n",
> +			 __func__, ret);
> +		ret = -EINVAL;
> +		goto out_free_payload;
> +	}
> +	ret -= 4;
> +	crc = ~crc32(~0, upayload->data, ret);
> +	if (get_unaligned_le32(upayload->data + ret) != crc) {
> +		/* CRC mismatch */
> +		pr_debug("%s: CRC mismatch for key\n", __func__);
> +		ret = -EKEYREJECTED;
> +		goto out_free_payload;
> +	}
> +	/* append version and hmac to the payload */
> +	upayload->data[ret + 4] = version;
> +	upayload->data[ret + 5] = hmac;
> +	upayload->datalen = ret;
> +	prep->quotalen = ret + 6;
> +	prep->datalen = ret + 6;
> +	kfree_sensitive(data);
> +	return 0;
> +out_free_payload:
> +	kfree_sensitive(upayload);
> +out_free_data:
> +	kfree_sensitive(data);
> +out_err:
> +	prep->payload.data[0] = NULL;
> +	prep->quotalen = 0;
> +	return ret;
> +}
> +
> +/**
> + * nvme_dhchap_encoded_key_size - Size of the base64-encoded key
> + * @size: size of the decoded key
> + *
> + * Returns the expected size of the key after base64 encoding
> + * including 4 bytes of CRC.
> + */
> +static inline int nvme_dhchap_encoded_key_size(int size)
> +{
> +	int keylen = -EINVAL;
> +
> +	switch (size) {
> +	case 32:
> +		keylen = 48;
> +		break;
> +	case 48:
> +		keylen = 72;
> +		break;
> +	case 64:
> +		keylen = 92;
> +		break;
> +	default:
> +		break;
> +	}
> +	return keylen;
> +}
> +
> +/**
> + * nvme_dhchap_psk_read - read callback for dhchap key types
> + * @key: key to read from
> + * @buffer: buffer for the key contents
> + * @buflen: length of @buffer
> + *
> + * Formats the DH-HMAC-CHAP key in base64-encoded form as
> + * defined in the NVM Express TCP Transport Specification Rev 1.1,
> + * Section 3.6.1.5 'PSK Interchange Format'. The payload of @key
> + * is assumed to be of 'struct user_key_payload', with the data
> + * consisting of the key data of length 'upayload->datalen', followed
> + * by four bytes of CRC, one byte version, and one byte hmac fields.
> + */
> +static long nvme_dhchap_psk_read(const struct key *key,
> +				 char *buffer, size_t buflen)
> +{
> +	const struct user_key_payload *upayload;
> +	size_t datalen, keylen;
> +	u8 version, hmac;
> +	long ret;
> +
> +	upayload = user_key_payload_locked(key);
> +	/*
> +	 * Expected output string length:
> +	 * strlen("DHHC-") +
> +	 * version (= 1) +
> +	 * ':' (= 1) +
> +	 * hmac (= 2) +
> +	 * ':' (= 1) +
> +	 * encoded base64 key length +
> +	 * ':' (= 1)
> +	 */
> +	ret = nvme_dhchap_encoded_key_size(upayload->datalen);
> +	if (ret < 0)
> +		return ret;
> +	keylen = ret + 11;
> +	if (!buffer || !buflen)
> +		return keylen;
> +	else if (buflen < keylen)
> +		return keylen;
> +
> +	memset(buffer, 0, buflen);
> +	version = upayload->data[upayload->datalen + 4];
> +	hmac = upayload->data[upayload->datalen + 5];
> +	ret = sprintf(buffer, "DHHC-%01hhu:%02hhu:", version, hmac);
> +	if (ret < 0)
> +		return -ENOKEY;
> +	/* Include the trailing CRC */
> +	datalen = upayload->datalen + 4;
> +	ret += base64_encode(upayload->data, datalen, buffer + ret,
> +			     true, BASE64_STD);
> +	buffer[ret] = ':';
> +	ret++;
> +	return ret;
> +}
> +
> +static void nvme_dhchap_psk_free_payload_rcu(struct rcu_head *head)
> +{
> +	struct user_key_payload *payload;
> +
> +	payload = container_of(head, struct user_key_payload, rcu);
> +	kfree_sensitive(payload);
> +}
> +
> +static struct key_type nvme_dhchap_psk_key_type = {
> +	.name           = "dhchap",
> +	.preparse       = nvme_dhchap_psk_preparse,
> +	.free_preparse  = user_free_preparse,
> +	.instantiate    = generic_key_instantiate,
> +	.update         = user_update,
> +	.revoke         = user_revoke,
> +	.destroy        = user_destroy,
> +	.describe       = user_describe,
> +	.read           = nvme_dhchap_psk_read,
> +};
> +
> +static int __init nvme_keytype_dhchap_init(void)
> +{
> +	return register_key_type(&nvme_dhchap_psk_key_type);
> +}
> +
> +static void __exit nvme_keytype_dhchap_exit(void)
> +{
> +	unregister_key_type(&nvme_dhchap_psk_key_type);
> +	rcu_barrier();
> +}
> +
> +MODULE_LICENSE("GPL");
> +MODULE_AUTHOR("Hannes Reinecke <hare@suse.de>");
> +MODULE_DESCRIPTION("NVMe DH-HMAC-CAP keytype implementation");
> +module_init(nvme_keytype_dhchap_init);
> +module_exit(nvme_keytype_dhchap_exit);
> 


