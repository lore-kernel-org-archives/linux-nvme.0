Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6816A606A32F
	for <linux-nvme@archiver.kernel.org>; Thu,  3 Dec 2026 10:32:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Eu2a63EI;
	dkim=pass (1024-bit key) header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=Zvtfhhh3;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=QXuTfu68
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:MIME-Version:From:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=m+zvIHLZMge1f7UN4R5O5PKQN3ve7ijjGl9cTE40e9o=; b=Eu2a63EIM7YDLRbTLhHc5xUPFu
	CdPRB4WxcRF3CXVuW5RNzMrTvcDFuAVcjUaRY4ogwIO53k1KGb01QUmgYU0TUQqQ7uHAEEGplv7LY
	MHAkbEr6cwtiydZGfMEici3c7yv710gGK+n9ZhPKA5q/hkDUB4Det+L696sE21Vd76cBl/CokQ108
	WAlL/z+5vTcnSeyNnyxgTCWD8S9iTj+AJCd7coWNN9f+zyTmAT6eS8tOFMRAi87DTmW5RQyIG1tXZ
	a5xW8IEy12Cb3a9q3Z7bExzgzjQRA7HMRxqzyBpxpyoFH+QcGfskalWUacCnV97wtjuupYAKuVFdv
	04pIeksQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ47A-0000000EAjO-1n2h;
	Thu, 03 Dec 2026 10:32:36 +0000
Received: from cluster-r.mailcontrol.com ([116.50.60.190])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ475-0000000EAh6-236g
	for linux-nvme@lists.infradead.org;
	Thu, 03 Dec 2026 10:32:35 +0000
Received: (from mailcontrol@localhost)
	by rly01r.srv.mailcontrol.com (MailControl) with ESMTP id 6B3AWQrT1247277
	for linux-nvme@lists.infradead.org; Thu, 3 Dec 2026 10:32:26 GMT
Received: from rly01r.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B3AWJQH1245687
	(TLS bits=256 verify=OK)
	for linux-nvme@lists.infradead.org; Thu, 03 Dec 2026 10:32:26 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly01r.srv.mailcontrol.com (MailControl) id 6B3AWJif1245681
	for linux-nvme@lists.infradead.org; Thu, 3 Dec 2026 10:32:19 GMT
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by [10.82.0.111] (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B3AWH0Y1245442
	(TLS bits=256 verify=OK)
	for linux-nvme@lists.infradead.org; Thu, 03 Dec 2026 10:32:19 +0000 (UTC)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b45655b428so14494763a91.0
        for <linux-nvme@lists.infradead.org>; Thu, 03 Dec 2026 02:32:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796293937; cv=none;
        d=google.com; s=arc-20260327;
        b=EtnQhzZt8zD6tDQz9NwdDdDfbakPuKh9qDwoEuXHFh7dgbHPgo93d5U1yw59zx3Yt3
         EIc0iPs1obPgU8ARbM8AjAHOytrw1cl9QIVzF0hg5n8fwqrXQOIrTd6txo00iD3c7PNh
         OiHo4i9+taCQnsWVaDyW0/1qYw0YNHB1rnDtOdDEMQ80kDXWZ5CWGY9PgDI9bjKunaY4
         yDh2ICtI65abWPgKyc0sTBZXNt/HrcCTnTaA26P9gWUtBMkYNWuqKGi2SHWl2Y5gCF4m
         tSAZXaxQZNRdSP4iN5e5Jogz/9HHM8t+EbUMWrv+PZ57emtqWh4qF+9l0qX8aGORz09P
         E8Bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=m+zvIHLZMge1f7UN4R5O5PKQN3ve7ijjGl9cTE40e9o=;
        fh=WTCES59yhmj6Pr0OA9Z3yR2eKYXrRe88b5Kj3VQboTI=;
        b=baREECcsvzjcHI8F3r5wYY7MD4DCJgkHIuy2jWNmzInLvOpiSXhr3Z+IEnenJ4xL0C
         TnS3YaO6aML3YvCwD8xQ9+hGgWIJNKfDy+JVgoAoDcHJeUDWnYqHMbOU5EUcUWEjKS+Y
         ACEP6MCemXAFk3NrZSckifFPnm3oRU8GQPM1hgbWzd/1jW7DPr9L+8aFx9iNRUJv95IV
         1X53YxSlEAZ++/k9hgXl+vBJbLV1jlp5cSZydsoKI4eoUYSX4Cq08GWfVc4RyWOBaKY+
         hkpEnochJWE3mv6IgGD1kxZfFyEujhLTJIiN3H9mCXm+wRhGi+CZ2/+12NcLdXbRRdmX
         q17A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linecorp.com; s=google; t=1796293937; x=1796898737; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m+zvIHLZMge1f7UN4R5O5PKQN3ve7ijjGl9cTE40e9o=;
        b=Zvtfhhh3tlYrTTzkE9GYN4AOA2z1nYGIx1FXzcRq6bERDqi5wKA7F8CluugJWXMnNr
         rmWE4hfcTR7wmr1snis/kdjsSNpkBHgnCB2W8r8PVMZDCC+WHUD9NkNfXT1NZE6LSfCD
         CgvvrWiiej+5Jm1je/QY5Li/0VN4tBDKrIf7I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293937; x=1796898737;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=m+zvIHLZMge1f7UN4R5O5PKQN3ve7ijjGl9cTE40e9o=;
        b=d/+UYxNa1RHQYbKZlIpaiOwJzSyLQ51TiWJItBJ1tpb4e8YTSPPVFiAtI/JXtPUwh3
         IwMbGVJczxIdhc4jjXxLptELuWuBtt2LiW4pU+zpz6BZ53YBpE8Y87tqUKbBR7NufbFS
         +5RbfOAdgbnpVw67uj2sX5y4LvQORGelEGrsA4wGpzqZ+nhRfEUxhSOWsB3ZXkMyANZp
         x140CJlJ7PfxSH0hg2Jtr6wM3599x+14Ks8v3ZqJ3DDmFCSH3A3/JkRppaQugsu7pcxA
         5j7OBhFK6LBOojUBcbPIK7/jI4FSzBAkv4zoYaBPX8APiWlNAVvkN3LkLx459gQFK6z3
         1oVg==
X-Gm-Message-State: APuU4Z8VvUqQ/PJReT7AEVA0Q7ahBRaEvcEFXO+qjD82ZDSl1NIQwH1H
	6BSqC7BIdGnjkwVE6TuZplcjkQSDogsR3m9QxBn3EQtZLh/pC/wjGoF2jHF/wb0CUj9FBInftxB
	6/4I0qnnEj34HkmtXZEAqK5SrpbwRw/XDeRrs7D9jQdUCApDCsRbZziuESVvkVV7d8wKSRubUfw
	zqRNvEHYKS00gHZfgkVM1i5ujz8DVGAwCV0uJvR4scDmOXDAKW13U/PK22uAKMChJt3f9EKQ==
X-Gm-Gg: AZFdTZcy/0oU1oX91QxBK9ZmTH0nIrwcqI/GvG9fxvNct33MTYkJU9jdHoeJeEzpB+s
	LubcAI8zq66TO8COGGPRlesiqnjuG87w7/8RefYKzxATxhuhdbjeUnjxEnNqyCpqNUkIR5EJfOQ
	85u+bpMlCIYe/hdhP+xgLuPN3v+X1uplQ6ThiIGeAFXyV8BR7pH7sPs5IMNjI=
X-Received: by 2002:a17:90b:4acc:b0:3ad:ce34:f63c with SMTP id 98e67ed59e1d1-3b41c9e4b1amr45627818a91.30.1796293936577;
        Thu, 03 Dec 2026 02:32:16 -0800 (PST)
X-Received: by 2002:a17:90b:4acc:b0:3ad:ce34:f63c with SMTP id
 98e67ed59e1d1-3b41c9e4b1amr45627800a91.30.1796293936039; Thu, 03 Dec 2026
 02:32:16 -0800 (PST)
Received: from 345703897596 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 02:32:15 -0800
From: Kenta Akagi <kenta.akagi@linecorp.com>
X-Mailer: git-send-email 2.51.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 02:32:14 -0800
X-Gm-Features: Aa3M54pf6EekDOMwegcGlvhwqyz_0CawV3f47bXlK3vcztv55jlLz4kt2_r9_28
Message-ID: <CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com>
Subject: [PATCH 1/2] nvmet-tcp: match the MAXH2CDATA comment to its byte value
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
        gerencia@idkmanager.com, mlombard@arkamax.eu,
        Kenta Akagi <kenta.akagi@linecorp.com>
Content-Type: text/plain; charset="UTF-8"
X-MailControlDKIMCheck: cGFzcyBsaW5lY29ycC5jb20gW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5NjI5Mzk0NjpGUEtleTEucHJpdjon/6gWcuZScdE4fADnslGEaxghyKpIQE+kRK4v+h9yFMf6/IcFgV9gqhnA0Hv5INydFbN4cnd378P8VYIUIewxyQLBNVu8cPEdknDqwKy22Vb+/dl1Q41sJmEq4WBOsdXq03EJtp5pdKsJGmyGdcZMMRtMkjrMbxa0dMWv7Zlq46y9GJw899Uqx5qPcmndUHeCrc+jwVoEx66w/snmDH6Vny53+otKSOvGgEbXElHT5Rb6BOOkoeQ1IQHMreTM063C2LM3Q/XdUx+ahZ478MbZV94AfJkyiRj929EM1Io7wOH00hvnSQ4yTwSFcE5Ar8Yyzkj9Wawcc/FJqawIUJ7k
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 209.85.216.69
X-Mailcontrol-Refers-To: 6B3AWJQH1245687
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=from:mime-version:date:message-id:subject:to:cc:content-type; s=fpkey82084-1; bh=m+zvIHLZMge1f7UN4R5O5PKQN3ve7ijjGl9cTE40e9o=; b=QXuTfu68dogowPcfDZMz5tAnfLoqXtZ5o0jkB7nVxw/l/L/3EKKJCeAiOTNbnqUMXBzpY2a8EtS2sVTRPX3r5naqNb62NNXJSHzne2yBx8LB8dUd2mQT+SsgIsYyHnzGVY3u/v/7/q3Htklyr7fxRVrTUTESVul9OS6e1svnvnqUP+PTgcmhO28QHNOs6EdK1m0Fj1Xq7FPm0RxHkZr2qvfv92f3q9h43gVz9qejQrSohuC2WSnAyvJIoXO3zsJEkati/C8nRPd141JNFOJ8gSjHYH2Q/Aq/2K+9y3pKFPUGxTBhbHWcGTOSCkP+fWKr+p1FE6vhum+w8hldTitQ+w==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_023232_628936_460BA529 
X-CRM114-Status: GOOD (  12.12  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

NVMET_TCP_MAXH2CDATA is 0x400000, or 4 MiB. Update its comment to match
the existing value. The constant and its users are unchanged.

Signed-off-by: Kenta Akagi <kenta.akagi@linecorp.com>
---
 drivers/nvme/target/tcp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index 8a2e0e056131..c70804efb853 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -24,7 +24,7 @@
 #include "nvmet.h"

 #define NVMET_TCP_DEF_INLINE_DATA_SIZE	(4 * PAGE_SIZE)
-#define NVMET_TCP_MAXH2CDATA		0x400000 /* 16M arbitrary limit */
+#define NVMET_TCP_MAXH2CDATA		0x400000 /* 4 MiB arbitrary limit */
 #define NVMET_TCP_BACKLOG 128

 static int param_store_val(const char *str, int *val, int min, int max)
-- 
2.51.2

