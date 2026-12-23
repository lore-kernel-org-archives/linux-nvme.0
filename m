Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFEF4606A33A
	for <linux-nvme@archiver.kernel.org>; Wed, 23 Dec 2026 08:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s30+Hf/k;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eDvg8TVx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kuBR6+/bczn6YqqOfLLL1XQZaAXo/5wcSZh3hcz6J0k=; b=s30+Hf/k4t7TEg
	6qsfW0gSRcqtU8EVV9gWTwtEouEIVYvZMrzpEm+6PuzW7j24EoGHZTLJyEPp0BIkgfzFvNwY6uplS
	NqEfiMx/gt2+ynqmnXDg1hG4aG48JT2gppV1Z4g4PAN+pKlkW24a4uCj7Os/eigr1qbN1L/JvEl75
	zgjm5BSP758Z/8wtmk0XhA8+xh1T48LCULsUdP8sFWMMegMyDubcOisl/cOkyRjeUAwoVSc2cV4l1
	e7mRIP0u13aSwxpi9gu9t/ba2E8Lo9hw/+TgEebNHRejeEZUOiDSWSCk1luPXdrFlDOspHBpERxyC
	UDy6cHRuEpNpCc2X5jxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgI5u-0000000CqUL-3eUO;
	Wed, 23 Dec 2026 08:53:10 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgI5t-0000000CqU5-2tVC
	for linux-nvme@lists.infradead.org;
	Wed, 23 Dec 2026 08:53:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 72BEE40BBB;
	Wed, 23 Dec 2026 08:53:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 428391F000D9;
	Wed, 23 Dec 2026 08:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798015989;
	bh=kuBR6+/bczn6YqqOfLLL1XQZaAXo/5wcSZh3hcz6J0k=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=eDvg8TVxWkfvckX5PFDypLJxIR5HUEvetXH6+/hVHA7UdS53rWC/RpIcKQ1aoRmoU
	 3wKjzfoyzj10SJxSZ3u7BLFdhyMo/kvNoZKpy9umre2c9IY4dSdvWB2j2saraSGiR5
	 BDEgCqG2fDlpcbDqJPANjkbDa0PQLTbC6gbYafiUOMwLtcI/TiDU7AqrT/WFEk6KlT
	 z1N5/db592tYL9MztIuMECBNbWiU69MlJT11nWBkOzgqMibmzWNPA1EwEPmdKd91xB
	 1Q+Zke5iI22rLA4Bqp/dj5HSU0HTSoz2hctwUHf9JBllgSqW5g077TYtNvYPil/P+C
	 BA+7/3Tgu43dg==
Message-ID: <sashiko-outbox-285830@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvmet: compare the full name when rejecting a duplicate
 discovery NQN
To: shao.mingyin@zte.com.cn, linux-nvme@lists.infradead.org
In-Reply-To: <20261223164257850FhrlfCb2VnEF7xYHWfQuv@zte.com.cn>
References: <20261223164257850FhrlfCb2VnEF7xYHWfQuv@zte.com.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 08:53:08 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nvmet: duplicate check compares untruncated
  config_item_name() not subsysnqn
- [Low] nvmet: nvmet_root_discovery_nqn_store() can use strcmp() with
  new_nqn
--

commit c6baf14c0c0686d5ec84c666fbb155206154ee28
Author: Shao Mingyin <shao.mingyin@zte.com.cn>

nvmet: compare the full name when rejecting a duplicate discovery NQN

This commit updates nvmet_root_discovery_nqn_store() to check that the
length of each existing subsystem's configfs name matches the written
discovery NQN length before rejecting it as a duplicate.

> diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configf=
s.c
> index a276d0b849c71..474f260d48a3e 100644
> --- a/drivers/nvme/target/configfs.c
> +++ b/drivers/nvme/target/configfs.c
> @@ -2486,9 +2486,10 @@ static ssize_t nvmet_root_discovery_nqn_store(stru=
ct config_item *item,
>  	list_for_each(entry, &nvmet_subsystems_group.cg_children) {
>  		struct config_item *item =3D
>  			container_of(entry, struct config_item, ci_entry);
> +		const char *name =3D config_item_name(item);
> =20
> -		if (!strncmp(config_item_name(item), page, len)) {
> -			pr_err("duplicate NQN %s\n", config_item_name(item));
> +		if (strlen(name) =3D=3D len && !strncmp(name, page, len)) {

[Severity: Medium]
Can comparing against config_item_name(item) now miss duplicates when an
existing subsystem's configfs name exceeds NVMF_NQN_SIZE (223 bytes)?

nvmet_subsys_make() keeps the full name (up to 255 bytes) in
config_item_name(item), whereas nvmet_subsys_alloc() truncates
subsys->subsysnqn to NVMF_NQN_SIZE.  Writing that 223-byte prefix to
discovery_nqn now passes because strlen(name) !=3D len.

Because nvmet_find_get_subsys() matches nvmet_disc_subsys->subsysnqn
before port->subsystems over NVMF_NQN_SIZE bytes, connections for that
NVM subsystem will be routed to the discovery subsystem instead.

Similarly, nvmet_root_discovery_nqn_store() allows len up to
NVMF_NQN_FIELD_LEN - 1, so a 224-to-255-byte discovery_nqn with the same
223-byte prefix also shadows an existing subsystem.  Comparing against
to_subsys(item)->subsysnqn and enforcing NVMF_NQN_SIZE fixes both.

[Severity: Low]
Could this use !strcmp(name, new_nqn) instead of checking strlen(name)
and calling strncmp()?  new_nqn is already a NUL-terminated copy of the
first len bytes of page, so strcmp() avoids scanning name twice and
compares directly against the string being stored.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223164257850Fh=
rlfCb2VnEF7xYHWfQuv@zte.com.cn?part=3D1

