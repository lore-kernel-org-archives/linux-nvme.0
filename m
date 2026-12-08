Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9151E606A31D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 09:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P7VveFUT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SuestZH6LuC+LqxlFPmn4POFXBmKKIBzgvfLAwCYEgQ=; b=P7VveFUTD8dWHkze2+TGB5MbaP
	zWTt4OqbVTTKCo9KuCpXlt7Y0G1EIn4hACsbW15xwOhyDfHY+/B4Ev2pAuooWDJDE2Hqk2fmi7gwk
	qT6FdVc+UiiA+OE8SZcjRl3+5tOsDr+gVTPCKEOHv8aKv8LqEp0U0Qbq2fNHCQAH2/QhRSuVnmZ+M
	eSLqljv85HcFvNcJsgBuwDj8m7eY/YnPDrQ/DXpq9FljlHp8vy9x6E6VYN2x7HzxQUPQ6xzsjVYt/
	FPxseMHfY33jbo4htFKYEX3SZXk6Cy7J/lrPCoDew4vH7rpV5JRwOFAzKXNGJi83/FguNmH2qeAMW
	fqqhrG1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarJc-00000008b0W-0y69;
	Tue, 08 Dec 2026 09:16:52 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarJX-00000008azn-49tq
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 09:16:50 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 0E71068CFE; Tue,  8 Dec 2026 10:16:44 +0100 (CET)
Date: Tue, 8 Dec 2026 10:16:43 +0100
From: Christoph Hellwig <hch@lst.de>
To: Kenta Akagi <kenta.akagi@linecorp.com>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Ibrahim Hashimov <security@auditcode.ai>,
	Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, gerencia@idkmanager.com,
	mlombard@arkamax.eu, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
Message-ID: <20261208091643.GC1483@lst.de>
References: <20261207102116.70518-1-kenta.akagi@linecorp.com> <20261207102116.70518-2-kenta.akagi@linecorp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207102116.70518-2-kenta.akagi@linecorp.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_011649_091633_C42491C6 
X-CRM114-Status: GOOD (  23.22  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 07:21:16PM +0900, Kenta Akagi wrote:
> Commit 4a3f00262a04 ("nvmet-tcp: bound SGL data length before allocating
> command buffers") added a command-wide SGL length check before buffer
> allocation. The check rejects lengths above NVMET_TCP_MAXH2CDATA,
> currently 4 MiB. ICResp MAXH2CDATA only limits the data in each H2CData
> PDU; it does not advertise a maximum command transfer size.
> 
> However, nvmet-tcp does not provide get_mdts, so Identify Controller
> reports MDTS=0 (no maximum transfer size) by default. An initiator can
> therefore submit commands transferring more than 4 MiB, which the target
> rejects with NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR.
> 
> Provide an nvmet-tcp get_mdts callback returning NVMET_TCP_MAX_MDTS,
> set to 10. With the current CAP.MPSMIN of zero, this advertises 4 MiB.
> The existing allocation protection and per-PDU limits are unchanged.
> 
> MDTS and MAXH2CDATA describe different limits, but nvmet_tcp_map_data()
> also uses NVMET_TCP_MAXH2CDATA as a command-wide allocation limit.
> Match the advertised MDTS to this existing limit so initiators avoid
> submitting commands that the target rejects.
> 
> MDTS enforcement remains a follow-up. Passthrough is unchanged:
> nvmet_passthru_override_id_ctrl() may report MDTS > 10, but no failure
> has been reproduced.
> 
> Fixes: 4a3f00262a04 ("nvmet-tcp: bound SGL data length before allocating command buffers")
> Reported-by: Alfonso Kuen <gerencia@idkmanager.com>
> Link: https://patch.msgid.link/20260829013900.10392-1-gerencia@idkmanager.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Kenta Akagi <kenta.akagi@linecorp.com>
> Reviewed-by: Alfonso Kuen <gerencia@idkmanager.com>
> ---
> v1: https://lore.kernel.org/linux-nvme/CAHAfc0e9QXPknL+safsVFdvcEFA+Q2F1LN=6fijovzT6E0H55w@mail.gmail.com/
> No changes from v1, except for the trailers.
> ---
>  drivers/nvme/target/tcp.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
> index b649eb61cb7b..d2c1a91a3352 100644
> --- a/drivers/nvme/target/tcp.c
> +++ b/drivers/nvme/target/tcp.c
> @@ -25,6 +25,7 @@
>  #include "nvmet.h"
>  
>  #define NVMET_TCP_DEF_INLINE_DATA_SIZE	(4 * PAGE_SIZE)
> +#define NVMET_TCP_MAX_MDTS		10 /* 4 MiB with CAP.MPSMIN == 0 */
>  #define NVMET_TCP_MAXH2CDATA		SZ_4M

Can we please calculate the NVMET_TCP_MAX_MDTS based off
NVMET_TCP_MAXH2CDATA?  And also add comment on why they are set to
the same value based on your commit message?


