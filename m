Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EBA606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 16:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XltsGh6F;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQFHnbt3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HKZm3tjxjtfMNDeq18o3O/eQDiqTtN9UCR+cpIAfvKs=; b=XltsGh6FoAiCjg
	VTkBnf+WOhgqxiYSyDcx2s8rFHD4JXykKzVbA3iSJ6PBaQok2fVYP4Q6wKGJR8NmaqooJRFhxmZi8
	QLkzvSRTto2q+g37SkA1KUe/3ElUyEphZ59h5pcmxFyLigQMxDlUUqVmZJzF4pQFPidyvm+xB8hSS
	QSuW5rB+IclmGYIp+QU07zstmAFsm1IR0s1keuENOKkCKpH1p3nMFTb1DoHQ/MRIotVzj9tHYY6n0
	NuaxzrusWRHaWqCwXFmT8y5zxR5KVwxdmwgHde394K5UCsRjBsQN+Wv+Dk1WHBGphJD7hScL/EMA9
	TgXByTYlN6h73tCa19dQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaWQ-000000032Qp-2PTu;
	Fri, 18 Dec 2026 16:09:30 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaWP-000000032QY-0QH5
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 16:09:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2FE3944D95;
	Fri, 18 Dec 2026 16:09:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DD3D1F000DB;
	Fri, 18 Dec 2026 16:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610168;
	bh=HKZm3tjxjtfMNDeq18o3O/eQDiqTtN9UCR+cpIAfvKs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TQFHnbt3gD9lYbjDp9q13gmv4SpvMf5lUoR44KI2RGVal7n4lSFNWIXdXJqRIFPCc
	 ClJa965VWTJWrkeb1oBOC3A5d/167wU2mcCWy5KghzvR0L5Z7Tw1TEepppd4xr5/dA
	 p6Vsgd9gRmTM6qaIiD3bJNKsM9SpapDwrcGrhqAJ/4xfrBu8Jyb3vdKfq0AjYRiMvM
	 BC2s4uydxU3IuifgC6lKq+DThsuX9EL20K6vRphwn6vHum7TTxVrKcdiK/T/MG7fOI
	 ZcaJfx6VsLSaINvKjKCrdZzG9yl9BKjtLNuZ9K0AMmwJA5pGBe8G+V3ys+ukyrKLe9
	 xGNh5u+UUIHrg==
Message-ID: <sashiko-outbox-278144@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 05/11] nvme-auth: wait for authentication to finish
 when changing keys
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org, "Martin
 Belanger" <martin.belanger@dell.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v12-5-e6c531595986@kernel.org>
References: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
 <20261218-dhchap-keyring-v4-v12-5-e6c531595986@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 16:09:26 +0000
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
- [High] nvme-auth: UAF and double-free of dhchap secret across
  nvme_auth_stop()
--

commit aca69ea9d978674b7e7a26b6818431a1d51217e2
Author: Hannes Reinecke <hare@kernel.org>

nvme-auth: wait for authentication to finish when changing keys

This commit moves nvme_auth_stop() in dhchap_secret_store() and
dhchap_ctrl_secret_store() after parsing the new key, and adds flush_work()
to wait for re-authentication to complete.

> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 35f871e3e0c0a..13f3229b36a53 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c
> @@ -843,7 +843,6 @@ static ssize_t dhchap_secret_store(struct device *dev,
>  	if (!dhchap_secret)
>  		return -ENOMEM;
>  	memcpy(dhchap_secret, buf, count);
> -	nvme_auth_stop(ctrl);
>  	if (strcmp(dhchap_secret, opts->dhchap_secret)) {
>  		struct nvme_dhchap_key *key, *host_key;
>  		int ret;
> @@ -854,17 +853,21 @@ static ssize_t dhchap_secret_store(struct device *d=
ev,
>  			return ret;
>  		}
>  		kfree_sensitive(opts->dhchap_secret);
> +		nvme_auth_stop(ctrl);
>  		opts->dhchap_secret =3D dhchap_secret;

[Severity: High]
Can calling nvme_auth_stop() between kfree_sensitive(opts->dhchap_secret)
and reassigning opts->dhchap_secret cause a use-after-free or double free?

CPU0                              CPU1
dhchap_secret_store()
  kfree_sensitive(opts->dhchap_secret)
  nvme_auth_stop(ctrl)
    cancel_work_sync(...)
    [sleeps on active auth]
                                  dhchap_secret_show()
                                    sysfs_emit(..., opts->dhchap_secret)
                                      <-- use-after-free
  opts->dhchap_secret =3D dhchap_secret

nvme_auth_stop() sleeps in cancel_work_sync() while authentication finishes,
leaving opts->dhchap_secret pointing to freed memory with no lock protecting
sysfs readers or writers.  A concurrent dhchap_secret_store() also reads the
freed pointer in strcmp() and frees it again, causing a double free.

dhchap_ctrl_secret_store() has the same regression for
opts->dhchap_ctrl_secret.  Calling nvme_auth_stop(ctrl) before
kfree_sensitive() and synchronizing updates to the secret pointer avoids
exposing the freed buffer across cancel_work_sync().

Later commits "nvme-auth: switch to use 'struct key'" and "nvme: parse
dhchap keys during option parsing" remove these string fields, but this
regression still affects bisection and standalone stable backports via the
Fixes tag.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dhchap-key=
ring-v4-v12-0-e6c531595986@kernel.org?part=3D5

