Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49EBE606A330
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 11:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hd/t+jqO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cFDfjM8y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WxzQN5NEmVlcub3dFhpziZ2u9ZRZykYyV1EfbJQ5Dyc=; b=hd/t+jqO4R9yB8
	JEeyY6/uQSb1tAlS7a1hhNKgFj7u/x14EoWAHf5/fPzxOtLM6qmppu2OMgiEZuDZQpfdKxxlS5RwA
	otDZkdk10TJc7j16EmA6QFtZCR90wn4xeKeboYfMBwuViyAUWPcVga+K5R+XZa+mIegG38LbTsSkr
	oylWpYvGW67MkcbpWOhzDEKU4mL7n+BiTSnodM7E8wXJtpmIQ41N0Shocvj0KCcQC1f0+vgEJpAUD
	BQXnEuOGe21r/Ez+D8FkpIhCR4ceWY85Wc5lU0vwHz1vfTFp2bdVUmMInY9rT1XqnqtSWQVOnOoJQ
	9veYocXJL2jTVwxuA8LA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVOO-00000003qo2-0ODv;
	Tue, 29 Dec 2026 11:29:24 +0000
Received: from mail-qv1-xf31.google.com ([2607:f8b0:4864:20::f31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVOL-00000003qnh-2dNX
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 11:29:23 +0000
Received: by mail-qv1-xf31.google.com with SMTP id 6a1803df08f44-924848d319bso56283956d6.3
        for <linux-nvme@lists.infradead.org>; Tue, 29 Dec 2026 03:29:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798543760; cv=none;
        d=google.com; s=arc-20260327;
        b=ZVFyH975FmbHOHg3NyNo9jjN3r9WDpWmajw9Gd2HKFSIBMBUfggdBH/0hmGnVlRDln
         jgRPJr2fY+9v9tMLbPZjwhZ/EFqlFhrK7B+hRQqJWuVrIiJ6joJRjSGqpzcDlsYWWeoe
         lUnesC0Gllw5CexE8Uycm11X/R3345ZdJrql+JHJC19epvo5MxfIgMhR2HzG9QeQLcka
         5dpYLZVYgdz/zlBnyoCUGk/oPptjvTn6NiwzoJZSBgZhRFWhVKRxPqwOBdoSCiocjqDx
         gweY+jrQZPoxlhe89uca3OU+eEDU5EJIa/mHLI/2X1hI3LRzA3QrdWl+lSf3qIJXjLa8
         R/uA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WxzQN5NEmVlcub3dFhpziZ2u9ZRZykYyV1EfbJQ5Dyc=;
        fh=X1JhxaYjkbjgjoCSZoI2I3ZVv4DFxCGR4AlR/ahFtqQ=;
        b=F2xBq3LmzzY3F16MFSBRby60BsK4pcXluZqgDsLiwetBOkSE89AGcTPPk1KrSU7Zs9
         6GQqzUwUt46MiGdNHVTgEYBKiYTKwYRpR5Q2q9ZnU1sEOSlMECQd0hB8KhPp1KuGI1On
         0nltejL/1twsSbSi6PbK2g0CvcoF49ZS4+PV7BTFu1L4ZtT2tL/c+aPQEPmhsKydEp9s
         YH8M71LlAZSGlhyhyuyrLhfpgXo903IYpzrz51RrcTTGuR3LWoOPLw51iaLXFEo4/t3+
         FSHcxK1iO+61T/SoLzVdwxDZsth+BOM5BCCnlPPMepZcNTuS7X9kyWEcI8soadRzrsGW
         uetg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798543760; x=1799148560; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WxzQN5NEmVlcub3dFhpziZ2u9ZRZykYyV1EfbJQ5Dyc=;
        b=cFDfjM8y5uF+1ZcwGLd4CGUVbvRtu1bz9ByyTXLAsKwANBuIJk8H6BtDyQHoX9ytPI
         oBmQOWJD27NsLn9lcjkPP1qf3qU154vEFP+Vk8SEmqpuWetvF65AX5bsSSHe+qKMfThU
         lrJQJX1ZSrk+A4zhScbbVByON22jU6GTMgeEJMo49YGr1vwlhjIo4BSrZ1C0rojY7tux
         ASWrzwdMQD9dAbeT3aFwnHqJM0d+c9gh8glW0bMKPPecqTfV3HrAZdd0kvh3fJNMtUiL
         PVARQA8kLXR/jElkanQ2qpB8hSxnhu8EXkflxkUcnPOSxzeYKiss8uJ/Sa7/sBtcFkcs
         b5ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543760; x=1799148560;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WxzQN5NEmVlcub3dFhpziZ2u9ZRZykYyV1EfbJQ5Dyc=;
        b=e4qC0B0TJ/CxLjH29u5xtnUPxPnt+/1+VU6xCSbSruyKwdYaTIkm8/cNbxUDDzeqfL
         WnjQON0zxd5Q4+VkXxoD5Ujcqq7MPZwLfmalOzlkfPIAF3eYyCd+grDvtJy2h0LjWFXr
         bCFumQIbz1v5hylwfqz/JLi6u6xaIiUY544OA24u/RQ5ZXmt8oF463BlEtcF8YRRf6gj
         c4VaUfAKF4CWn7qDOHaJ2Jwzr3o8jt3A0vVnWcsdE4mS49dm6mBRx28+t+EzZF8DxkM0
         /OHcIn9Ptdu5xW4QIMVj6QGfXDVYdkRNTeMr4+Dbtd9ksTvbCPHmV6X6cHNF9h89ZIC5
         H17A==
X-Gm-Message-State: AB4q+uEw9oNpjW/HvpDToJ+OxocW4kVj6ZNF1HvBb2uaEJ90qP63mKes
	cmn2FXb6u4rpy1JvIYAxgSicc9dbndwwLpOQARwoHBjE9a+VZiBT5TYfuhy7KdGl+zyGQLdq9wb
	OSD2Ii0c3oK+FTidfKsFsXa/OeNKiQEI=
X-Gm-Gg: AZFdTZevqDd9kN6Xp+GPh9r6Zv4UC3Pa5verJh5m/AxowbPiGpPyCnabM7y5UXxFH/+
	htlEGh5FmA+5I8D4mpdQOTS/uL7nhhA3+Je61YRS57NOpjfAB2pKKWKJDWm0AEsvKqTssUa/tW4
	WvkL1XZXHnJG0VFwLJPjkwWh+ZcPRupSOajtYXL42A5yNDaDkEXctbgtA+alE3WWMaTHbzsxZxe
	BA5ZMAPArvdabty5Kad94avtyTLmSQKa7wr9h/Z3DmvNBB3a4WTRov6ilUwCQ8LAIga71SDNwN7
	pa6TxgWbrbCmv1tL2+j+5Xls+8GkgWxyepWTTNYD7GxAJlxB7FupR8LFUBZxcgD4ZT/02GhwaMf
	TjsvG0sj+pJSRfzPfccHMMQrSdZMYNb99efw9LGX4K677O3jDRa135vsgZQQJss9EKzCDs2lzvn
	T09hm/CmPybSvfGoPlo2mCq7Qx0O6D291PgjFwdvQ9HMVoI8Y/ohxJ5Qgo0puIA/cyUU1hZPFig
	6N8q9Q0jn2uvCmBAV8bMM71+mTqlZqN67YtBVkViKcl+g==
X-Received: by 2002:ad4:5d6a:0:b0:926:4f0f:c38 with SMTP id
 6a1803df08f44-9264f0f0e1emr355632126d6.20.1798543760033; Tue, 29 Dec 2026
 03:29:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226191451.45645-1-soumyadipsaha1990@gmail.com> <sashiko-outbox-289205@kernel.org>
In-Reply-To: <sashiko-outbox-289205@kernel.org>
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Date: Tue, 29 Dec 2026 16:58:55 +0530
X-Gm-Features: Aa3M54pAphKQIPymKCDuEDLSGak0h7_y3SaJkwd-0F4cZOi2a_YraV8FJqAFdbw
Message-ID: <CAF+NdqFAZxdg6VZ3Fk_1uMLynunj20uAUDiUr6Yc9VKJtgRQMQ@mail.gmail.com>
Subject: Re: [PATCH v2] nvme-fc: fix use-after-free of the controller in nvme_fc_fcpio_done()
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org, kbusch@kernel.org, axboe@kernel.dk, 
	hch@lst.de, sagi@grimberg.me, nareshgottumukkala83@gmail.com, 
	paul.ely@broadcom.com, mkhalfella@purestorage.com, hare@kernel.org, 
	shuangpeng.kernel@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_032921_702159_3EF458AF 
X-CRM114-Status: GOOD (  23.18  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Should nvme-fc acquire nvme-core's internal ctrl->ctrl.lock directly and
> hold it across queue_work()?

It is correct as it is, but I agree that it is not nice: today only
nvme_change_ctrl_state() takes this lock.

I used it because the state check and queue_work() must be atomic with
the change to DELETING. Otherwise ioerr_work could be queued after
nvme_fc_delete_ctrl() has cancelled it.

A flag in struct nvme_fc_ctrl would also work. The delete path would set
it under the nvme-fc ctrl->lock before cancel_work_sync(), and
nvme_fc_fcpio_done() would check it and queue the work under the same
lock.

Keith, Christoph: would you prefer that? If so, I will test it and send
a v3.

Thanks,
Soumyadip

On Sun, 27 Dec 2026 at 00:58, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] nvme-fc: direct acquisition of nvme-core ctrl->ctrl.lock across
>   queue_work()
> --
>
> commit f048dcb7632f0728abeed7358b7448a4177544cb
> Author: Soumyadip Saha <soumyadipsaha1990@gmail.com>
>
> nvme-fc: fix use-after-free of the controller in nvme_fc_fcpio_done()
>
> This commit moves the ioerr_work queueing in nvme_fc_fcpio_done() before
> the op releases its controller reference, skips recovery for ops aborted
> by association teardown, and queues ioerr_work under ctrl->ctrl.lock only
> while the controller is live or connecting.
>
> > diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> > index f9e25261d408e..c55f657f1b83c 100644
> > --- a/drivers/nvme/host/fc.c
> > +++ b/drivers/nvme/host/fc.c
>
> [ ... ]
>
> > @@ -1875,6 +1882,24 @@ nvme_fc_ctrl_ioerr_work(struct work_struct *work=
)
> >       nvme_fc_error_recovery(ctrl, "transport detected io error");
> >  }
> >
> > +/*
> > + * Start error recovery after an op failed. The op must still hold its
> > + * controller reference. ctrl->ctrl.lock keeps the controller from mov=
ing to
> > + * DELETING before the work is queued, so the delete path can cancel i=
t.
> > + */
> > +static void
> > +nvme_fc_queue_ioerr_work(struct nvme_fc_ctrl *ctrl)
> > +{
> > +     enum nvme_ctrl_state state;
> > +     unsigned long flags;
> > +
> > +     spin_lock_irqsave(&ctrl->ctrl.lock, flags);
> > +     state =3D nvme_ctrl_state(&ctrl->ctrl);
> > +     if (state =3D=3D NVME_CTRL_LIVE || state =3D=3D NVME_CTRL_CONNECT=
ING)
> > +             queue_work(nvme_reset_wq, &ctrl->ioerr_work);
> > +     spin_unlock_irqrestore(&ctrl->ctrl.lock, flags);
> > +}
>
> [Severity: Low]
> Should nvme-fc acquire nvme-core's internal ctrl->ctrl.lock directly and
> hold it across queue_work()?
>
> Everywhere else in drivers/nvme/host/, struct nvme_ctrl::lock is private
> to nvme_change_ctrl_state() and no other transport locks it.  Reaching
> into it here couples nvme-fc to nvme-core's state-machine locking and
> nests workqueue pool locks inside ctrl->ctrl.lock.
>
> Could synchronization against cancel_work_sync(&ctrl->ioerr_work) instead
> use a transport-local flag protected by nvme_fc_ctrl's own ctrl->lock, or
> an explicit nvme-core helper?
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226191451.45=
645-1-soumyadipsaha1990@gmail.com?part=3D1



--=20
Regards,
Soumyadip Saha

