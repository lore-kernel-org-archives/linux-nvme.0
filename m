Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 916E3606A31D
	for <linux-nvme@archiver.kernel.org>; Wed,  9 Dec 2026 10:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tiTOFZmJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=TT9z+G4v;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=l4FV1Kzb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Subject:Cc:To:
	From:Mime-Version:Date:Message-ID:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=onFSUGI01hZUYl0bbRUnoQsvHo6WUAi/W3oYM5Tr9FM=; b=tiTOFZmJ8vop4EBCmb1JJuttNN
	vYQfSjex4zihOvIhhKYabB1AUsHPa7la9PBm7n8ES/vGfA+b2qW/Dz2/UTSQlyTcAy6F67787Wbop
	btKS0M+zjyRV3BP/OGc5sz24z3l8H1wIsgPRk7FMraxhNnJgEpzlprp0wLw68wsEqR5Aw9MeEehtQ
	QHNM3n70XujvVUzM1RBpUxCAn6MkH/V26YY9vci+PyCzaDlvq7ZxYtf9Dl6nzfPg/v71/p7gq7SJc
	5y8NcAD5lpAtV3JgVYhzVCpCSrEWwACnVvcNldC+J2F8U+gwDvsKw15ls1T582yEuxizox9lpqUdO
	eUFRb+Aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEt6-0000000BYTA-2Nkk;
	Wed, 09 Dec 2026 10:27:04 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEso-0000000BYOi-3hmS
	for linux-nvme@bombadil.infradead.org;
	Wed, 09 Dec 2026 10:27:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Subject:Cc:To:From:
	Mime-Version:Date:Message-ID:Sender:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=onFSUGI01hZUYl0bbRUnoQsvHo6WUAi/W3oYM5Tr9FM=; b=TT9z+G4vWUzbbfBZCYjHTZU/yV
	dxZFyHzwzZ3bwEYlnV7f1clNzLolKzg11jrigSb40n6WgT4wE/fTDbLLPMXA4wM1OiQHhclSb6GdD
	QzI4NcxwwKAwXxTqsfYXf2N8E6Nsg3lzIGemzdYzeTbSHPlxLB4IYYNgEOpeVau/UV4UswcossPTq
	TdK97h+AEzrKmjZkBcHUUaEf1bGy1Sobmoqn792LoetKDX3+ClGlXUajf3bFrlqbb1Xde9gPcIB//
	CD748l4DtCDUAIrYXmMsgG3GzBuqaTYn/glkt5cp7cTkm5Atn2x8ji4Evqlhkck1miH6zcXyVIOFp
	qwg5PcxQ==;
Received: from mxhk.zte.com.cn ([160.30.148.35])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEsj-00000000bDj-2Fnx
	for linux-nvme@lists.infradead.org;
	Wed, 09 Dec 2026 10:26:44 +0000
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jksSl0bJzz8XrrX;
	Wed, 09 Dec 2026 18:26:31 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796811991;
	bh=rzTS5fjqNvuLAmuPAcXnimotHL6LV8GmVj8H9FLnTVQ=;
	h=Date:From:To:Cc:Subject;
	b=l4FV1Kzbk6iIpcdUqY6F/uviEkxsz2+VShTcotpT+APvhzKtMwEdWqtEjo5V1MsMx
	 sVSMeHFq7PgizFAnErg6wNovyIlhTWIN8D/xH9RH2TZIAVX/NlGdAIYUOtIYzFvFkO
	 SF1Rq5mWx7TyzQVVKb5/s5S1qRJxd5l6TQ9NEOeH1KjhS4boVM3cNh5PyfYlNuxxid
	 +ZDqlRuRIFUe7PHg6avNhdKXHJyZCNzcri9XAgVzms7ru42iaq8J8DzNYcRYMjnnLO
	 1vHstcejLTy9Cb1UlxxZsJHy5/LoY3JhZle3xDo+Gsjs39zJu6+cLhWpUwhqaINJly
	 KDnqYguCjhKYQ==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl1.zte.com.cn with SMTP id 6B9AQJT6000690;
	Wed, 9 Dec 2026 18:26:19 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 9 Dec 2026 18:26:22 +0800 (CST)
X-Zmail-TransId: 2afc6b192cceacb-9e145
X-Mailer: Zmail v1.0
Message-ID: <20261209182622332_Wn2AQ2xdI76otVWY4ieY@zte.com.cn>
Date: Wed, 9 Dec 2026 18:26:22 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIDAvMl0gbnZtZXQ6IGhhcmRlbiBwZXJzaXN0ZW50IHJlc2VydmF0aW9uIGNvbW1hbmQgaGFuZGxpbmc=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL: mse-fl1.zte.com.cn 6B9AQJT6000690
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Wed, 09 Dec 2026 18:26:31 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B192CD7.000/4jksSl0bJzz8XrrX
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_102643_251040_B285584E 
X-CRM114-Status: UNSURE (   6.86  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The nvmet PR command handlers trust the host's Get Log Page NUMD and
Reservation Report NUMD without comparing them with the fixed log page
size or the host buffer.  Two malformed commands can therefore consume
a queued PR notification or trigger a multi-gigabyte allocation.

Patch 1 rejects a short PR log page read before kfifo_get(), so the
entry and lost_count stay intact; the host still sees the same
SGL_INVALID_DATA error.  Patch 2 rejects a reservation report whose
computed size exceeds the host transfer buffer before kzalloc(),
returning INVALID_FIELD/DNR.

Patch 1 carries Fixes: and Cc: stable (the defect exists since v6.13).
Patch 2 is malformed-input hardening: it prevents a 4 GiB allocation
attempt but has no OOB/UAF/crash or demonstrated hang, so it does not
carry Cc: stable.

Testing: both were tested on next-20261130 (253f86660c1f) with
nvme-loop in QEMU/TCG.  For patch 1, two controllers share a
reservation-enabled namespace; a 4-byte PR log page read leaves the
queued RESERVATION_RELEASED entry intact, and the following 64-byte
read returns count=2 type=2 nsid=1 (unpatched: count=0).  For patch 2,
a Reservation Report with NUMD 0x3ffffffe and a 64-byte buffer returns
0x6002 (unpatched: 0x6 plus a 4 GiB allocation warning); the legal
64-byte report still returns 0.  Both patches pass checkpatch --strict
and the combined tree builds with W=1.

Shao Mingyin (2):
  nvmet: reject a short PR log page read without consuming the entry
  nvmet: bound the reservation report to the host transfer length

 drivers/nvme/target/pr.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8

