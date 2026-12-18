Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B46B606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 13:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YHhtSY6U;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzcagwwz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LC6dm/TDk9WUFJo5+cTBIolG3MQWtH/QDBuXArntiZ8=; b=YHhtSY6UgWw3qT
	a2CXjdkjABjoBDV/kTq8NRpLRqFfNEenAiXW4nYS8gGbXJXPdDJuEl2nwf4YNxeuKfRc5pzwrQPye
	rQpgTctF9IlvvsbD92FYDBja1HLaJ48mx+QQt2TyGPtPJraCuitjhHOEtXQ5DN88w2sOF6Hkjt9iA
	juTF1NFK9QpDDkcEyxGjECy5ERnc+dwOeIQKzjYxnZdKbTGxTEo/iwMFSFzrqpT0txi10rzle4qVI
	PclQjB5ewSOATy9XbfCXx0wbEu5TtF3Go9QhJtrdB5NrOZfgGFvDWRm2Eijs2oglN1kKMV2SErYdR
	l5jyWySy4VzVp8tPR3KA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXy9-00000002aSm-17pL;
	Fri, 18 Dec 2026 13:25:57 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXy7-00000002aRY-1CzE
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 13:25:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 642B943D11;
	Fri, 18 Dec 2026 13:25:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83C6B1F000DB;
	Fri, 18 Dec 2026 13:25:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600354;
	bh=LC6dm/TDk9WUFJo5+cTBIolG3MQWtH/QDBuXArntiZ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fzcagwwzb9pj9DMc4sqAey++RWlcmZDKXdR0NPyuemOE0V/d0wVjQ/oLCAMs3yl68
	 CIr5rqtKTgcLdL1ve8skSO+xJqHVzeJrN1jx4OCGPuG0b3NUlldiVd9FbLVlzvVJqM
	 Cgj+iAQy6P2Gy0HXHdFMRDFelZvD7sBWPheMpblmyOHHQoUk6kaFxcZLG8pgAjBkuT
	 /MMaX5OIOBkOgUAoQxkOZDvaE+cHrc26n3xbfGa396aLbEt6wmRUPXzMNnJpZ1/wNA
	 /Y21ABkIskde0eap7m6b99k448ONCWkt0Cm9pF8OVB7N7h919N9QGwI+wE0iQ9ZVJf
	 5z/NldM6Hi8RQ==
Message-ID: <sashiko-outbox-277774@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 05/11] nvme-auth: wait for authentication to finish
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
In-Reply-To: <20261218-dhchap-keyring-v4-v11-5-4f55c49de35a@kernel.org>
References: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
 <20261218-dhchap-keyring-v4-v11-5-4f55c49de35a@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 13:25:52 +0000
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
- [Medium] nvme-auth: missing outer serialization in dhchap secret sysfs
  stores
--

commit 4cbef95a7358efccc52db48533a18a01c15c67d8
Author: Hannes Reinecke <hare@kernel.org>

nvme-auth: wait for authentication to finish when changing keys

This commit moves nvme_auth_stop() after key validation in
dhchap_secret_store() and dhchap_ctrl_secret_store(), and adds
flush_work(&ctrl->dhchap_auth_work) after queuing re-authentication so
the sysfs store waits for authentication to complete.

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
Can moving nvme_auth_stop() after kfree_sensitive(opts->dhchap_secret)
cause a use-after-free or double free of opts->dhchap_secret?

nvme_auth_stop() calls cancel_work_sync(&ctrl->dhchap_auth_work), which
blocks until active authentication finishes across all queues.  Because
nothing locks opts->dhchap_secret across sysfs callbacks, the freed
pointer stays exposed during that wait:

CPU0                              CPU1
dhchap_secret_store()
  kfree_sensitive(opts->dhchap_secret)
  nvme_auth_stop(ctrl)
    cancel_work_sync(...)
                                  dhchap_secret_show()
                                    sysfs_emit(..., opts->dhchap_secret)
                                      <-- use-after-free
  opts->dhchap_secret =3D dhchap_secret

A concurrent writer in dhchap_secret_store() similarly reads the freed
string in strcmp() and passes the same pointer to kfree_sensitive() a
second time, causing a double free.  dhchap_ctrl_secret_store() has the
same regression for opts->dhchap_ctrl_secret.

Calling nvme_auth_stop(ctrl) before freeing the old secret avoids
widening this window, and synchronizing pointer replacement with readers
avoids the race.

Later patches in the series (commit "nvme-auth: switch to use 'struct
key'" and commit "nvme: parse dhchap keys during option parsing") remove
these option string frees, but this commit breaks bisectability and
carries a Fixes tag for standalone stable backports.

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
> =20
>  	return count;
>  }

[Severity: Medium]
Without an outer lock spanning nvme_auth_stop(), the key swap,
queue_work(), and flush_work(), can flush_work(&ctrl->dhchap_auth_work)
return before authentication runs?

kernfs only serializes writes per open file descriptor, so concurrent
writes to dhchap_secret and dhchap_ctrl_secret can interleave:

CPU0                              CPU1
dhchap_secret_store()
  ctrl->host_key =3D key1
  queue_work(nvme_wq, &ctrl->dhchap_auth_work)
                                  dhchap_ctrl_secret_store()
                                    nvme_auth_stop(ctrl)
                                      cancel_work_sync(...)
  flush_work(&ctrl->dhchap_auth_work)  <-- returns without running

Because cancel_work_sync() cancels CPU0's pending work before it starts,
CPU0 returns to userspace before authentication runs on any queue.

Concurrent sysfs stores, or __nvme_complete_rq() queuing
ctrl->dhchap_auth_work after nvme_auth_stop(), can also swap keys
mid-handshake because ctrl->dhchap_auth_mutex is dropped between steps
in nvme_queue_auth_work(), causing authentication failures.

Direct callers of nvme_auth_negotiate() (nvmf_connect_admin_queue(),
nvmf_connect_io_queue(), and tls_configured_key_store()) also bypass
ctrl->dhchap_auth_work, so nvme_auth_stop() does not wait for them, and
nvme_ctrl_auth_work() exits early during reconnect.

Finally, nvme_auth_set_dhchap_reply_data() and nvme_auth_negotiate()
read ctrl->ctrl_key and ctrl->host_key without ctrl->dhchap_auth_mutex.
dhchap_ctrl_secret_store() has the same serialization gaps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dhchap-key=
ring-v4-v11-0-4f55c49de35a@kernel.org?part=3D5

