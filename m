Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A200A606A325
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 10:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jw5mTZt0;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MbVD/wR9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HxkEP5im3Q0HtRu36AFInMioZQ+nkj/8iE4noXuazpI=; b=Jw5mTZt08FtYe1
	IDhFVmQkd6f8Kt0ehx6xHKIARlM+Djt4cHMg5/+KqPElJ956PeOXD+2l+N1w/Nyso7qPjtMmQYWyX
	VjA65TDK1avn9Wg0Kj0EOHfvb7ZT3x49HmBzYNEsIHM4tu3v4rJ+jrj6CfIbTcHiF30Cx4kJBGPwl
	8RAuinFFHvJ5BNE8D4mVQqW6u1YpD5GCMDLwCGaq8LWkyxa6U8Xfwl3HduSlwotbt4MreQyOtENWr
	JGQr3196+6Kb8jrZc8ClAOsIuyLL348U+YrUmDPBwNK5k49zq+0tV0VRrVx6TUPYnZMLsPR82Nx/4
	aveWXqJAz7vr0COzQa5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXywX-00000004CML-1QtJ;
	Mon, 30 Nov 2026 10:49:09 +0000
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXywV-00000004CM1-0D1T
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 10:49:08 +0000
Received: by mail-pg1-x52c.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso4198429a12.2
        for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 02:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1796035746; x=1796640546; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HxkEP5im3Q0HtRu36AFInMioZQ+nkj/8iE4noXuazpI=;
        b=MbVD/wR9iyWQ/V4FgynzHynE6doPyKeYOJzQhzz/22HCIh5VLE0OCr3QihmXmUIb2+
         T+RaJXZMrEWxAQ38SQfIO6wQEd+w4YJmS1eMeEB5rZ1cun06NdFKwkk8IkWPDPMZVITM
         +M9FfHW50ROdRd07yUH99LRDWBL2sy8JlGv4P0pVskfc+ABvLHB04gZSP7kyxnAAxSZw
         GdHpPIx/74xcivqbwk7hKg4oRBz6GaLa8xhe55MvD7r6Lq4qwiUMEDNkZbXPf/pq4p+F
         aooJ/meT7j1IJnPesearuJ3qX78lqzBqhY3MqJIZCrFVTzpLhHSlKPuwbvEahv+e15q4
         RUNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035746; x=1796640546;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HxkEP5im3Q0HtRu36AFInMioZQ+nkj/8iE4noXuazpI=;
        b=AfNvrG48MlEZE9UOKgRoAI2XGkdu3l9kxXcUAGLSbqaRWLxj7ha32M8RLYwnurTOGH
         XwiZN/zBRpbdSxW2I7atvJSGvOF7bIy+tt1ylpH81iCiMoaydyBxZnFRKvPXITDbTWMu
         WOa/a2rKvR1S1XotB6DonzNC04+egsgOtC/tOb2zqnS7QUASfZ56AFx7oeUoYxgDh9GF
         MYAbr1UdFAz+dHKx4QsDTgwuLapmQLEBslHwc+UrVe9bNwLT455EpZVL0ZQWdMPeb1sM
         x2PrpOXyGvBWHrvUVxauh0CCxr4NS+fIwM2h0XDD8ntcVSBVkXQz/NXVxocq+KEtxHNk
         Be8g==
X-Gm-Message-State: APuU4Z/7qkf1nsHAyf/swxVsZckw8sZrkBLrgazU1sDCta/6cY4DXxAI
	HTYmd1eIhpTT876zv2/EjsRcd9gsD96w4chFxB7m8o0cpAY5tVGbkuRtQXeqE/lbbdk=
X-Gm-Gg: AZFdTZcxYgqUqArp14MOPYb7l4rHSmpS5pIE9039v3VFHxa2qmot9bQ++ZbN/qbY1DA
	/atYEL4ahXmCSed4SOFwDL+8NmrjQ2bvHCJE49pdgbVArxDGPQehonxnR5/8ZFAjGvkWluCCc04
	Okfi+HR2no6Rj3fjRB4FkQ05uA6oZlHNSHd8x6A718nxOn8VuEhHY8eHT51pGQIW4fYp787DI6f
	XV3ScTmYkoFuxZZqXgECcmtBx7N0+nFC8PABgD3sg4hmBezMRl87G+Jg3QRuxgH4Q3Ty9pWoWIF
	Lwws07H7dGfyAdPjHuJEoaeVVEcdzWs5I7IFWvBRpTYiSiMK1RUxdOxia2SfsRtWEip6s2lP/XT
	20YkYlGkcY8aFUUIR1kYc8rNvOivBFdXssFEr5rRKJsR5ng7MdxXrNxIojjYB591Pu8KDhWXBll
	NuKj47xo+K22gSPC+pp44hpTNwFelNdCJ+qIaHnGDDQ9J3yD358r7s10XlRTh07SKuMAX+64GST
	6enboJfE9k2UalGGTSFteJ+ZWpXSXxCY4sUpHxKgqDsvN2803Gggar53dHUnq+Wquo8htK2Junk
	tuQT++WIMx/QwQE4VE0mo3pnIpAbCAljVq8F1RVOIoOYZ8GKuk9eOT4oRJSdZT2M9jxaIgem6Ce
	yr145Db3Ljr6YqHMXUQ3n8wYKNavwa6OW1iB1aQ==
X-Received: by 2002:a17:902:ce87:b0:2f0:4a4f:635 with SMTP id d9443c01a7336-2f04a4f0945mr319345795ad.49.1796035745983;
        Mon, 30 Nov 2026 02:49:05 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:3b46:24c1:3b59:eeb6])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f146b84sm162161915ad.71.2026.11.30.02.49.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:49:05 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvme-tcp: drop the queue's reference to a timed-out request
Date: Mon, 30 Nov 2026 19:49:01 +0900
Message-ID: <20261130104901.2140780-1-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129031537.1993449-1-yhlee@isslab.korea.ac.kr>
References: <20261129031537.1993449-1-yhlee@isslab.korea.ac.kr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_024907_088646_8750C065 
X-CRM114-Status: GOOD (  13.72  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 12:15:37 +0900, I wrote:
> Closing the reference closes the second completion too, because that
> can only reach the request through the same two references.

That sentence is wrong, and I should not have written it.  Going back
over the paths that still lead to the completed request turned up a
third one.  nvmf_complete_timed_out_request() ends the request with
blk_mq_complete_request(), which never passes through
nvme_try_complete_req() - the only place the host advances
nvme_req(rq)->genctr.  The command id is therefore still live in the
tagset: nvme_find_rq() accepts it on the generation alone and
nvme_cid_to_rq() checks nothing at all.  The receive side of the
stopped queue is still open too, because SHUT_RD does not discard what
the socket has already received and the read_sock() path does not look
at the shutdown state, so a residual PDU can be resolved back onto the
request that was just completed.

I have not turned that into a crash - holding bytes unread past the
stop also makes the reconnect's freeze wait expire, so the controller
never reaches LIVE and nothing is dispatched to the stopped queue - but
that the command id still resolves to the completed request is
straightforward to observe through both lookups.

v2 drops the false sentence, describes that route, and adds the second
half of the fix: clearing rd_enabled in nvme_tcp_stop_queue_nowait(),
so a queue the host has given up on resolves no further command ids.
Please look at that one instead of this patch.

Superseded by v2: https://lore.kernel.org/linux-nvme/20261130104426.2140231-1-yhlee@isslab.korea.ac.kr/

