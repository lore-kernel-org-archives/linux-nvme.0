Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2A7606A32E
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 09:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HVHotep4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lvw89F7W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7pjapET59r+eVViH7pv76CC5c9yfZXv8HtE1PnAYswM=; b=HVHotep4HPMQIW
	qCJgbnqpQnn01nzuyMn6bEQz0CrAtnmB2zQrXKdln9y179Nu9p1ZT4nnhTYlJolQpd5S5KQGVJWMX
	//ENXLmSukM2CbOEfXJNFi/Rd8jQT3dQlk09JNbP5IfuRlkSM3GVr7OToitP8GUfSYQHafs7hwsUi
	ed7nwrm1oSTfM4mwIM0W70rh+Kl9cSgVCeZLe3CEOmmi5WjCEZ8haMnWlBY6kPeuok5Wy28Nq9fNj
	pI2uIQSmre/fl0a3er8xCWnXZnyqjvSZuqoSAaVYhFo4MtCkPnNTgFNcVvRixi8PtM+fBmwXqjUQJ
	0cVqSjjiDGVPTwBfIbiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUUg-00000001sS4-1ZoH;
	Fri, 18 Dec 2026 09:43:18 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUUW-00000001sRI-2jNU
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 09:43:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A087260F7B;
	Fri, 18 Dec 2026 09:43:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A81FD1F000DB;
	Fri, 18 Dec 2026 09:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586987;
	bh=7pjapET59r+eVViH7pv76CC5c9yfZXv8HtE1PnAYswM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lvw89F7Wh307x3ULn84+xgyRmuMj5UOa/HMAlCythEC8dgN0d/hwhvepX7NxnmWhD
	 HI5bSWrZGrL++EGUu5UJi/UfGcNtm7SoJVj51lm2oJB0e5ph+ll5ycRB5Dg7K+6s42
	 E7nSSd+HBakP+gjJ3cqedlTKxnmV25JfMYt0a1Aep9Uw8t8PrltJKeOutHHpbguqiy
	 DQ3+jmKYHkhp0z8bKyBex/g0imOEAo3sl7icPfFIo2U05gAyoQXHyOSGvvV1nC2Snq
	 jPeHofnff0+4NbS39Kjcl3aCie10lFp0uA+4rvHpYOv/dSoh+/WctIQexHu4Bb8b4q
	 IOYnBDf8oaYCQ==
Message-ID: <sashiko-outbox-277221@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 05/11] nvme-auth: wait for authentication to finish
 when changing keys
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261218-dhchap-keyring-v4-v10-5-12bb3090bc9a@kernel.org>
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
 <20261218-dhchap-keyring-v4-v10-5-12bb3090bc9a@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:43:06 +0000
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
- [High] nvme-auth: UAF and double-free of dhchap secret across
  nvme_auth_stop()
- [Medium] nvme-auth: unsynchronized stop, key swap, and flush_work() in
  sysfs stores
--

commit 7b673db256fe1133db2269fd05a4a3c248936fbf
Author: Hannes Reinecke <hare@kernel.org>

nvme-auth: wait for authentication to finish when changing keys

This commit moves nvme_auth_stop() after parsing the new secret and adds
flush_work() after queuing dhchap_auth_work in dhchap_secret_store() and
dhchap_ctrl_secret_store().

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
Can calling nvme_auth_stop() between kfree_sensitive(opts->dhchap_secret) a=
nd
the reassignment of opts->dhchap_secret cause a use-after-free?

nvme_auth_stop() sleeps in cancel_work_sync(&ctrl->dhchap_auth_work) while
in-flight authentication completes across queues.  No lock protects
opts->dhchap_secret, so a concurrent sysfs read or write sees the freed
pointer for that entire window:

CPU0                               CPU1
dhchap_secret_store()
  kfree_sensitive(opts->dhchap_secret)
  nvme_auth_stop(ctrl)
    cancel_work_sync(...)  [sleeps]
                                   dhchap_secret_show()
                                     sysfs_emit(..., opts->dhchap_secret)
                                       <-- use-after-free
  opts->dhchap_secret =3D dhchap_secret

A concurrent writer in dhchap_secret_store() can also pass the freed pointer
to strcmp() and double free it with kfree_sensitive().  The same regression
exists for opts->dhchap_ctrl_secret in dhchap_ctrl_secret_store().

Moving nvme_auth_stop() before kfree_sensitive() and synchronizing pointer
replacement before freeing avoids this.  Later commit "nvme: parse dhchap
keys during option parsing" removes these fields, but this patch breaks
bisectability and carries a Fixes tag for stable backports.

>  		host_key =3D ctrl->host_key;
>  		mutex_lock(&ctrl->dhchap_auth_mutex);
>  		ctrl->host_key =3D key;
>  		mutex_unlock(&ctrl->dhchap_auth_mutex);
>  		nvme_auth_free_key(host_key);
> -	} else
> +	} else {
>  		kfree_sensitive(dhchap_secret);
> +		nvme_auth_stop(ctrl);
> +	}
>  	/* Start re-authentication */
>  	dev_info(ctrl->device, "re-authenticating controller\n");
>  	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
> +	flush_work(&ctrl->dhchap_auth_work);

[Severity: Medium]
Does flush_work(&ctrl->dhchap_auth_work) guarantee that re-authentication h=
as
finished when key stores or other authentication paths run concurrently?

kernfs only serializes writes per open file descriptor, and no outer lock
covers nvme_auth_stop(), key replacement, queue_work(), and flush_work()
across dhchap_secret_store() and dhchap_ctrl_secret_store():

CPU0                               CPU1
dhchap_secret_store()
  queue_work(nvme_wq, ...)
                                   dhchap_ctrl_secret_store()
                                     nvme_auth_stop(ctrl)
                                       cancel_work_sync(...)
  flush_work(&ctrl->dhchap_auth_work)
    <-- returns without authenticating

Because cancel_work_sync() cancels pending work without running it, CPU0 can
return to userspace before authentication runs on any queue.

Two other races can mutate ctrl->host_key or ctrl->ctrl_key during an active
handshake.  An NVME_SC_AUTH_REQUIRED completion in __nvme_complete_rq() can
re-queue dhchap_auth_work between nvme_auth_stop() and the key swap.

Reconnect and TLS paths (nvmf_connect_admin_queue(), nvmf_connect_io_queue(=
),
and tls_configured_key_store()) also queue per-queue chap->auth_work direct=
ly
via nvme_auth_negotiate(), which bypasses nvme_auth_stop() altogether.

Serializing the stop, key swap, queue_work(), and flush_work() sequence with
a dedicated outer mutex and coordinating with direct nvme_auth_negotiate()
callers would enforce the wait guarantee.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dhchap-key=
ring-v4-v10-0-12bb3090bc9a@kernel.org?part=3D5

