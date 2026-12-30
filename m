Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FCE6606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 04:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z1cei5xy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gQp/F7sP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kIXnEEr5r8uHZtxrndTPztZuMjwkW6CBroHe1KEgxz8=; b=z1cei5xyEI+SMs
	FE+7mRl6hXhFsUaVkXmyI5Ses1CqozWr7RkgJA3+f2nLWGKqkjCWV/guL0m4LZ2941BtB2hPDK5DC
	vR7r93eut6jSsVo13QMw04NOXiLyj4MnbIEthMHmWDXGOHJ6u5xPWZa0ous1KPmEXgG+VItpAfcTp
	VuQp4nKkq3wRNYLjgVOTB6Dx/78PtiYzZZNGw+enSIpyU6blgeHdSmwTg4/JlsCONVs/JBX8fcjRt
	mo8s1issrqMDCVB+ULFyiod3W8wXv64mzf0o7jgaAVoiWzg/4SncgXVRUVyNEEkPZtOXKQhprfXTZ
	np5IQM9XE7TmWr0cjXTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xikzo-000000051bS-2xEi;
	Wed, 30 Dec 2026 04:09:04 +0000
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xikzl-000000051b6-4BrD
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 04:09:03 +0000
Received: by mail-pf1-x432.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so3329969b3a.3
        for <linux-nvme@lists.infradead.org>; Tue, 29 Dec 2026 20:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798603741; x=1799208541; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kIXnEEr5r8uHZtxrndTPztZuMjwkW6CBroHe1KEgxz8=;
        b=gQp/F7sP1Z4z73Ar9XeH8VfHb2zz9SFGNWujrT9EupX/7PD4rDvRPAVEH1zVW6hhJz
         Zm6o7BCPcx/916mUk2AeFK7mKGw+BbZgVvOpP6Amuj3G0lkZnDMUoIQhxiR+rCbu/9QM
         1tKNosJSuz3C/Zqlmfin168uy2dxZGzxyy7ruVMxT16/27y1IY3sVwiV6Wc29A2BJPO9
         FmfsZXLO99xX6kVXA/5fl3SP5MpU97gK1vwNZt234NLMIBanNcVo+tSoBamFz7OuRLCk
         u9OceAQ7NSSoFRQReCeaCXV/hFaIjJ1njCsPiQUYBXa7fGXfKvxSnYsqjp5wsW7DfiqP
         4vRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798603741; x=1799208541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kIXnEEr5r8uHZtxrndTPztZuMjwkW6CBroHe1KEgxz8=;
        b=qTZFWP6kTTv9v2v64djyD+Zb9KPpxJYo+rela8sxV1d4quKvJNiAViK6D0PD8QcHHT
         7duus+67Xdlp+7E0CQYNwhEYA0eu/xdnNBplYYt+7+QWic8M6855Ww7EVB1vUNsGFP74
         /fq4YYB2RKWro5x9hH8YDiO4oKsWXpIE9LgjfUd7Lj8tq8Pg/a2Yit/A7pcY3bu4r0MO
         JbKmiuUDk/zK49nIJ5kLflahK0f5+KeAszQs/0lUpSTeDx+6zWZuM1YuxGerhy21IwWI
         EK0JVqknN1qppnkoA1/HIDXeXBaJ8L+gKWTu55hezEQrffBQtM681TzWRmMlSiY0BTSq
         S/Pw==
X-Gm-Message-State: AB4q+uHEYBC1UIxbBy82cVJcNXfTqVEEt9FrqQbu0CKVJupN7JvHGVPp
	MdozavYDvvljcIXjTnJdhBGWpe65Az0j81YYo3BGSVKqJ4Ddm7GBBdliHg3e3Q==
X-Gm-Gg: AZFdTZcedC4YmiQojpexDKt4zgOhQQtPb/cHTQqBjOASLpvne2aEXbP0er3FG3RTgUd
	owxhxPQ0wkpykLRtIplSMgoNwxAUp82EE5L0UmuGo9Jgu6NCFjp5513Q5fyV7qgPaB+G12gMMut
	4Ny+5Lj1Kk8jXwS+fxXJcym6KxF7Gc/1REb+pAeyQWCpxmhkqX3E6EPLoOjx1icb56m0zUg8wLS
	nrvGzsfiSwiGRYubtcXCCxwlGHTDiVAgmjI21/BDbON4AIcBfNNEXvUTFWr6nimA05ykLljV1mI
	t5V3w6H6mlwr/xGnqQaIOjNa1KoyYBNwJpy4eyNQetnyOG7rUB3ll0clYUN7a9bUu0YyaXDoU9l
	7YQ+rvu6JmObwNhbQoPdRNJG6fgd6tfHQl9N4173ifULFZMfqiPVqBEJcQLH3VWxDzCcV+9sJ4i
	K8f41e9dUiRbFb5wYjw0jenb5SI9zJbnJCvGWx4V/RqET1BUBa2Q/N7cyx6t1ZzvAu+yimb1L1c
	G0JTuuEwZ6zXncSzzQrA1MusBwK1plqK5q4hcOPEbFuw+yYh5os5+Rx4IAh5kaAOQNtfnLMWMWq
	jhK7w8dQSGnZU/LpYMug1Pt4k2dK504lWe5slDU2LIiuA4chHbztysoPANeoVYHMtmNRYkVsfz5
	wfwU/vFFSaVLu/XVCdWC7XeNfUqaLEZQRWQ==
X-Received: by 2002:a05:6a00:9502:b0:8f2:36af:c334 with SMTP id d2e1a72fcca58-8f274dfdb14mr18974430b3a.36.1798603740914;
        Tue, 29 Dec 2026 20:09:00 -0800 (PST)
Received: from arch ([2409:40f2:314e:621b:47ef:6dc2:4eb6:db13])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm24149471b3a.21.2026.12.29.20.08.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:09:00 -0800 (PST)
From: Kritharth Shetty <kritharth26@gmail.com>
To: sashiko-bot@kernel.org
Cc: linux-nvme@lists.infradead.org,
	linux-rdma@vger.kernel.org
Subject: Re: [BUG] nvme-rdma: device removal hangs while a queue is connecting
Date: Wed, 30 Dec 2026 09:38:43 +0530
Message-ID: <20261230040843.14383-1-kritharth26@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <sashiko-outbox-289029@kernel.org>
References: <20261226140756.1128919-1-kritharth26@gmail.com> <sashiko-outbox-289029@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_200902_056659_94C311F8 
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

