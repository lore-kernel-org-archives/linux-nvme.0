Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50527606A683
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 08:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ro05Ue1o;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ym2N4brd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0nCm5x0UhnJmtHNp9JXKll7Pw/Y1q+b1hLU9SAhyDY8=; b=ro05Ue1oTCwtPw
	rsm9sWOYoKm9mDEUNEZJVCVi6hs3GflAPKeUMsc82qCdZb9VBZrP31Cdw2zhxnT7GHCb//tlRZFWp
	DJxIoWjbCPJdZ+aeKo+9lP49EDmxGX0C6mu/z7BiU6aGqJkz0JQwSaWPHtqJRDW95JIWL0oogtNTc
	jiFk9iR9e+wINMbQCEI+2RMQs3FMcvF38qridf+Zpi7LeVrbEMoIxRvtbpqIiX6BTMd1uPKzt3Y1e
	62YNPqOlk/bDjkfwagBfymlC8ZjjpKNGRjoRaOKT9INbjEhrId5+iFuDtSSM7aKOsLdWGSGWZDngl
	IE2B7lUW+hYJGUTA0axQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xip3T-00000005DFY-3EKB;
	Wed, 30 Dec 2026 08:29:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xip3S-00000005DFN-30l2
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 08:29:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2E08D61220;
	Wed, 30 Dec 2026 08:29:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C61E11F000DB;
	Wed, 30 Dec 2026 08:29:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619345;
	bh=0nCm5x0UhnJmtHNp9JXKll7Pw/Y1q+b1hLU9SAhyDY8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Ym2N4brdiOgq8qMwQik2hIlH2ryRw/N7zIrufZNqFgeL2FA2N1o/LNNjfmNct/7TI
	 kopb27Z5AtFe71/c3FC7/X87WztKlA/6Pv8hGPxWk5AFvymwxvHzJQ0Trki9O0URrH
	 Q0FMKkzhMAtyChlT5gSSPNYyJm9K13EJnB8tIbQiytqtamH26vnL50BIQSvnacLtgl
	 DBgIE+xK+WK+ozKByXNAvUtyI7B5qidPeqaSwWJEdtGOHP7fwbDL3JOKH3F6RoyMt3
	 qPBP0617d6ORUdD/cs+88daryPigVBVVfw3+Dpb6ccz9UBrnfvOFkLrb15N6LY77m7
	 DNIzsZrcbAdVw==
Message-ID: <sashiko-outbox-292482@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] nvmet-rdma: Destroy the QP before its cm_id
To: "Yao Zhang" <zhangyaohao@163.com>, linux-nvme@lists.infradead.org
In-Reply-To: <6B34BC61.4E7122.00008@m16.mail.163.com>
References: <6B34BC61.4E7122.00008@m16.mail.163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 08:29:05 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] nvmet-rdma: UAF and NULL deref destroying QP before cm_id
- [Low] nvmet-rdma: wrong function named in
  nvmet_rdma_destroy_queue_ib() comment
--

commit 4639df3e3cc43ae20ac5027301e7420aecdb9a35
Author: Yao Zhang <zhangyaohao@163.com>

nvmet-rdma: Destroy the QP before its cm_id

This commit changes nvmet_rdma_destroy_queue_ib() to destroy the QP via
rdma_destroy_qp() before calling rdma_destroy_id(), rather than calling
ib_destroy_qp() afterwards.

> diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
> index b172c6b574c07..cea3d192d74c7 100644
> --- a/drivers/nvme/target/rdma.c
> +++ b/drivers/nvme/target/rdma.c
> @@ -1386,9 +1386,18 @@ static void nvmet_rdma_destroy_queue_ib(struct nvm=
et_rdma_queue *queue)
>  	 */
>  	sbitmap_for_each_set(&queue->rsp_tags, nvmet_rdma_reclaim_rsp, queue);
> =20
> -	if (queue->cm_id)
> +	/*
> +	 * The QP was created through the cm_id and its asynchronous event
> +	 * handler (nvmet_rdma_qp_event) dereferences queue->cm_id. Destroy
> +	 * the QP first, as the error path of nvmet_rdma_alloc_queue() already
> +	 * does, so that no event can arrive for a cm_id that is gone.
> +	 */

[Severity: Low]
This comment cites nvmet_rdma_alloc_queue(), but the err_destroy_qp path
that calls rdma_destroy_qp() is in nvmet_rdma_create_queue_ib().

> +	if (queue->cm_id) {
> +		rdma_destroy_qp(queue->cm_id);
>  		rdma_destroy_id(queue->cm_id);
> -	ib_destroy_qp(queue->qp);
> +	} else {
> +		ib_destroy_qp(queue->qp);
> +	}

[Severity: Critical]
Can calling rdma_destroy_qp() before rdma_destroy_id() here cause a
use-after-free on cm_id->qp and a NULL pointer dereference on queue in
nvmet_rdma_cm_handler()?

rdma_destroy_qp() only takes id_priv->qp_mutex, frees id_priv->id.qp, and
clears it afterwards without fencing CM callbacks.  Meanwhile, CM events
invoke nvmet_rdma_cm_handler() under id_priv->handler_mutex and recover
queue via cm_id->qp->qp_context:

CPU0 (release_work)               CPU1 (CM event)
nvmet_rdma_destroy_queue_ib()
  rdma_destroy_qp(queue->cm_id)
    mutex_lock(&id_priv->qp_mutex)
                                  cma_ib_handler()
                                    mutex_lock(&id_priv->handler_mutex)
                                    nvmet_rdma_cm_handler()
                                      if (cm_id->qp)
    ib_destroy_qp(id_priv->id.qp)
      kfree(qp)
                                        queue =3D cm_id->qp->qp_context
                                          <-- use-after-free
    id_priv->id.qp =3D NULL
    mutex_unlock(&id_priv->qp_mutex)
  rdma_destroy_id(queue->cm_id)

Once id_priv->id.qp is cleared and before rdma_destroy_id() blocks further
events, any CM event on the queue cm_id arrives with queue =3D=3D NULL.  On
iWARP, cm_close_handler() calls iw_rem_ref(qp) (unblocking destroy_qp)
right before delivering RDMA_CM_EVENT_DISCONNECTED.

Because commit e1a2ee249b19 ("nvmet-rdma: Fix use after free in
nvmet_rdma_cm_handler()") removed the NULL check on queue, queue events
such as RDMA_CM_EVENT_DISCONNECTED and RDMA_CM_EVENT_ESTABLISHED
immediately dereference a NULL queue.

Child queue cm_ids also inherit port in cm_id->context, and
nvmet_rdma_cm_handler() and nvmet_rdma_device_removal() treat !queue as a
listener cm_id.

With queue =3D=3D NULL, RDMA_CM_EVENT_DEVICE_REMOVAL runs
xchg(&port->cm_id, NULL), clobbering and leaking the live listener cm_id
(or writing to freed port memory if nvmet_rdma_remove_port() already ran).
RDMA_CM_EVENT_ADDR_CHANGE similarly schedules port->repair_work on it.

The err_destroy_qp path in nvmet_rdma_create_queue_ib() avoids this only
because it runs synchronously inside RDMA_CM_EVENT_CONNECT_REQUEST with
handler_mutex already held before rdma_accept().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/6B34BC61.4E7122.000=
08@m16.mail.163.com?part=3D1

