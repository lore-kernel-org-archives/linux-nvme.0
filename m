Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9773E606A31A
	for <linux-nvme@archiver.kernel.org>; Sun, 20 Dec 2026 08:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AWq94lLD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eNPS6Q8/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Cmo1uaoV4uuHbOMW2+NDE7sseXUzM3M5W61h7XYH1d4=; b=AWq94lLDKANbsD
	XjvHi70BjyB76h4pDygJiTAlIiXPx2BQNVURNFhYQ+DDhQ9cTjUzDl9URvdKVb/x6b7phvmHkeRa4
	lDMRlCiYhi6Q0n3l24l6EbRMccBA9NvL7tU75iH+taiWZDvPP/OkGmcPBIfXlhJD6ochfvZ5FYgXO
	2gQsuACxjQGV4f54ZK8iYrDTYPzr1tZ9DW0cKz21m8PReS+/nPxN0dbOTJt+ITqBWxHvESj6TVibn
	uLmyN1TF/ZQIY0dehDBi3dnvgT7HO1lYzyq8KNgfIGr1xGjdLEL4KP0XVuqudw4lBJZvVOy95SLfF
	RcowAUQxlSdFfgIRG3MA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfC25-00000005qYT-16Xp;
	Sun, 20 Dec 2026 08:12:41 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfC22-00000005qY7-0p4v
	for linux-nvme@lists.infradead.org;
	Sun, 20 Dec 2026 08:12:39 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-49d05d51553so20851355e9.2
        for <linux-nvme@lists.infradead.org>; Sun, 20 Dec 2026 00:12:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797754356; cv=none;
        d=google.com; s=arc-20260327;
        b=A0mzq4syFIOpL7nj1pv2Qsmcmb0jwQkP7WOzQDmYSir5HtAmRvMnvMcS79JdP5MBep
         8XKaCiwdvjJ//Mi4MBxyHkGRqoqk3Ikm8StGnS/Fba1zQwUGaz5rGuJFNpTe4ito5Sd+
         WTcpraiZk1CTjL/qgz/Olij/wU+lf+jl1+pNFgPiD1pKy6zoeuVhBfxZsYNKdjsfrXtZ
         xC2T5fJGE7sZuNyNC/7ecafqEcyiAUPw2itI2apIQqDjrzjsCR152r6XvRvs6UNq2K0O
         yxiOCOGU0ikjf4IdwGO0cSTgg+ci0POGlskSzUvmMMEioQt16r5he21kNZYsuC4PADWt
         IQeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Cmo1uaoV4uuHbOMW2+NDE7sseXUzM3M5W61h7XYH1d4=;
        fh=r7A5AxANwBAZ0HrtQ23RS7cJsJ/3yOL2WufubmUuUHo=;
        b=pp/8e7yYXyhIg7LuT1qC9YVB4OvT+pOnkca+RuSQyrMSwk8s3t727h0nrMw6bJe/ps
         Gn8t5od1rPc3EPtpHu2rUNWe8LhvYYbv1ssK8Y83dF4sL8qDIc//L6Xs4UJdvIczWeOQ
         D+mkiiNAjmemP2AplttgJPXIs3SGYZRSCK0GOCiyK8hXkqdW7ZDdU5xWwK9ZDsHcgo3m
         HSBtFLASDJcMz1Y5TpI8AWQL16Y4Ts6agGEO/QUj80AMecQDzYhDr3cx9zSZ0h9d8qGc
         dT2+2+je1y0bosD+zEIQPYyK0qopQCZ76mdtgewcsw1Rb7Dmhjr5531dzGi1ixFGSuei
         o/bQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797754356; x=1798359156; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Cmo1uaoV4uuHbOMW2+NDE7sseXUzM3M5W61h7XYH1d4=;
        b=eNPS6Q8/Ypz4La+ynvxxaXyyuJcSF1pPhKWVEWeZH6rMRu1FBzkmSpT62tTJcu9c33
         yVUZPYVdXPgp+daSG6tcqbLBFn/K/Mqsce/FSrFnesETejKgy+9dOJb93ENz1628Fv1l
         5C4puZfD8/eVtS17YvsCEyW16+pu6hTT9JFsx3JOaK4CCGIxpl5LjDvxkFOveSPm98xo
         bDGRBZ+YJkL4ITJxcTJkoxEUqzGwH+XlTam7PhlbPHECIzqlyU7sHWHWc/eTk9hLHUMo
         ++5J/SeWi3e8wy7KzVnVM7ebGEmc3qzkjbirXyoWQ7mNohFigKe/1Fnlq7vpRz3i39y8
         NH0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797754356; x=1798359156;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cmo1uaoV4uuHbOMW2+NDE7sseXUzM3M5W61h7XYH1d4=;
        b=OXZwMF5NTa+joOv1IRGzd2bP0uBkM2HerITtBkz2B7fERPdctyRd4hgHlLmEvN0FKr
         ghUi4kHSPx6JVzpZQxaUBIuVLvfoQXXhE4EznL8ESwYAen0T+ru1lZbxxF9/pz9Fi3Nd
         U+oxS/1ZgZod7YwuPvN5IYeQjLGZRgPUEJHKXcglZZT72jtdWl1cRwFiLkWMEJS3YgFS
         4cLGTfIYpXbYrr81t1nGjdmtxJoIXBmzLiJjkXMTKzGBUdhBUr07nOz8QNfGBkVEAHly
         Wk+mLpH8cKcho7dI8MGk74XZv4RTSJLx228q5wWsXCIooRLgJgfHRwm4NEonh9OjvL6O
         c9+g==
X-Gm-Message-State: AB4q+uHaD4bKGbaNgqTSMsw1d4VcqSNiXNBB0Wu/OK/Yykt6kW4bm0PO
	VBi/rau/ZlwPdksF7VQHCkLA/ndrK9QLTnmPntCgpbg6QPf/m5Q/5HlCy+JacsbZgnzoS9awO5G
	uVwiLrByhCvv+zKw+ciseyUtJYxTbbr+uJjSUKKo=
X-Gm-Gg: AZFdTZeHUVKw+/9UJ+otOKncnmIqeSW7kWxsLO2wvS/a9AL9QIIXjeCsQ5ucDwM+mJM
	aIkrZVhzp4weUJLu8HK6gMs92YFeopedDhEhyeRvGUrXNjiTfRRVJR86FkBBy23ey2ZEHoSDXSX
	u8B4oo53tN6v/RqPDgR3+HzPYvIxnAq94cnWcJVaYOKUvydC+ZjRDLS9vyCtLQpc/UdOfwGTiM+
	Xquu62HJh4ooA9MtGQrcs9AFv3WuyDk9bfBM2h+WrLWgnPahdSFjxuhfv4m2aSrL7JWtASSQh7d
	BysK0+8D1BVx07Oe4L4Mdz+qWzNgJGjG7ZN+d8UPJi+3BloKbzJwIdKan7dP4hnR7WTC5cSOG3I
	OUW9EQyTBuYGf/XaJLzIvHK6UHe0TY2ZXHm+PZKwlAcMYRsQqKS1TZ6rZpPU=
X-Received: by 2002:a05:600c:3b2a:b0:4bc:8888:bef1 with SMTP id
 5b1f17b1804b1-4bdb253d3c2mr66112075e9.17.1797754355712; Sun, 20 Dec 2026
 00:12:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <d040bea9-711d-4638-9d64-50516709b41b@grimberg.me>
 <20260912053921.49151-1-kumar.shivam43666@gmail.com> <CA+ysrS+a_fsst35-V0YDD00LWT9NaHkO0A9Zrko9EQ8NEwzRBQ@mail.gmail.com>
 <CA+ysrS+xp10hJeCKy70BirjEDengQvZw_o6X6fSUAh5kVGYCeA@mail.gmail.com>
In-Reply-To: <CA+ysrS+xp10hJeCKy70BirjEDengQvZw_o6X6fSUAh5kVGYCeA@mail.gmail.com>
From: Shivam Kumar <kumar.shivam43666@gmail.com>
Date: Sun, 20 Dec 2026 03:12:24 -0500
X-Gm-Features: Aa3M54pR44ZxvBuTsH8pXHVjKBGiRLayJDY4xmjiQBVPjbGv4Or-YIr-nl8ukwg
Message-ID: <CA+ysrSKnQfmRU3Ls_U3Pzzwq6c3rnoua__Zav0uuERR7=Cj84g@mail.gmail.com>
Subject: Re: [PATCH v2] nvmet-tcp: fix a hang on queue teardown with data digest
To: linux-nvme@lists.infradead.org, Sagi Grimberg <sagi@grimberg.me>, 
	Keith Busch <kbusch@kernel.org>, Christoph Hellwig <hch@lst.de>, Chaitanya Kulkarni <kch@nvidia.com>
Cc: Greg KH <greg@kroah.com>, security@kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_001238_264389_36087747 
X-CRM114-Status: GOOD (  24.12  )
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

On Mon, Sep 28, 2026 at 11:30=E2=80=AFAM Shivam Kumar
<kumar.shivam43666@gmail.com> wrote:
>
> On Mon, Sep 21, 2026 at 1:06=E2=80=AFPM Shivam Kumar
> <kumar.shivam43666@gmail.com> wrote:
> >
> > On Sat, Sep 12, 2026 at 1:39=E2=80=AFAM Shivam Kumar
> > <kumar.shivam43666@gmail.com> wrote:
> > >
> > > A command that has received all its data but whose data digest is sti=
ll
> > > outstanding is stalled in NVMET_TCP_RECV_DDGST, where
> > > nvmet_tcp_need_data_in() is false. nvmet_tcp_uninit_data_in_cmds()
> > > therefore skips it during teardown, leaking its submission queue
> > > reference, and nvmet_sq_destroy() then blocks forever waiting on it.
> > >
> > > Release such a command in nvmet_tcp_uninit_data_in_cmds(), and reset
> > > rcv_state after that call.
> > >
> > > Fixes: 872d26a391da ("nvmet-tcp: add NVMe over TCP target driver")
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Shivam Kumar <kumar.shivam43666@gmail.com>
> > > ---
> > >  drivers/nvme/target/tcp.c | 10 ++++++++--
> > >  1 file changed, 8 insertions(+), 2 deletions(-)
> > >
> > > diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
> > > index e59810175262..3bf344b184e8 100644
> > > --- a/drivers/nvme/target/tcp.c
> > > +++ b/drivers/nvme/target/tcp.c
> > > @@ -1608,6 +1608,11 @@ static void nvmet_tcp_uninit_data_in_cmds(stru=
ct nvmet_tcp_queue *queue)
> > >                         nvmet_req_uninit(&cmd->req);
> > >         }
> > >
> > > +       if (queue->rcv_state =3D=3D NVMET_TCP_RECV_DDGST && queue->cm=
d &&
> > > +           !nvmet_tcp_need_data_in(queue->cmd) &&
> > > +           !(queue->cmd->flags & NVMET_TCP_F_INIT_FAILED))
> > > +               nvmet_req_uninit(&queue->cmd->req);
> > > +
> > >         if (!queue->nr_cmds && nvmet_tcp_need_data_in(&queue->connect=
)) {
> > >                 /* failed in connect */
> > >                 nvmet_req_uninit(&queue->connect.req);
> > > @@ -1636,11 +1641,12 @@ static void nvmet_tcp_release_queue_work(stru=
ct work_struct *w)
> > >         nvmet_tcp_restore_socket_callbacks(queue);
> > >         cancel_delayed_work_sync(&queue->tls_handshake_tmo_work);
> > >         cancel_work_sync(&queue->io_work);
> > > -       /* stop accepting incoming data */
> > > -       queue->rcv_state =3D NVMET_TCP_RECV_ERR;
> > >
> > >         nvmet_sq_put_tls_key(&queue->nvme_sq);
> > >         nvmet_tcp_uninit_data_in_cmds(queue);
> > > +       /* stop accepting incoming data */
> > > +       queue->rcv_state =3D NVMET_TCP_RECV_ERR;
> > > +
> > >         nvmet_sq_destroy(&queue->nvme_sq);
> > >         nvmet_cq_put(&queue->nvme_cq);
> > >         cancel_work_sync(&queue->io_work);
> > > --
> > > 2.53.0
> > >
> > Gentle ping on this one.
> Gentle ping.

Ping on this one.

Worth noting it's more than a hostile-host case now, with
e7996e849940 ("nvme-tcp: stop sending after a truncated PDU") the
initiator itself drops the connection when a digest can't be sent,
which leaves the data delivered and the digest never sent. Chris
listed this hang as unfixed in that series' cover letter.

Happy to send a v3 rebased on nvme-7.5 if that's easier.

Thanks,
Shivam

