Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B60606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 04:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nD9VdSOF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3pyXzuO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kIXnEEr5r8uHZtxrndTPztZuMjwkW6CBroHe1KEgxz8=; b=nD9VdSOFYy1DUD
	CflLfYOoSNaQb5ERPAflfUFwTZO6Y+O8WGRYOwpsjMyDPgmqWOEhQ5b8Lo718YGCzhn1Z+TBNOkRb
	OkeIyRYBe61KL32JTMkkZnxOs0XpN8Wv7wH22ugd8/S9phGJVYXl0gwI4wa1TL+VO2+fd7256R6ly
	Nkx0Dl8961JKVar3VZYU6a/iZc/DtsKYW2k1eq5gizUp7cfNf+P0T6Gr6W30AGrKOT2EwlBFBs+wo
	6AXvoFmFXBhHpIMCl2oHSz995E6saTlPxqdcXygUZqrPJG3E8qzT+q/XgElXPBD8Ip+bZIZwpClqJ
	/6nRd/fPJ8RdRcGb8kJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xikyj-000000051Wg-1yXq;
	Wed, 30 Dec 2026 04:07:57 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xikyg-000000051WH-2PGl
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 04:07:55 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8b2382bf051so3522599b3a.3
        for <linux-nvme@lists.infradead.org>; Tue, 29 Dec 2026 20:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798603673; x=1799208473; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kIXnEEr5r8uHZtxrndTPztZuMjwkW6CBroHe1KEgxz8=;
        b=U3pyXzuOy2y80YK4rF0O1K+3uC40n99Gyvw3h3RilXF9xLLPkcCEodVNIH31xRIrfl
         YFtGCNzH/ds2dF+kMM7bczeEvdBmYHU6lQEdFGcsDPyutK0YpVPen1bOcVZSjNR65P9Y
         ZdNzGuL4PyzV+Le4ka064Px2lTbmVsi5FkKqBp8oJ+pSRGiq+IvDtEOZbY/P8EkfA3hQ
         3850JjO3mS5I2s/JUjC0r2EgE0kpMCQ+NjSGob1+SHXYGyFtf3nrtG51i80+015984dW
         j1E+P8heJP+s3r7Vv/D5rSue6G5nMpqM+S6+WPC9jUUab3ErbPNOXYoysAJKoMgSD//X
         9Flg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798603673; x=1799208473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kIXnEEr5r8uHZtxrndTPztZuMjwkW6CBroHe1KEgxz8=;
        b=cMg0LKQuj28S+EBEJfuYg7txlWqi3eZrC0j46v0Un4km96uCWzD/xa/LqeBLMTB7dN
         gByif3SRNjgz47XmkG62+32dojVynIPjqKK4K88gRATP+6Vuo7nlBAv8ts8o5fR3XeCl
         9q7wGWWfx13Ho4AXz/dpuoVTtiEFRkXEV5ebH/aRU4vasHxxvJfpCbwPRjzCcIcbN3tv
         E3CsUzqdBemHROoMte/cFFF0SUUhh56C9jr6UiPbvzH/sZGCItw9uqf5Wa6Xtfgn8PQi
         cmL2BYTN1UodVt2WIHetAAJwKeBV9QpKWV3nWwQE3QVbh6/cGMcalaIvMWMoiAMTF678
         L/JQ==
X-Gm-Message-State: AB4q+uHKy94+Rq22rPsrZ9xfUDL5YhxxSlHERFVGum2LdCpTPJWOr/Y0
	AHzwjFg6scNQxXrP7cxb+wCQyuKenPcsawdFRsQwXRu1eErsluaEhrQZ1lZKDg==
X-Gm-Gg: AZFdTZeT3jU6LgJKSfbgERx7ZZOtk05Os8yE1r/UNuFcj72gVvkkK6pjXaySG/BkaYX
	cZpqBo48cDApvs88gguh/7d9wM1C4qUKU6bgoUMttGB6CTXNzmUKTcAp+Z7+VlIn8QdU5/9TJuz
	TPdlpuklV62xaBzEBLAQvNkkQGBlHHVzZLnTmfgJseL/idb3ed+9Egm3XhY9Yx3KWmwDi+jeAPi
	DRZN3DkhjYI2TP1+4T3cwiAhcNtWiEaacMmwdLyv/2OGj8CmVeV3Nk7Y/ZUhBWyUy/aFVn6cClr
	92fVTLGVcRGNn+gj+nBii7vz3d+2NhyAP1DRzCTcrnoAHFsyqVc+O41i9DX/TRPxw7YWQ5RQ90k
	6Ra9FXUlnlBxd22Psfw9GTaRem9ZnQoVIqTlWxOzATju4HCAiZEJaLJVpBeCmDyPyy/hN8zzwnH
	foFaXKXwxemI/JXUJW2pSpYo2kb0Pb/EAXR3euZ6OMtbyE56YDhnKVjcWsq6s3mKm5u9JMiXdLV
	/kSnHqCSEzjvYds6KuHaKYOrs/+UA/rv1j+DXgdPlu2xpiUiKu5lRip7vqWXn3rErTgHLyNjvJM
	V4ffKaqjaStPdxObG7zatb4dTmbs9VGQ1pGM2UJvPINisa+JtZdEOCpvxLxcHKmmSJTOvETKDQG
	nYxJDNDwuvVZApaaFbqvTz4p0tkDsH6K7/Q==
X-Received: by 2002:a17:90b:52d0:b0:3b9:bdb4:8164 with SMTP id 98e67ed59e1d1-3bbbbbce456mr18379228a91.64.1798603673226;
        Tue, 29 Dec 2026 20:07:53 -0800 (PST)
Received: from arch ([2409:40f2:314e:621b:47ef:6dc2:4eb6:db13])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm25017886a91.7.2026.12.29.20.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:07:52 -0800 (PST)
From: Kritharth Shetty <kritharth26@gmail.com>
To: sashiko-bot@kernel.org
Cc: linux-nvme@lists.infradead.org,
	linux-rdma@vger.kernel.org
Subject: Re: [BUG] nvme-rdma: device removal hangs while a queue is connecting
Date: Wed, 30 Dec 2026 09:37:08 +0530
Message-ID: <20261230040708.13812-1-kritharth26@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <sashiko-outbox-289029@kernel.org>
References: <20261226140756.1128919-1-kritharth26@gmail.com> <sashiko-outbox-289029@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_200754_616747_CB0A9C21 
X-CRM114-Status: GOOD (  11.17  )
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> - [High] nvme-rdma: iWARP deadlock destroying QP under handler_mutex
>   before cm_id
> - [Medium] nvme-rdma: DEVICE_REMOVAL overwrite races cm_error and causes
>   shared-CQ UAF
> - [Medium] nvme-rdma: holding handler_mutex across IB teardown stalls CM
>   workqueues

This was a bug report with a diff for discussion, not a patch submission,
so I will add the Signed-off-by and Fixes tags when I send a real patch.

The points about the diff look valid to me, except that I don't see how
siw can still be in SIW_EPSTATE_CONNECTING there. handler_mutex should not
be held while the QP is destroyed, and cm_error should not be overwritten
once the connection is established. I will fix both if this approach is
the preferred one.

I also tried siw. The hang happens there too on unmodified 7.4-rc6: the
removal was still blocked after 60 s (1 run). With the diff, removal
finished, but only after about 8 s (1 run). I did not see a deadlock.

I would still like to know which direction the maintainers prefer before
sending a patch.

An AI assistant (Claude) did this analysis, ran the tests and drafted
this reply.

Thanks,
Kritharth

