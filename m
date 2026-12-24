Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7145E606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vekzkK0A;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZJqsmOz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wzC5msEUGbbgdfUlpzY9cv1QhhIgrjbwG45KFSZvd7c=; b=vekzkK0AoITCfB
	Z7yT6uUO3OBhAoW1tvqfOnHGU0FbMj3QKpl4IvH12VPkplwsFwWPkr3vWfeXYDMsuv/A88XAabmUn
	N3ZG81hhXYQ1pXj+UEg4Wu4oz4dMAIppr4v5QwBXXbku6cNsFOtIqMNb1vEniW1IOh83VSbD5Z/ni
	Ofd60fovanaiX9hcQGniQZ07IAjWTrFGYg1GyYYNX1vRmKmvoPAtYEb4CAkeqEhTYJgtj2joiPr+y
	xsnY8l7iNr3utj3gib+ceyr+mXoqrVelITrVEfMCX2Ceq9OxHjCqhDKMn4itGB4xUmK2lwSAo9wwx
	pSGhOZ7cPfHfdiQzXAzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaZF-0000000ETZT-0Xyb;
	Thu, 24 Dec 2026 04:36:41 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaZB-0000000ETYx-0Kv0
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:36:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7A0D86062C;
	Thu, 24 Dec 2026 04:36:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EFB11F000D9;
	Thu, 24 Dec 2026 04:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798086996;
	bh=wzC5msEUGbbgdfUlpzY9cv1QhhIgrjbwG45KFSZvd7c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GZJqsmOzNJ5ZuGIakbhAyRQIf7IbCT2HyghLDuyjYd1uXoi4Mlp+WizPdT8N6bW0q
	 KmHP6/2qGR9Qr27FdoG99AL92t59maaRFTNvGu7S9Ut2HPfNyouCl9nn0tY/Tk8O4V
	 R7PQOOksUD38DgKR43ILMIMpz5u9byxhRvDDwu0jujFXWRxxRoJTtllG3fP54pR/f4
	 6qEKFxevixMkQHu6fhyDRdZVcA1B84t4IX9kkWd6UkVVbMknH2ifm9e66TddcImh4u
	 xqdH9oNYH1t3UwaN5AuVrIn2mvInlUJ72JIx0Azd4SklhPQ5ZBWtqDoC1ztqnITJWZ
	 hq9F11Oog1bqg==
Message-ID: <sashiko-outbox-286867@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 16/17] nvmet: Add support for CQT to nvme target
To: "Mohamed Khalfella" <mkhalfella@purestorage.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261224041350.4091690-17-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-17-mkhalfella@purestorage.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 04:36:35 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] nvmet: NULL dereference of delete_ctrl() in
  nvmet_subsys_attr_cqt_store()
- [Medium] nvmet: sscanf() in nvmet_subsys_attr_cqt_store() wraps u16
  and allows garbage
- [Medium] nvmet: race between nvmet_alloc_ctrl() and
  nvmet_install_queue() misses cqt
- [Low] nvmet: data race on subsys->cqt in nvmet_subsys_attr_cqt_show()
- [Low] nvmet: nvmet_subsys_attr_cqt_store() duplicates
  nvmet_subsys_del_ctrls()
- [Low] nvmet: missing configfs ABI documentation for attr_cqt
- [Low] nvmet: sparse endianness mismatch in
  nvmet_passthru_override_id_ctrl()
--

commit f512deeea60247fbafed0ec025dcd2f10fd431e4
Author: Mohamed Khalfella <mkhalfella@purestorage.com>

nvmet: Add support for CQT to nvme target

This commit adds Command Quiesce Time (CQT) support to the NVMe target by
exposing a subsystem configfs attribute attr_cqt, copying it into new
controllers for Identify Controller responses, and disconnecting existing
controllers when attr_cqt changes.

> diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configf=
s.c
> index c60d6c8949d27..8a601858b3ab9 100644
> --- a/drivers/nvme/target/configfs.c
> +++ b/drivers/nvme/target/configfs.c
> @@ -1817,6 +1817,41 @@ static ssize_t nvmet_subsys_attr_pi_enable_store(s=
truct config_item *item,
>  CONFIGFS_ATTR(nvmet_subsys_, attr_pi_enable);
>  #endif
> =20
> +static ssize_t nvmet_subsys_attr_cqt_show(struct config_item *item,
> +					  char *page)
> +{
> +	return snprintf(page, PAGE_SIZE, "%u\n", to_subsys(item)->cqt);
> +}

[Severity: Low]
Can this plain read of subsys->cqt race with the plain store in
nvmet_subsys_attr_cqt_store()?  Configfs allows concurrent reads and
writes on separate open descriptors, so this triggers a KCSAN data race
without READ_ONCE()/WRITE_ONCE() or locking.

> +static ssize_t nvmet_subsys_attr_cqt_store(struct config_item *item,
> +					   const char *page, size_t cnt)
> +{
> +	struct nvmet_subsys *subsys =3D to_subsys(item);
> +	struct nvmet_ctrl *ctrl;
> +	u16 cqt;
> +
> +	if (nvmet_is_disc_subsys(subsys))
> +		return -EINVAL;
> +
> +	if (sscanf(page, "%hu\n", &cqt) !=3D 1)
> +		return -EINVAL;

[Severity: Medium]
Can sscanf() with "%hu\n" silently wrap values above U16_MAX and ignore
trailing characters?  Writing 65536 becomes 0 (disabling CQT), and inputs
like "100ms" are accepted as 100.  Using kstrtou16(), as in
nvmet_subsys_attr_vendor_id_store(), validates both range and syntax.

> +	down_write(&nvmet_config_sem);
> +	mutex_lock(&subsys->lock);
> +	if (subsys->cqt =3D=3D cqt)
> +		goto out;
> +
> +	subsys->cqt =3D cqt;
> +	/* Force reconnect */
> +	list_for_each_entry(ctrl, &subsys->ctrls, subsys_entry)
> +		ctrl->ops->delete_ctrl(ctrl);
> +out:
> +	mutex_unlock(&subsys->lock);
> +	up_write(&nvmet_config_sem);
> +	return cnt;
> +}

[Severity: High]
Can ctrl->ops->delete_ctrl(ctrl) trigger a NULL pointer dereference when a
PCI EPF controller is attached to the subsystem?

nvmet_pci_epf_fabrics_ops in drivers/nvme/target/pci-epf.c does not set
.delete_ctrl, yet nvmet_pci_epf_create_ctrl() adds the controller to
subsys->ctrls via nvmet_alloc_ctrl().

Merely skipping a NULL delete_ctrl would also leave attached PCI EPF
controllers reporting a stale ctrl->cqt, since ctrl->cqt is only copied in
nvmet_alloc_ctrl().

[Severity: Medium]
Can a concurrent Admin Connect miss the delete_ctrl() disconnect and keep a
stale ctrl->cqt?

CPU0                                CPU1
nvmet_execute_admin_connect()
  nvmet_alloc_ctrl()
    ctrl->cqt =3D subsys->cqt
    list_add_tail(&ctrl->subsys_entry, ...)
    mutex_unlock(&subsys->lock)
    up_read(&nvmet_config_sem)
                                    nvmet_subsys_attr_cqt_store()
                                      subsys->cqt =3D cqt
                                      ctrl->ops->delete_ctrl(ctrl)
                                        queue->nvme_sq.ctrl =3D=3D ctrl (fa=
lse)
  nvmet_install_queue()
    cmpxchg(&req->sq->ctrl, NULL, ctrl)  <-- survives with stale ctrl->cqt

Because nvmet_alloc_ctrl() drops subsys->lock and nvmet_config_sem before
nvmet_install_queue() sets req->sq->ctrl, transport delete_ctrl() callbacks
(such as nvmet_tcp_delete_ctrl()) do not find the in-flight controller.
The controller then finishes connecting and reports the old CQT value.

[Severity: Low]
Could this reuse nvmet_subsys_del_ctrls(subsys) instead of open-coding the
subsys->ctrls loop?  nvmet_config_sem is already held for write here, which
excludes nvmet_alloc_ctrl(), so calling nvmet_subsys_del_ctrls() avoids
duplicating the controller teardown loop.

[ ... ]

> @@ -1859,6 +1894,7 @@ static struct configfs_attribute *nvmet_subsys_attr=
s[] =3D {
>  	&nvmet_subsys_attr_attr_vendor_id,
>  	&nvmet_subsys_attr_attr_subsys_vendor_id,
>  	&nvmet_subsys_attr_attr_model,
> +	&nvmet_subsys_attr_attr_cqt,
>  	&nvmet_subsys_attr_attr_qid_max,
>  	&nvmet_subsys_attr_attr_ieee_oui,
>  	&nvmet_subsys_attr_attr_firmware,

[Severity: Low]
Should /config/nvmet/subsystems/NAME/attr_cqt be documented in
Documentation/ABI/stable/configfs-nvmet alongside the other subsystem
attributes (including its millisecond units, default value, and controller
disconnect behavior)?

[ ... ]

> diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthr=
u.c
> index 9f5d0e7284122..cfc5a4fc6ac60 100644
> --- a/drivers/nvme/target/passthru.c
> +++ b/drivers/nvme/target/passthru.c
> @@ -106,7 +106,7 @@ static u16 nvmet_passthru_override_id_ctrl(struct nvm=
et_req *req)
>  		goto out_free;
> =20
>  	id->cntlid =3D cpu_to_le16(ctrl->cntlid);
> -	id->cirn =3D id->ciu =3D id->ccrl =3D 0;
> +	id->cirn =3D id->ciu =3D id->ccrl =3D id->cqt =3D 0;
>  	id->ver =3D cpu_to_le32(ctrl->subsys->ver);

[Severity: Low]
Does chaining this assignment across __le16 (cqt), __u8 (ccrl, ciu), and
__le64 (cirn) trigger sparse type mismatch warnings under make C=3D1?
Evaluating (id->cqt =3D 0) yields restricted __le16, which is then assigned
to __u8 id->ccrl; zeroing each field separately avoids the sparse warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224041350.4091=
690-1-mkhalfella@purestorage.com?part=3D16

