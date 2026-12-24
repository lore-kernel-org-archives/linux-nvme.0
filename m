Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF76606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F5Tkvk+N;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J26+Qzd/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BlkcJIG62SGB8eC4NuU/ZFuBFVFLAFRGRfoTPTGxANc=; b=F5Tkvk+NEasTCD
	QUViPyHP6D4FIYEw6mtkroy2T4V6RONkhl8DxowRExKYJb3D97sNfS2SMhueFoM8LwaksltBm787K
	u0v02s/VY7CEEeQCSl4DN1j7QvAg4+W+V+YhxlaoLCXAT04SiZ6SeVsrIOTEOZvbVJGeJHkLnzqub
	jNvvrnmufMGUPn40ejvrU9bEhtYVkK2vD21L+xDx57pqykEX28jAu9YRbnqDKRSTkpr5Sg8p0+6oT
	ej4R0LtnK8SmPxqTnwFrTTfsVl4WZBoYQ9xiHDRlUuTvIlMlHP6bpNKcjDgzajYSduDmiKx5joox0
	CZHysGCbZMmu46zFpv6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaMH-0000000ERCw-2k1f;
	Thu, 24 Dec 2026 04:23:17 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaMH-0000000ERCq-03yP
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:23:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D3CFB44041;
	Thu, 24 Dec 2026 04:23:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5C2A1F000DA;
	Thu, 24 Dec 2026 04:23:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798086195;
	bh=BlkcJIG62SGB8eC4NuU/ZFuBFVFLAFRGRfoTPTGxANc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J26+Qzd/pQPEUvD3UhHXW7PfUgjyruZ5VYXr385lDDEPGSqlYD8zmwWf1ovJ3Zqpj
	 U8ZTmGXhcFYVP3FHJ4SdnUNjVJupQcTgxHSaqN5ufI6d2JpauAPzKFA/lkE6nDnWK8
	 sH3mGuL+Yxvc00EbZ6H1SZRTXp9Xz/4e6WGVheXTyaRNzVMBWm/P+susqhhj8C1tlL
	 6qaE4GVdInt+Y6JFV+dhvEvR+JLKulcP6S+5JsGcX8hrPr8erI5iTL2WgYXOMqnh5p
	 5clg9mEuMjB5pUG2FQf3azb66l7XdZQrLCJzcylQwpljTrs3komd+FOU+/qt8+pMAw
	 y7iEq3ZZsVYWQ==
Message-ID: <sashiko-outbox-286854@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 02/17] nvmet/debugfs: Export controller CIU and CIRN
 via debugfs
To: "Mohamed Khalfella" <mkhalfella@purestorage.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261224041350.4091690-3-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-3-mkhalfella@purestorage.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 04:23:15 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] nvmet: passthru controllers expose non-zero CIU and CIRN in
  debugfs
- [Low] nvmet: unlocked debugfs reads of ctrl->ciu and ctrl->cirn race
  with start
- [Low] nvmet: unlocked reads of ctrl->ciu and ctrl->cirn in identify
  ctrl
--

commit ad463a8a8df52fd52bb67a9ed99de567017ef247
Author: Mohamed Khalfella <mkhalfella@purestorage.com>

nvmet/debugfs: Export controller CIU and CIRN via debugfs

This commit adds read-only ciu and cirn files under each controller's
debugfs directory to expose ctrl->ciu and ctrl->cirn.

> diff --git a/drivers/nvme/target/debugfs.c b/drivers/nvme/target/debugfs.c
> index e85fe1d4c9f8d..221fa81e124fe 100644
> --- a/drivers/nvme/target/debugfs.c
> +++ b/drivers/nvme/target/debugfs.c
> @@ -153,6 +153,24 @@ static int nvmet_ctrl_tls_concat_show(struct seq_fil=
e *m, void *p)
>  NVMET_DEBUGFS_ATTR(nvmet_ctrl_tls_concat);
>  #endif
> =20
> +static int nvmet_ctrl_instance_ciu_show(struct seq_file *m, void *p)
> +{
> +	struct nvmet_ctrl *ctrl =3D m->private;
> +
> +	seq_printf(m, "%02x\n", ctrl->ciu);
> +	return 0;
> +}
> +NVMET_DEBUGFS_ATTR(nvmet_ctrl_instance_ciu);
> +
> +static int nvmet_ctrl_instance_cirn_show(struct seq_file *m, void *p)
> +{
> +	struct nvmet_ctrl *ctrl =3D m->private;
> +
> +	seq_printf(m, "%016llx\n", ctrl->cirn);
> +	return 0;
> +}
> +NVMET_DEBUGFS_ATTR(nvmet_ctrl_instance_cirn);

[Severity: Low]
Can nvmet_ctrl_instance_ciu_show() and nvmet_ctrl_instance_cirn_show()
race with nvmet_start_ctrl() updating ctrl->ciu and ctrl->cirn?

nvmet_alloc_ctrl() publishes the debugfs files before the host enables
the controller.  When a CC.EN 0->1 transition runs nvmet_update_cc(),
nvmet_start_ctrl() overwrites ctrl->ciu and 64-bit ctrl->cirn under
ctrl->lock while the show callbacks read them unlocked:

CPU0                                CPU1
nvmet_ctrl_instance_cirn_show()     nvmet_update_cc()
                                      mutex_lock(&ctrl->lock)
                                      nvmet_start_ctrl()
                                        ctrl->ciu =3D ...
  seq_printf(..., ctrl->cirn)           ctrl->cirn =3D get_random_u64() ? :=
 1
    <-- data race / 64-bit tear       mutex_unlock(&ctrl->lock)

On 32-bit architectures, the unlocked 64-bit read of ctrl->cirn can tear
and return a value matching neither instance, breaking CCR correlation
and triggering KCSAN.  Holding ctrl->lock while reading ctrl->ciu and
ctrl->cirn in both show handlers would avoid this race.

[Severity: Low]
Does nvmet_execute_identify_ctrl() from commit "nvmet: Rapid Path Failure
Recovery set controller identify fields" have a similar unlocked read of
ctrl->ciu and ctrl->cirn?

drivers/nvme/target/admin-cmd.c:nvmet_execute_identify_ctrl() {
    ...
	if (!nvmet_is_disc_subsys(ctrl->subsys)) {
		id->ciu =3D ctrl->ciu;
		id->cirn =3D cpu_to_le64(ctrl->cirn);
		id->ccrl =3D NVMF_CCR_LIMIT;
	}
    ...
}

On transports that dispatch admin requests asynchronously (such as
nvme-loop queuing each request onto unbound nvmet_wq), an in-flight
Identify Controller command can run concurrently with a CC.EN 1->0->1
transition in nvmet_update_cc() -> nvmet_start_ctrl():

CPU0                                CPU1
nvmet_execute_identify_ctrl()       nvmet_update_cc()
  id->ciu =3D ctrl->ciu                 mutex_lock(&ctrl->lock)
                                      nvmet_start_ctrl()
                                        ctrl->ciu =3D ...
                                        ctrl->cirn =3D get_random_u64() ? :=
 1
  id->cirn =3D cpu_to_le64(ctrl->cirn)  mutex_unlock(&ctrl->lock)
    <-- mismatched (ciu, cirn)

This can return a (ciu, cirn) tuple mixing old and new instances (or a
torn 64-bit cirn on 32-bit architectures), causing later CCR commands
using that tuple to fail to match the target controller.  Acquiring
ctrl->lock while reading ctrl->ciu and ctrl->cirn would prevent this.

[ ... ]

> @@ -287,6 +305,10 @@ int nvmet_debugfs_ctrl_setup(struct nvmet_ctrl *ctrl)
>  	debugfs_create_file("tls_key", S_IRUSR, ctrl->debugfs_dir, ctrl,
>  			    &nvmet_ctrl_tls_key_fops);
>  #endif
> +	debugfs_create_file("ciu", S_IRUSR, ctrl->debugfs_dir, ctrl,
> +			    &nvmet_ctrl_instance_ciu_fops);
> +	debugfs_create_file("cirn", S_IRUSR, ctrl->debugfs_dir, ctrl,
> +			    &nvmet_ctrl_instance_cirn_fops);
>  	return 0;
>  }

[Severity: Low]
Should ciu and cirn be exposed with non-zero values for passthru
controllers?

nvmet_alloc_ctrl() and nvmet_start_ctrl() populate non-zero ctrl->ciu
and ctrl->cirn for any non-discovery subsystem, including passthru,
while nvmet_passthru_override_id_ctrl() zeroes id->ciu, id->cirn, and
id->ccrl in Identify Controller responses.

Reading ciu and cirn in debugfs for a passthru controller therefore
returns non-zero values that contradict what the host receives, breaking
host-to-target correlation.  Checking nvmet_is_passthru_subsys() before
creating these files (or when showing them) would keep them consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224041350.4091=
690-1-mkhalfella@purestorage.com?part=3D2

