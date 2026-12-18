Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70842606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 13:42:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oM8kTM2T;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxWTAlNw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dET+lsW1G2MzvvQJHXsfwL9UAMaBTuayk9LrmkIQqp0=; b=oM8kTM2THmENcx
	ztdlmGXnEsTksKE3hTzua5WV2wVx+Frmdcy2PcolzBY5yS0nXfS93I2Fl6lxqUOGSIic8Tjg5zmrz
	eaYhxDpP1v36sgAysv85lBT5hAPLWMvEOULwBW61S+P+/wejpKcG52RLYNcgP9GQmabrnc5oO5JZG
	jNrlGNvhhHgZYgpWBW69Z2JQAPAOhN09np0vlbCGxNt97T/i1blEcsgqIzrGcmR+uceFJE+nWW5w6
	3gFX/+8dFus2gTbLuvxHPdRDKiyGl17t9TZbG3RVz4kcA3nxYdmHPBBxjBocFyqeA72Bt5cCWxUWz
	+tmbLCZanXXIZUmEKVEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYEQ-00000002cxh-2GBj;
	Fri, 18 Dec 2026 13:42:46 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYEM-00000002cxA-0F2J
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 13:42:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 49C544509E;
	Fri, 18 Dec 2026 13:42:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 668891F000DB;
	Fri, 18 Dec 2026 13:42:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601361;
	bh=dET+lsW1G2MzvvQJHXsfwL9UAMaBTuayk9LrmkIQqp0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AxWTAlNw4dfSg7kS2Z8+lYTfxT34Z79qC8E6FV8ZxoGMoTxH80rhxgPh+rD1Zz2A5
	 KHtaGoIUGSXSGHlGlb0SI9voS4FvIcLOnr44kDv050WAmcZeCCsU5Ch/Ir6/6Od4JT
	 wzhtlG8JmTwpKXAA5uwldiQiriU6s36X2Wl3u4IJwuy5QU6s42EhavAJKXnRJmqVA0
	 6XHBtzf1AqZfN/tVENkearzHz5j4TzQYEI55j8KscLpg9ajU/Vbd8sVZDDiBqgSIiq
	 8Jku0T2jtBs4UxJOlWYwLW4SQWyLyQ0yS4Gol7YD6+F252H1ppsrWo92k3yeSpaSL+
	 2+AsE1D0v6YlA==
Message-ID: <sashiko-outbox-277809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 09/11] nvme: parse dhchap keys during option parsing
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org, "Martin
 Belanger" <martin.belanger@dell.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v11-9-4f55c49de35a@kernel.org>
References: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
 <20261218-dhchap-keyring-v4-v11-9-4f55c49de35a@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 13:42:40 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvme: kxchap sysfs serial format diverges from sibling attrs and
  ABI doc
--

commit e523b27feb5cb7841b9c3bbf8f9c6181c25cac4f
Author: Hannes Reinecke <hare@kernel.org>

nvme: parse dhchap keys during option parsing

This commit moves DH-HMAC-CHAP secret parsing into fabrics option parsing by
creating a dhchap key stored in struct nvmf_ctrl_options, and adds
kxchap_host_key and kxchap_ctrl_key sysfs attributes to expose the key
serials.

> diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stab=
le/sysfs-nvme
> index 1826df9161d24..eb1cf2acf72f9 100644
> --- a/Documentation/ABI/stable/sysfs-nvme
> +++ b/Documentation/ABI/stable/sysfs-nvme
> @@ -183,6 +184,25 @@ Description:
>  		Only available when CONFIG_NVME_HOST_AUTH is enabled and
>  		for fabrics controllers.
> =20
> +What:		/sys/class/nvme/nvmeX/kxchap_host_key
> +What:		/sys/class/nvme/nvmeX/kxchap_ctrl_key
> +Date:		December 2026
> +KernelVersion:	7.4
> +Contact:	Hannes Reinecke <hare@suse.de>
> +Description:
> +		kxchap_host_key: Shows the key serial (in hexadecimal format)
> +		of the key containing the DH-HMAC-CHAP secret for this controller.
> +		Reading returns an empty string if not set or an error code
> +		if the key is invalid.
> +
> +		kxchap_ctrl_key: Shows the key serial (in hexadecimal format)
> +		of the key containing
> +		the DH-HMAC-CHAP controller secret for bidirectional authentication.
> +		Same format as dhchap_key.

[ ... ]

> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 3239d402a443f..313ddce553154 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c

[ ... ]

> +static ssize_t kxchap_host_key_show(struct device *dev,
> +		struct device_attribute *attr, char *buf)
> +{
> +	struct nvme_ctrl *ctrl =3D dev_get_drvdata(dev);
> +	struct key *key;
> +	ssize_t count =3D 0, ret;
> +
> +	mutex_lock(&ctrl->dhchap_auth_mutex);
> +	key =3D ctrl->host_key;
> +	if (!key) {
> +		mutex_unlock(&ctrl->dhchap_auth_mutex);
> +		return 0;
> +	}
> +	down_read(&key->sem);
> +	ret =3D nvme_dhchap_validate_key(key);
> +	if (!ret)
> +		count =3D sysfs_emit(buf, "0x%08x\n",
> +				   key_serial(key));
> +	up_read(&key->sem);
> +	mutex_unlock(&ctrl->dhchap_auth_mutex);
> +	return ret < 0 ? ret : count;
> +}
> +static DEVICE_ATTR_ADMIN_RO(kxchap_host_key);
> +
> +static ssize_t kxchap_ctrl_key_show(struct device *dev,
> +		struct device_attribute *attr, char *buf)
> +{
> +	struct nvme_ctrl *ctrl =3D dev_get_drvdata(dev);
> +	struct key *key;
> +	ssize_t count =3D 0, ret;
> +
> +	mutex_lock(&ctrl->dhchap_auth_mutex);
> +	key =3D ctrl->ctrl_key;
> +	if (!key) {
> +		mutex_unlock(&ctrl->dhchap_auth_mutex);
> +		return 0;
> +	}
> +	down_read(&key->sem);
> +	ret =3D nvme_dhchap_validate_key(key);
> +	if (!ret)
> +		count =3D sysfs_emit(buf, "0x%08x\n",
> +				   key_serial(key));
> +	up_read(&key->sem);
> +	mutex_unlock(&ctrl->dhchap_auth_mutex);
> +	return ret < 0 ? ret : count;
> +}

[Severity: Low]
Should kxchap_host_key and kxchap_ctrl_key match the format of tls_key and
tls_configured_key, or document the 0x prefix explicitly?

Both kxchap_host_key_show() and kxchap_ctrl_key_show() emit "0x%08x\n",
while sibling tls_key_show() and tls_configured_key_show() emit bare
"%08x\n" matching /proc/keys.  Documentation/ABI/stable/sysfs-nvme does not
mention the 0x prefix and refers to a non-existent dhchap_key attribute.

Later commit "nvme-auth: distinguish between generated and pre-provisioned
keys" fixes the dhchap_key reference and adds store handlers using
kstrtos32(buf, 0, &key_id), which relies on the 0x prefix under base 0, so
documenting the 0x prefix in sysfs-nvme would avoid stable ABI ambiguity.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dhchap-key=
ring-v4-v11-0-4f55c49de35a@kernel.org?part=3D9

