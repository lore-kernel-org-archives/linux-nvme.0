Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 223F2606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 13:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Udlp/sQ2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbgclIDC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OS8ijnjiIkgQ2os9LxoaJZ33330BPyRxKustR7Sbc+4=; b=Udlp/sQ2FnLx8W
	D5wBDMUwV0G7tOw9v6RTh3WOR9cUML3gjeLJtbKmtDPs4o3wkExvYd8O66DcSINYSRyn8YMsRIdm9
	/hsgrhQVsw0ENzne2EUOA9Z6GBrIqrWxWL6ZEo7G9f/eUyt8YmOtcG1x1dvE6YIEjRQeK1uK2pe6u
	iSpo74F/EsceGKiFXg2VAWqPJvSFN2xJMOO69ay8R8oQwcqg7oDVfYmFPMQcn+jKyfwov5O3qxVKn
	16d8fQI6OLtSaAOcC1wHon8LMvDE4iyQSzdMqXI5oKjLCQMhI3lIyv9TgyE+ZZVvnjgOtvZtzhg3h
	Eey9JiD60wGuyf1XjL4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjBM-0000000FE3k-0XBx;
	Thu, 24 Dec 2026 13:48:36 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjBK-0000000FE3d-275b
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 13:48:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9ED6461244;
	Thu, 24 Dec 2026 13:48:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4454F1F000DA;
	Thu, 24 Dec 2026 13:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798120113;
	bh=OS8ijnjiIkgQ2os9LxoaJZ33330BPyRxKustR7Sbc+4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=lbgclIDCdvlIok0BAYff06/290uhSO9PLH/nJSAPHAIjZBGb4Xf2yFSlvIpdPWeiJ
	 7jC588uqGpwYppNNdjDhcdZDJX2g3HKzS1BliEkKHFA1AcasydcFhLuG9mJYejYXE0
	 QtkYmdVJqkvv0A3fS4V+gelCf6eEZRgwQ0Cxy0naZ7CEWI8xvRZujX7ldl7FmeNsgf
	 IzbxBlDSbb2f9XzTWv3JzXKFnFALI8JemWS0Oe58V4CgS2uwBWYd2WGjlW2HsptGEd
	 6CBbGAQunHL8C5kJLwteCS80bpK1B44N99m1krgtAhtSc0em81dK0dIZabk/hRa6Bj
	 IfW41JJe3mGHg==
Message-ID: <sashiko-outbox-287391@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] nvmet: compare the full name when rejecting a
 duplicate discovery NQN
To: shao.mingyin@zte.com.cn, linux-nvme@lists.infradead.org
In-Reply-To: <202612242138164953SuiYPW1U1chMbOw0THL5@zte.com.cn>
References: <202612242138164953SuiYPW1U1chMbOw0THL5@zte.com.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 13:48:32 +0000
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
- [Medium] nvmet: 222 vs 223 byte NQN limit mismatch allows discovery
  log collision
--

commit 48ef3cf841f3812c0b274cf3f8dc0195df93b9a2
Author: Shao Mingyin <shao.mingyin@zte.com.cn>

nvmet: compare the full name when rejecting a duplicate discovery NQN

This commit limits discovery_nqn in nvmet_root_discovery_nqn_store() to
NVMF_NQN_SIZE - 1 bytes and compares it against each subsystem's stored
subsys->subsysnqn with strcmp() instead of using strncmp() on the
configfs item name.

> diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configf=
s.c
> index a276d0b849c71..86adb9f5e1479 100644
> --- a/drivers/nvme/target/configfs.c
> +++ b/drivers/nvme/target/configfs.c
> @@ -2475,7 +2475,7 @@ static ssize_t nvmet_root_discovery_nqn_store(struc=
t config_item *item,
>  	size_t len;
> =20
>  	len =3D strcspn(page, "\n");
> -	if (!len || len > NVMF_NQN_FIELD_LEN - 1)
> +	if (!len || len >=3D NVMF_NQN_SIZE)
>  		return -EINVAL;
> =20
>  	new_nqn =3D kstrndup(page, len, GFP_KERNEL);
> @@ -2486,9 +2486,10 @@ static ssize_t nvmet_root_discovery_nqn_store(stru=
ct config_item *item,
>  	list_for_each(entry, &nvmet_subsystems_group.cg_children) {
>  		struct config_item *item =3D
>  			container_of(entry, struct config_item, ci_entry);
> +		struct nvmet_subsys *subsys =3D to_subsys(item);
> =20
> -		if (!strncmp(config_item_name(item), page, len)) {
> -			pr_err("duplicate NQN %s\n", config_item_name(item));
> +		if (!strcmp(subsys->subsysnqn, new_nqn)) {
> +			pr_err("duplicate NQN %s\n", subsys->subsysnqn);
>  			up_write(&nvmet_config_sem);
>  			kfree(new_nqn);
>  			return -EINVAL;

[Severity: Medium]
Can the 1-byte limit mismatch between discovery_nqn and subsys->subsysnqn
allow a discovery log collision?

nvmet_root_discovery_nqn_store() caps discovery_nqn at NVMF_NQN_SIZE - 1
(222) bytes, while nvmet_subsys_make() enforces no length limit and
nvmet_subsys_alloc() copies up to NVMF_NQN_SIZE (223) bytes into
subsys->subsysnqn via kstrndup().

With exact strcmp(), writing the 222-byte prefix of a >=3D 223-byte
subsystem name to discovery_nqn now succeeds.  In the discovery log page,
nvmet_format_discovery_entry() calls strscpy(e->subnqn, subsys_nqn,
NVMF_NQN_SIZE), truncating subsys->subsysnqn to that same 222-byte prefix.

Both the discovery subsystem and the NVM subsystem are then advertised
with the same subnqn, and host connects to it route to nvmet_disc_subsys
in nvmet_find_get_subsys().  Should nvmet_subsys_make() also reject names
of length >=3D NVMF_NQN_SIZE?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/202612242138164953S=
uiYPW1U1chMbOw0THL5@zte.com.cn?part=3D1

