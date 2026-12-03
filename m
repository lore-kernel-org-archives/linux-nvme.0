Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1987606A339
	for <linux-nvme@archiver.kernel.org>; Thu,  3 Dec 2026 10:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cudJqOqi;
	dkim=pass (1024-bit key) header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=TcIZ2pld;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=KeTXxaRW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:MIME-Version:References:In-Reply-To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z2TOPrhGkWopC86AyU+Eqi4NExApOd3YZNqJlPKkQ/g=; b=cudJqOqiPge7LOB84N7mCfakdS
	QTlVhacvy5VCYFlMEIR3lC41L3BWqWIDXTb7xNqAbzwJmfqAHtRHQ7GMYt7nhIwNRSWkUk85qms4J
	2oeQU3tKfmfIHCDJ/G81Q/8PwwnMyaL/kUBlfQrJ8wzjyYIlxBq6oZrfhMG0z9ArOB0vL/QEzKgVt
	Eeqp0yOeV/KKA9eKIYSGEGtvCY4qNjYAgcE9G66wgcc3897W6TbDnxRc2fRVf1R9xKUod5RTkzdpX
	9jPWQLPigEHjxgafJvVDx/Oljc8VGSaG66SHSkqDX902tUK6RXB2u/QeNWHEvwn9lJ+iYQlMtvUxy
	S41DPhsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ47D-0000000EAkl-2DoE;
	Thu, 03 Dec 2026 10:32:39 +0000
Received: from cluster-r.mailcontrol.com ([116.50.60.190])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ47A-0000000EAjB-3MFU
	for linux-nvme@lists.infradead.org;
	Thu, 03 Dec 2026 10:32:39 +0000
Received: (from mailcontrol@localhost)
	by rly08r.srv.mailcontrol.com (MailControl) with ESMTP id 6B3AWZxh3361723
	for linux-nvme@lists.infradead.org; Thu, 3 Dec 2026 10:32:35 GMT
Received: from rly08r.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B3AWREI3360870
	(TLS bits=256 verify=OK)
	for linux-nvme@lists.infradead.org; Thu, 03 Dec 2026 10:32:35 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly08r.srv.mailcontrol.com (MailControl) id 6B3AWRee3360867
	for linux-nvme@lists.infradead.org; Thu, 3 Dec 2026 10:32:27 GMT
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by [10.82.0.118] (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B3AWPd33360716
	(TLS bits=256 verify=OK)
	for linux-nvme@lists.infradead.org; Thu, 03 Dec 2026 10:32:27 +0000 (UTC)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f045e399acso130393575ad.2
        for <linux-nvme@lists.infradead.org>; Thu, 03 Dec 2026 02:32:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796293945; cv=none;
        d=google.com; s=arc-20260327;
        b=LL7Z2yEVPBLLMfpuubqZVzUOJpRjFfVS2OT273U+/S/QjmRTCIfp+zgHanZeolNdNN
         1YsT4FKLzdQdTUjEatTbz6LtDYu9LsuJCUadOllPI52xJ6+sIa+PP4zp/+YQHIQFjcJG
         5sAWFSZXbRAxOI8SJxNqvCfpWmLiqrP9QP8bNUjDF93a3HMlbVfb9nTcm2mf1xf8tAEx
         oSouGdgA2XKdOJIB74SjiFO0LIQHyTOdYboaKflSZgPgrG53wqEtX72iDtZJa6X6HY6N
         9MYNV4r6PvggT4wINIwDfdJmpqDAfnHldvDEToUCuS01kbeNFeZ6nIubmZ+AyQzUe92P
         iOzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=Z2TOPrhGkWopC86AyU+Eqi4NExApOd3YZNqJlPKkQ/g=;
        fh=MxpkFCfVKm5OM5Sgx/NMblxEF8e0xAofaUy4he8JcSI=;
        b=dNm3rosj+u6c1OVE3Q+BikA0yFVrNxdheb4uMtAhbqsMvULbgQm+ZZPMczkqXVFfDe
         lNatyPVPzl9lOudvUbx0RMnGE+iyxRDrqaRSw09fWFSebyxORD36YfkpExIZSrkCVHCA
         k4P7mSUawA/ZwuJo+XRZ/cWFypPq26JbGGWN+hWjh48IOzDP6SvU0hgFf6Xhzv0WELrU
         YGkb1BhYhMs0N37CxTvvbD1622KbUjXPbVch8QPMM8blI9xaHZX5RP2fdONbB9f+1vjC
         U0QlxZ12n442tUchS1Icujr8kbwS311AC09scuTtDZhNuxj7kMs/pIuBetwDjRd4hJb5
         eLjQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linecorp.com; s=google; t=1796293945; x=1796898745; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z2TOPrhGkWopC86AyU+Eqi4NExApOd3YZNqJlPKkQ/g=;
        b=TcIZ2pldX6ndW62p9lochqmdH3He+AB77XGy0gowt5MVcZbVgWLXXnqyrE2yWDBBUD
         zf4WuAv8El6QCPMCM9iR0O54be0RtCSp8+GXq1ZD4Bgo6939vTMehc5rtbalZ/D3zb91
         uzhap/aaCrJiV7r3roBOOJpnz5sETUiVip+ro=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293945; x=1796898745;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z2TOPrhGkWopC86AyU+Eqi4NExApOd3YZNqJlPKkQ/g=;
        b=Itn3PE8wZECf3+/S9riYpZ46ln/vYDtOgotkroABb2Yfwbkm4AxvQxJfqmeBJYV3IT
         s0Z9dfCl+faySRU6mWEXQDA6OJ4bULAu0U6DYb/KUdj/mPqJxFT9d6mQkznjXeFHMUTO
         IO6dKcVttXKqfefClnAP4KW7LODFUAMI/C3/s0UqaPoHT9YbkN2yBWdO/UuzZnfDAvNw
         T2f+1vMiTGVC4QSQvaoRCF4OlrJXg5yHbFfeSDtx2eMpRx3OfFjIM13cFfByJqXwjqPh
         bX5AUDoRUy2YAaQb0BVXp5NTTtC0GKt4p29CRTxZde0Yu9wDDHpjupCc13qUxm/I8x+k
         VasA==
X-Gm-Message-State: APuU4Z9NoK2qyj8GZV2/0zXEBmvijA5ikbkPZ4G1gF2oLUQCjSNXvAwA
	yaR72NnO0DVdzMom9dEmIUPoG36kduNnhUg1RDqlYx1u8YHDZJ9bC/cfwWVxkpVRUAl2T50aRWS
	7Ddbc8oiwLbmEZwJd9YOk3VluF05l4KOIkh5rT5mYO133+0MbtDTMsbv6OhDtQV+Nu0hJYzi+uK
	YWQCTF8zRPgeBpd4SLSafHxL3fYZMf7al2fHTZYZn0xi5Xx/o+xOYdoB5xmcrcCT9aQoOpEA==
X-Gm-Gg: AZFdTZfYy8sNJTCO/VSN0DMIRvHP8rFgenQaPnrl9dmIx4wg7CIkd2I0bq0uiwEBmo0
	G/RoVGEkpe6+/J8rEQC+2z+bwLYdEIBuXTLy+nM/uUZ7qMUUccudPl9Ap4OAZxs3NPss3621JPz
	Bba9Le2TGKrkHIaCqBM4sAgO+AeXUDTjTB/BCN+tmf+NkE4YalLdM0wpKC
X-Received: by 2002:a17:903:1c3:b0:2f0:41c7:9a3c with SMTP id d9443c01a7336-2f041c7b2ebmr465593505ad.8.1796293944826;
        Thu, 03 Dec 2026 02:32:24 -0800 (PST)
X-Received: by 2002:a17:903:1c3:b0:2f0:41c7:9a3c with SMTP id
 d9443c01a7336-2f041c7b2ebmr465593265ad.8.1796293944461; Thu, 03 Dec 2026
 02:32:24 -0800 (PST)
Received: from 345703897596 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 02:32:24 -0800
From: Kenta Akagi <kenta.akagi@linecorp.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com>
References: <CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 02:32:24 -0800
X-Gm-Features: Aa3M54p5TbcZ5X6XhE8WfscIdMbk0794bFEMm_LZ0TbN2B0JhIIwa9_ukMhHVUY
Message-ID: <CAHAfc0e9QXPknL+safsVFdvcEFA+Q2F1LN=6fijovzT6E0H55w@mail.gmail.com>
Subject: [PATCH 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
        gerencia@idkmanager.com, mlombard@arkamax.eu,
        Kenta Akagi <kenta.akagi@linecorp.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-MailControlDKIMCheck: cGFzcyBsaW5lY29ycC5jb20gW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5NjI5Mzk1NDpGUEtleTEucHJpdjpH9ZTb8KzDOfEM3njH/dGGMVrMa75vYNJdqV8YA4qKo4M0tJ7N9X4yHmpAbCJWFdpqR+0WM/aTIfiaDsK8847Vz9KeI5bkAH+EBiD5ES/yhS7HU2IeKHyKwxIrU9b68I0Qi3cm610YEcLJM2eSXXwd7YObd2ILEniyGMa06oyME0/+BOv82DYkSMNRyYPZDmyRt96C8aAoYCUKDgnPktg/8q0Yp8USm0ox/MLWYjiM9uuAO3lT5sXJJRMj8PUQ1RFrxVH8RUhdfIGGneZLq+nFXJmFskFxNpuxLVwdKeRAZYzfv8gUZ+ItQkQNMe3zMdsyfWm/psKoXiq4LGeJJmHJ
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 209.85.214.198
X-Mailcontrol-Refers-To: 6B3AWREI3360870
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=from:in-reply-to:references:mime-version:date:message-id:subject:to:cc:content-type; s=fpkey82084-1; bh=Z2TOPrhGkWopC86AyU+Eqi4NExApOd3YZNqJlPKkQ/g=; b=KeTXxaRWIS+LnXHqSVRO5yXXbo5KxI8D4fQcM8Up+HB2uOJFnnXiUdz/S9Vt7JBZEzHDn+w7Ffp/xJ/pwTZeKUDSVMLKlk9IzAfzVnb6XVSsk7R+be2WwkRh9ezPMPmVi+EkA8nqAlrV9gYnmD6DuYOwA4UK6vczu0twRaH9TV+RIlQ82+aE4CEqhsr+7aiTlsPQ5WD37YouJShORLqzCnwrVYaaXLCEsPLLR03HnsA4p+HdQitOkp30JNtQ92E8QJKu7yacbhYUCQ4FaloAVe6YotqALx20NIxOwCfsZ3kEIM5EB9vofht5j2yND4Dch8RY7xSccMBRJiXJnA7fyw==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_023237_494145_8E2876F1 
X-CRM114-Status: GOOD (  13.36  )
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

Commit 4a3f00262a04 ("nvmet-tcp: bound SGL data length before allocating
command buffers") added a command-wide SGL length check before buffer
allocation. The check rejects lengths above NVMET_TCP_MAXH2CDATA,
currently 4 MiB. ICResp MAXH2CDATA only limits the data in each H2CData
PDU; it does not advertise a maximum command transfer size.

However, nvmet-tcp does not provide get_mdts, so Identify Controller
reports MDTS=0 (no maximum transfer size) by default. An initiator can
therefore submit commands transferring more than 4 MiB, which the target
rejects with NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR.

Provide an nvmet-tcp get_mdts callback returning NVMET_TCP_MAX_MDTS,
set to 10. With the current CAP.MPSMIN of zero, this advertises 4 MiB.
The existing allocation protection and per-PDU limits are unchanged.

MDTS and MAXH2CDATA describe different limits, but nvmet_tcp_map_data()
also uses NVMET_TCP_MAXH2CDATA as a command-wide allocation limit.
Match the advertised MDTS to this existing limit so initiators avoid
submitting commands that the target rejects.

MDTS enforcement remains a follow-up. Passthrough is unchanged:
nvmet_passthru_override_id_ctrl() may report MDTS > 10, but no failure
has been reproduced.

Fixes: 4a3f00262a04 ("nvmet-tcp: bound SGL data length before
allocating command buffers")
Reported-by: Alfonso Kuen <gerencia@idkmanager.com>
Link: https://lore.kernel.org/linux-nvme/20260829013900.10392-1-gerencia@idkmanager.com/
Cc: stable@vger.kernel.org
Signed-off-by: Kenta Akagi <kenta.akagi@linecorp.com>
---
 drivers/nvme/target/tcp.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index c70804efb853..6507ebc3b5ac 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -24,6 +24,7 @@
 #include "nvmet.h"

 #define NVMET_TCP_DEF_INLINE_DATA_SIZE	(4 * PAGE_SIZE)
+#define NVMET_TCP_MAX_MDTS		10 /* 4 MiB with CAP.MPSMIN == 0 */
 #define NVMET_TCP_MAXH2CDATA		0x400000 /* 4 MiB arbitrary limit */
 #define NVMET_TCP_BACKLOG 128

@@ -2301,6 +2302,11 @@ static ssize_t nvmet_tcp_host_port_addr(struct
nvmet_ctrl *ctrl,
 			(struct sockaddr *)&queue->sockaddr_peer);
 }

+static u8 nvmet_tcp_get_mdts(const struct nvmet_ctrl *ctrl)
+{
+	return NVMET_TCP_MAX_MDTS;
+}
+
 static const struct nvmet_fabrics_ops nvmet_tcp_ops = {
 	.owner			= THIS_MODULE,
 	.type			= NVMF_TRTYPE_TCP,
@@ -2312,6 +2318,7 @@ static const struct nvmet_fabrics_ops nvmet_tcp_ops = {
 	.install_queue		= nvmet_tcp_install_queue,
 	.disc_traddr		= nvmet_tcp_disc_port_addr,
 	.host_traddr		= nvmet_tcp_host_port_addr,
+	.get_mdts		= nvmet_tcp_get_mdts,
 };

 static int __init nvmet_tcp_init(void)
-- 
2.51.2

