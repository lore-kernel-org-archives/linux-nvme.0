Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB29606A32F
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 09:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zqDR8eHG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGu0IekS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GCi9diDthqwGdVomgdROLCMvQecgLphx6r/+O70WgFs=; b=zqDR8eHGteZbji
	xflqNTMOZQJm54WueX/F1lu0XWIidoCaW+aKZ0/qaBj9JZMPcGbbCbfTaiXQ7PvMBhw7aUfePnyyr
	WDmv3vq3iGDCB07k4Z0RUKdXqUTq9FNp4Hvrj/YKNckANkl+Bcp8IKlcdD2lIU6Z+AWEsiEf9EzSk
	Lv054IfKrvK5vJnF4ypViObP1hlEQIoByOD8s8idFyB8OnFCd4N5yYxIFA/lr9id+l1sxkClOM/+f
	fjwyXrLQw7B67N89Nt/ooeHAQiIYYrRhRAuVuuDOquvjTGSvhGDtOUyb7WvIElwe5RvlOjsgDqKFn
	ShhnOLHHRn3Obyh9DJNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUe7-00000001tb0-3pno;
	Fri, 18 Dec 2026 09:53:03 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUe6-00000001taq-2cVu
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 09:53:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4C50D40F83;
	Fri, 18 Dec 2026 09:53:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73D6D1F000D9;
	Fri, 18 Dec 2026 09:53:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587582;
	bh=GCi9diDthqwGdVomgdROLCMvQecgLphx6r/+O70WgFs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mGu0IekSF7u5l9s+PLiHGRQslFDQ3dnWLgpfEpZITD9NVXYgr8fVZKEPcnF7Jm9tx
	 vWCX3sQBCMR77biv4hIRYIap1S+q7DpKW3C6wKPbfBJxDn5iCv79drq60SnzYX98xP
	 eW8DiFnFbF8jxixtUmugLCGUJWsSrLlIgLfGF5GbNYBkEjcqyMNMuMLdYZTnMyyJ7l
	 zAkYVLuPTpmv5VfQEd1vD/QmpVStNck474b4SZ2NMVYYE8g+roLI+pk7PBI/9asmTq
	 ApqvstFaFqgy4in4QxohXE8TBNd595LaD0AK5ZFHmbt53wmEvFfEhty3XOG+1XUxry
	 aSopr5eXEMMvg==
Message-ID: <sashiko-outbox-277238@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 09/11] nvme: parse dhchap keys during option parsing
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261218-dhchap-keyring-v4-v10-9-12bb3090bc9a@kernel.org>
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
 <20261218-dhchap-keyring-v4-v10-9-12bb3090bc9a@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:53:01 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nvme-auth: uninitialized keyref logged in
  nvme_dhchap_psk_create()
- [Low] nvme: initial DH-HMAC-CHAP key retained in opts after sysfs
  secret rotation
--

commit a334131da554c5d433bfdfd4389f77b7d9d3aea5
Author: Hannes Reinecke <hare@kernel.org>

nvme: parse dhchap keys during option parsing

This commit parses DH-HMAC-CHAP secrets into dhchap keys during fabrics
option parsing and stores key references in struct nvmf_ctrl_options
instead of plain secret strings.  It also adds kxchap_host_key and
kxchap_ctrl_key sysfs attributes to display the key serials.

> diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
> index 54c52043663d3..e14c6b828fac3 100644
> --- a/drivers/nvme/host/fabrics.c
> +++ b/drivers/nvme/host/fabrics.c

[ ... ]

> @@ -1121,6 +1114,41 @@ static int nvmf_parse_options(struct nvmf_ctrl_opt=
ions *opts,
>  			pr_warn("failfast tmo (%d) larger than controller loss tmo (%d)\n",
>  				opts->fast_io_fail_tmo, ctrl_loss_tmo);
>  	}
> +
> +	opts->host =3D nvmf_host_add(hostnqn, &hostid);
> +	if (IS_ERR(opts->host)) {
> +		ret =3D PTR_ERR(opts->host);
> +		opts->host =3D NULL;
> +		goto out;
> +	}
> +
> +	if (host_secret) {
> +#ifdef CONFIG_NVME_HOST_AUTH
> +		key =3D nvme_dhchap_psk_create(host_secret, strlen(host_secret));
> +		if (IS_ERR(key)) {
> +			ret =3D PTR_ERR(key);
> +			goto out;
> +		}
> +		pr_debug("using dhchap host key %08x\n", key_serial(key));
> +		opts->dhchap_key =3D key;
> +#endif
> +	}

[Severity: Medium]
Does calling nvme_dhchap_psk_create() here (and in dhchap_secret_store() /
dhchap_ctrl_secret_store()) log an uninitialized stack value on error?

drivers/nvme/common/keytype-dhchap.c:nvme_dhchap_psk_create() {
	...
	key_ref_t keyref;
	...
	if (IS_ERR(key)) {
		pr_warn("failed to create dhchap psk '%s', error %ld\n",
			description, PTR_ERR(keyref));
		goto out_free;
	}

	/* instantiate it and link it into the target keyring */
	ret =3D key_instantiate_and_link(key, data, data_len, NULL, NULL);
	if (ret < 0) {
		pr_warn("instantiate dhchap psk '%s' failed, error %ld\n",
			description, PTR_ERR(keyref));
		key_put(key);
		key =3D ERR_PTR(ret);
	}
	...
}

keyref is never assigned, so any malformed DH-HMAC-CHAP secret fails in
key_instantiate_and_link() (now that the upfront "DHHC-1:" check is gone)
and passes uninitialized stack memory to pr_warn().  This is undefined
behavior and leaks a stack word into dmesg instead of PTR_ERR(key) or ret.

[ ... ]

> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 76692a000023b..dcc7b657af4e6 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c

[ ... ]

>  static ssize_t dhchap_secret_store(struct device *dev,
>  		struct device_attribute *attr, const char *buf, size_t count)

[ ... ]

> +	nvme_auth_stop(ctrl);
> +	mutex_lock(&ctrl->dhchap_auth_mutex);
> +	old_key =3D ctrl->host_key;
> +	if (old_key) {
> +		/* invalidate old per-controller key */
> +		if (key_serial(old_key) !=3D key_serial(ctrl->opts->dhchap_key)) {
> +			dev_dbg(ctrl->device, "invalidate host key %08x\n",
> +				key_serial(old_key));
> +			do_invalidate =3D true;
> +		}
> +	}
> +	ctrl->host_key =3D key;
> +	mutex_unlock(&ctrl->dhchap_auth_mutex);
> +	kfree_sensitive(dhchap_secret);
>  	/* Start re-authentication */
>  	dev_info(ctrl->device, "re-authenticating controller\n");
>  	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
>  	flush_work(&ctrl->dhchap_auth_work);
> =20
> -	if (host_key) {
> -		key_invalidate(host_key);
> -		key_put(host_key);
> +	if (old_key) {
> +		if (do_invalidate)
> +			key_invalidate(old_key);
> +		key_put(old_key);
>  	}
>  	return count;
>  }

[Severity: Low]
When rotating the secret for the first time via dhchap_secret_store(),
should the initial key in ctrl->opts->dhchap_key also be invalidated and
released (and similarly for ctrl->opts->dhchap_ctrl_key in
dhchap_ctrl_secret_store())?

On the first rotation, old_key matches ctrl->opts->dhchap_key, so
do_invalidate stays false and key_put(old_key) only drops the refcount
from 2 to 1.

Because opts->dhchap_key is never replaced or used again after
nvme_auth_init_ctrl(), the superseded initial secret stays valid and
un-wiped in kernel memory until nvmf_free_options(), whereas previously
it was wiped immediately with kfree_sensitive() and invalidated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dhchap-key=
ring-v4-v10-0-12bb3090bc9a@kernel.org?part=3D9

