Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9544606A320
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 08:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UkPZNEbl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4HLX0YJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+hoWg7yiqGM3CfTmz+Jo74Q6VdII3MIoAetZxNo5gf0=; b=UkPZNEblkRTCsm
	XyQNo67RE78n7ta7c72aGt+B9/hFP3QNxBx56XfBTTBQeILlHP0/g7oh5HJVvWLIpzjLYZdZydCeZ
	sOnnGF+ZKPLqb91AkCs/OTlk7fVoGOjksaFs97fAHPtekPdYumkiGeYmMBM32DtywnPvczfocGUQl
	WZ729Z/4GLMBMKKJ21Bc3y1eabspwSWbZIeuNznpBF+zGEvVMjzkwdQ4OfUw2KiE+pl7cw1E5hR6M
	m9NGL1YflvIJFWMODdpmUFA5DR5FZPXzV4q1/KJuYLZwUqd9wGCW4PDhVrORVYx9ZgKbAImAmuW+q
	cVBGvWx2AAOfLhGACIrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkp2-0000000D1yB-3ARI;
	Wed, 16 Dec 2026 08:57:16 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkp0-0000000D1xo-1S1f
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 08:57:15 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso314971066b.3
        for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 00:57:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797411432; cv=none;
        d=google.com; s=arc-20260327;
        b=YrfLb60HE8pL4tINMSiIw9FKHCgEuKwU1+0KRW+rEsrBOu4pbI1cq3Cy/V2R+4EdjP
         eBC+gclo4fbvMMOPmDHjsU3Beo38Kt8qfrB9NMIMxlTIpqTbTStwQIl2W0Kzc818w7tu
         B4ppzB02SKXMzVMs81wgv2nbc6rDnOsXEFqlGFsR1cEXlk95/fSNfU5WyqvTZespgBGg
         XGAtKxaUxvbsWgaYOVNLQuy3Kfl80l7it3AWtfWiTKY/nnenHqZ0+N9q1vrUio3ih3Xv
         7+cNHbnCcmgJAi9wLwQhq6s95/++PIP1mZ4vaTRrn/wIdvhur4Y8yz32bFArhc3z0C2D
         wG/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+hoWg7yiqGM3CfTmz+Jo74Q6VdII3MIoAetZxNo5gf0=;
        fh=K2QDCOmiRVVcm7yhqgJK5Ls63athBv3lj+HtR8GjhTM=;
        b=eRhAnm+5PXb60tci6OEQACmJaW2zdnumWUzQiMLB6OjrQTy6GMKF7FqCxpk8ysqRe2
         17Mtd5HIA8XIkdOY3brysRgOeF2efQCZ/8kb8ZLBf87W9bmbNj38tFc1py6weiAwnOz1
         EJ1QK50nuPjsELsOuTj1KMaAe+bAo0zQmtWuDnwUrLY6JfMA3aW7sfiB+ZAY71T+ziRr
         W+TQb8dFLpjs72wfosG9vjU905x/lYD7gjmlYhgyAynO4YpVZzwp/XF8+sqf/YnKbWrG
         i4I50nG/LLJ5ErEWN32z7JsVkwu4tCfo/hlhtuE9wqRyuRG8KZHd9+0uHGrx6nOyuHHm
         kLmg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411432; x=1798016232; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+hoWg7yiqGM3CfTmz+Jo74Q6VdII3MIoAetZxNo5gf0=;
        b=Y4HLX0YJ27HF7F4fw4T67+7prkQRju3wShAWozhPA8WuyV3mIWvLRDOoPzr7cOBDqS
         /7HNbaYqsb+iZ+MNsbGgnfX8DKCIB3JqwyAIB+6gUUfJDR47mVvZtOMYJPWVJm1eoiLj
         O7nHzJI84L8vD0MR2TZIJnh0rnUT2hJbU88bHIBuIMHLmb8AdXSjd7diFQSsfDLJhOS3
         o/SvBfubbY0Iqx2GrBcmRb0iou5yvMakWtUEcxnZIHn5A1PB1TkEyhsNWJJ+22dpcDPy
         YbN0QkO/8mQGHyUbqDf+CmCuuSQcE9JL5HQAhkIXMjHZtUkx3rqO8H0xgv5BKIAC4Ztb
         WeQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411432; x=1798016232;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+hoWg7yiqGM3CfTmz+Jo74Q6VdII3MIoAetZxNo5gf0=;
        b=z+T4I1Gzzldw304Ep35M1h2a82CJbHIS+sQi2IgR2qqP/5cJNvYOXYuxKsS/J1gWEn
         3i4y78/nwZtqsO1f0+m+p5uZAkJwGozpkuBEjrcGakPOlx83ZNxR2Scn7gfA0z5u1D4P
         qqT8uV8VYnZjSYFqCq3vUkpmPvfKZpEgJtsXDEPCU/Dy4d8NXP8Savnbo7i8k98U2LcM
         OKpKjTg1VkMj8Ik3hVhKT11pMGVtq4Cdc4zoMz1dT+c0Vqp1u2DW5BcA0ONUzO9Afw6x
         Aeee5EdbIVwwYtLAgVZ1sh01US22RhMjlckFujCqI97mU+W5l/3shOOkiNVfrEHkA0wJ
         ELIA==
X-Forwarded-Encrypted: i=1; AL+hErGpUcno/RwhEjyVbJkRuI3/k63llxZCzbAKum8X/VoUWxgOJmigD0IKxbflm6TF93TLPH3FICwnJ3fC@lists.infradead.org
X-Gm-Message-State: AB4q+uG2PGAoeVs79lMWfShPLVwvBqKdPhm5jQiHNJ7rFlTUH5nwxfVR
	pDtN1V3ug8n1xmerJ7s7QxtzBeT2tTIctzPVga3l/I/VpQiTpgXDiamAjOwkSKwWtEx0j7EUTG3
	8iXVcp9Z3ktNCDWBusUCzo/ZYVB2iD/o=
X-Gm-Gg: AZFdTZe98HDhVx+oczMG1RTqr5AJ4a4Rocj3n6+dBW433zYO0NHe3yLjorJbiRoQFvy
	YxaA5mysZ6TPVFTa/uFGBNOWJZ4LjIf1t3y46dzmX+Dh+vRff5mbA1KZev67uk9He0MsoSP+cDj
	NsJR5m6ikDr0sJHUQJfNC97jh4FN4f+QmpAnTRg8U6ZIiqaH/r4Gkc4CtWZh8pyUvYlxOHEdPQJ
	nb4OUMJz1jRMcnnl5gRb+JVD68oQuxhAiQvSUEsQm2wW1lwGEX8LtEq0z1bdY6DS5AAWtV/d1L/
	ipFYI7SKRElbDnZmrhrEnEsdLjMLyESlaWpgWNJTxmKzL/ngPMoqywwsuKe3+eHdmwARqBC8Tq8
	b0GK/c/eiUuRU0vhh0Yzk9twVN0kjyBnuXiGJ7/a43s/A4hdGpl0Cr4YY48U=
X-Received: by 2002:a17:906:7952:b0:c55:71c3:b7a5 with SMTP id
 a640c23a62f3a-c567517cb8fmr115250266b.32.1797411431533; Wed, 16 Dec 2026
 00:57:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-nvme-hbs-passthru-v1-1-31c798fbf08e@micron.com>
In-Reply-To: <20261215-nvme-hbs-passthru-v1-1-31c798fbf08e@micron.com>
From: K <coshi036@gmail.com>
Date: Wed, 16 Dec 2026 03:57:00 -0500
X-Gm-Features: Aa3M54pYtUGcWJY102HTrv08YSMLHfrMlkHneL9Bni5MsdgaPmjEWJW7hUgeZzc
Message-ID: <CACd_6n3UYYbXSuYk6u_xU5StK7JcbY5LWgTYTFrYjkxVeZJ2CA@mail.gmail.com>
Subject: Re: [PATCH] nvme: allow Host Behavior Support Set Features
 passthrough again
To: bbusacker@micron.com
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, 
	Sagi Grimberg <sagi@grimberg.me>, Weidong Zhu <weizhu@fiu.edu>, Sungwoo Kim <iam@sung-woo.kim>, 
	Dave Tian <daveti@purdue.edu>, linux-nvme@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_005714_423751_C3278713 
X-CRM114-Status: GOOD (  31.07  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 04:19:34PM -0700, Brandon Busacker wrote:
> The Set HBS column is from a direct "nvme set-feature". nvme-cli 2.13
> "telemetry-log -d 4" exits 0 on all four kernels, because it ignores a
> failed ETDAS set.

Thanks for your work, I checked nvme-cli v2.13 and could not find any
ETDAS code in
telemetry-log (get_telemetry_log() in nvme.c), so I was wondering
where "it ignores a failed ETDAS set" comes from?

Thanks,
Chao

On Tue, Dec 15, 2026 at 6:19=E2=80=AFPM Brandon Busacker via B4 Relay
<devnull+bbusacker.micron.com@kernel.org> wrote:
>
> From: Brandon Busacker <bbusacker@micron.com>
>
> Commit 1161be71d1ec ("nvme: reject passthrough of driver-managed Set
> Features") rejects admin passthrough of Set Features for Host Behavior
> Support (FID 16h) unconditionally, before the CAP_SYS_ADMIN check, so
> even root now gets -EACCES.
>
> That breaks existing userspace. The Extended Telemetry Data Area 4
> Supported (ETDAS) field lives in the Host Behavior Support data
> structure, and a host must set it before a controller will report
> Telemetry Data Area 4. libnvme's libnvme_set_etdas() and
> libnvme_clear_etdas() do a Get Features, flip only the ETDAS byte and
> issue Set Features, and nvme-cli uses them to bracket Data Area 4
> retrieval in "nvme telemetry-log --data-area=3D4" and in the ocp,
> samsung and sandisk plugins. Since that commit the Set Features
> fails with -EACCES even as root: nvme-cli 3.x then aborts Data Area 4
> retrieval with "Failed to set ETDAS bit", and nvme-cli 2.x ignores the
> error and reads the log without ETDAS set.
>
> The driver does not track ETDAS, and nothing in the driver depends on
> it. The fields the driver does set in this feature, ACRE and LBAFEE,
> are written again by nvme_configure_host_options() on every controller
> init and reset, and libnvme preserves them via read-modify-write. A
> privileged user who clears them deliberately is in no different a
> position than with the other state-changing admin commands that
> CAP_SYS_ADMIN already permits.
>
> Drop NVME_FEAT_HOST_BEHAVIOR from the reject list so that it goes back
> to the CAP_SYS_ADMIN check, and note why in the comment. The other
> features that commit rejects (KATO on non-fabrics, Host Memory
> Buffer, Number of Queues, APST) are unchanged.
>
> Tested in QEMU 8.2.2 (emulated nvme controller, which implements Host
> Behavior Support and sets CTRATT.ELBAS) by running, as root, the same
> Get/modify/Set sequence libnvme uses:
>
>                                   base           patched
>   Set HBS etdas=3D1                 -EACCES        ok, Get: etdas=3D1 lba=
fee=3D1
>   Set HBS etdas=3D0                 -EACCES        ok, Get: etdas=3D0 lba=
fee=3D1
>   Set APST (still rejected)       -EACCES        -EACCES
>   etdas=3D1, then NVME_IOCTL_RESET  n/a            Get: etdas=3D0 lbafee=
=3D1
>
> Also tested on hardware: a Micron 7500 PRO (MTFDKCC3T8TGP, LPA bit 6
> set) passed through to an Amazon Linux 2023 guest. As root, with
> "nvme set-feature -f 0x16" and "nvme telemetry-log -d 4" (nvme-cli
> 2.13):
>
>   AL2023 kernel 6.1.190 (no backport)     Set HBS ok, DA4 pulled
>   AL2023 kernel6.12 6.12.114              Set HBS -EACCES
>   amazon-6.12.y 6.12.116 built as-is      Set HBS -EACCES
>   same tree + this patch                  Set HBS ok, Get: etdas=3D1,
>                                           restore ok, DA4 pulled
>
> The Set HBS column is from a direct "nvme set-feature". nvme-cli 2.13
> "telemetry-log -d 4" exits 0 on all four kernels, because it ignores a
> failed ETDAS set.
>
> This patch, its changelog and the tests were drafted with an AI
> coding assistant (Claude Opus 5.5) and reviewed by the submitter.
>
> Fixes: 1161be71d1ec ("nvme: reject passthrough of driver-managed Set Feat=
ures")
> Cc: stable@vger.kernel.org
> Cc: Chao Shi <coshi036@gmail.com>
> Signed-off-by: Brandon Busacker <bbusacker@micron.com>
> ---
> Found while helping a customer pull Telemetry Data Area 4 on an Amazon
> Linux 2023 kernel6.12 host: nvme-cli 3.x fails with "Failed to set
> ETDAS bit" on kernels carrying 1161be71d1ec (stable 6.6.157+,
> 6.12.110+, 6.18.52+, 7.2.6+, mainline 7.3+). Test details are in the
> changelog. The hunk applies unchanged to linux-next 20261215 and to
> amazon-6.12.y.
> ---
>  drivers/nvme/host/ioctl.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/nvme/host/ioctl.c b/drivers/nvme/host/ioctl.c
> index a87c9ca9d..022e7947e 100644
> --- a/drivers/nvme/host/ioctl.c
> +++ b/drivers/nvme/host/ioctl.c
> @@ -41,13 +41,17 @@ static bool nvme_admin_cmd_allowed(struct nvme_ctrl *=
ctrl,
>                  * userspace leaves it unable to react correctly. Keep Al=
ive is
>                  * only armed for fabrics - on other transports it has no
>                  * reserved tag and harms idle power states.
> +                *
> +                * Host Behavior Support is intentionally not rejected: u=
serspace
> +                * toggles its ETDAS field around Telemetry Data Area 4 r=
etrieval,
> +                * which the driver does not manage. The fields the drive=
r does
> +                * set (ACRE, LBAFEE) are written again on every controll=
er init.
>                  */
>                 switch (le32_to_cpu(c->features.fid) & 0xff) {
>                 case NVME_FEAT_KATO:
>                         if (ctrl->ops->flags & NVME_F_FABRICS)
>                                 break;
>                         fallthrough;
> -               case NVME_FEAT_HOST_BEHAVIOR:
>                 case NVME_FEAT_HOST_MEM_BUF:
>                 case NVME_FEAT_NUM_QUEUES:
>                 case NVME_FEAT_AUTO_PST:
>
> ---
> base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
> change-id: 20261215-nvme-hbs-passthru-5591415218de
>
> Best regards,
> --
> Brandon Busacker <bbusacker@micron.com>
>
>

