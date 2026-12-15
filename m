Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1985A606A32D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 09:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yxHyW9SY;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BqT/V025
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KNYtuobKdzz/xFYG/tvHY8UtHcC/zHXWNUbIUJ7pmuc=; b=yxHyW9SY8XLbtW
	IYSYWq+koNmIQkAXhTzWYGzd/mxS+9NyPGhzpDtwHk/TJ51knvxeKY/ijlQ64m3JcpHbdvIVHxy8f
	jeEdvEMxpLF751VyB5UyefJsptA6N1QefnLZi9g9VMNDNqnPGB3ynAD66Zck80rrSYQiscSKAkX0I
	5sQQDQ27Uf2vlz1SnWkG3JGp/+vkC6K2fA4M7kHNH2PrIjSZY8dHQwzPaRwwGITbBVfia89j/fx5u
	OCSmlvFiD+AFWjNy2b8TL0UpemQMHoylIWgqqPcsm1IV6a+yufYfM9I04J9kRSp2M5JExHL2ZKQQN
	8fs0zD5iJXel463tH6Bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7lg-0000000GD3u-0Z2L;
	Thu, 17 Dec 2026 09:27:20 +0000
Received: from out-221.mta0.migadu.com ([2001:41d0:1004:224b::dd] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXag-0000000BP3T-1xGP
	for linux-nvme@lists.infradead.org;
	Tue, 15 Dec 2026 18:49:36 +0000
X-Envelope-To: linux-nvme@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=tkPZM8jYzpETnWE+9DgaRbSF9ttsduHbTh2VB/yN0BQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797360569; v=1; x=1797965369;
 b=BqT/V025CHrEATFaoG5ypjH237dsQlg7lCow/sTvM/tpJpzChr9ragaHfHckoxAyLd3kbmbw
 rJrLtUuNyaRj7bW7v3WY9g37dCtaSkv+72RlYhBNCwjA8L//KgcLCeWDD8XiH00nqbHbTlg7LoS
 tRl/emYBzaIKUBKtmm5l/src=
X-Envelope-To: linux-nvme@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 62ff0bc1d206a7b8;
	Tue, 15 Dec 2026 18:49:26 +0000
X-Mizu-Trace-ID: 62ff0bc1d206a7b8
X-Migadu-Flow: FLOW_OUT
Message-ID: <9527b084-2764-42aa-b4be-f56e62e0daef@linux.dev>
Date: Tue, 15 Dec 2026 10:49:08 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v5 01/16] ipv4: introduce CONFIG_IPV4 to decouple
 the IPv4 stack
To: Fernando Fernandez Mancera <fmancera@suse.de>, netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, edumazet@kernel.org,
 pabeni@redhat.com, horms@kernel.org, Chuck Lever <cel@kernel.org>,
 Allison Henderson <achender@kernel.org>, Andy Moreton
 <andy.moreton@amd.com>, "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
 Nagamani PV <nagamani@linux.ibm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Leon Romanovsky <leon@kernel.org>, Zhu Yanjun <zyjzyj2000@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Tony Nguyen
 <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Elad Nachman <eladv6@gmail.com>,
 Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, Ido Schimmel <idosch@nvidia.com>,
 Petr Machata <petrm@nvidia.com>,
 Steen Hegelund <Steen.Hegelund@microchip.com>,
 Daniel Machon <daniel.machon@microchip.com>, UNGLinuxDriver@microchip.com,
 Jiri Pirko <jiri@resnulli.us>, Alex Austin <alex.austin@amd.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Arend van Spriel <arend.vanspriel@broadcom.com>,
 Miri Korenblit <miriam.rachel.korenblit@intel.com>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Alexandra Winter
 <wintera@linux.ibm.com>, Aswin Karuvally <aswin@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>, Varun Prakash <varun@chelsio.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
 David Howells <dhowells@redhat.com>, Marc Dionne <marc.dionne@auristor.com>,
 Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
 Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>,
 Tom Talpey <tom@talpey.com>, Willem de Bruijn <willemb@google.com>,
 Marek Lindner <marek.lindner@mailbox.org>,
 Simon Wunderlich <sw@simonwunderlich.de>,
 Antonio Quartulli <antonio@mandelbit.com>,
 Sven Eckelmann <sven@narfation.org>,
 Nikolay Aleksandrov <razor@blackwall.org>,
 Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
 Phil Sutter <phil@nwl.cc>, Mat Martineau <martineau@kernel.org>,
 Amery Hung <ameryhung@gmail.com>, Alyssa Ross <hi@alyssa.is>,
 linux-rdma@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 linux-arm-kernel@lists.infradead.org, linux-net-drivers@amd.com,
 linux-stm32@st-md-mailman.stormreply.com, linux-wireless@vger.kernel.org,
 brcm80211@lists.linux.dev, brcm80211-dev-list.pdl@broadcom.com,
 linux-nvme@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-scsi@vger.kernel.org, target-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-afs@lists.infradead.org,
 linux-nfs@vger.kernel.org, b.a.t.m.a.n@lists.open-mesh.org,
 bridge@lists.linux.dev, netfilter-devel@vger.kernel.org,
 coreteam@netfilter.org, mptcp@lists.linux.dev, lvs-devel@vger.kernel.org,
 rds-devel@oss.oracle.com, linux-sctp@vger.kernel.org,
 tipc-discussion@lists.sourceforge.net, ipsec@lists.linux.dev,
 linux-security-module@vger.kernel.org
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261213142444.4623-2-fmancera@suse.de>
From: Zhu Yanjun <yanjun.zhu@linux.dev>
In-Reply-To: <20261213142444.4623-2-fmancera@suse.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_104934_854922_05CBD53E 
X-CRM114-Status: GOOD (  20.78  )
X-Spam-Score: -2.1 (--)
X-Mailman-Approved-At: Thu, 17 Dec 2026 01:27:17 -0800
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

在 2026/12/13 6:24, Fernando Fernandez Mancera 写道:
> Historically, the IPv4 protocol has been linked to the core INET
> subsystem. Because shared infrastructure like the TCP/UDP engine,
> routing or INET hashtables live inside net/ipv4/, it has been impossible
> to compile a kernel with only IPv6 support.
> 
> This patch introduces the CONFIG_IPV4 Kconfig symbol, which is set to
> 'def_bool y' for now. This does not allow to completely disable the
> IPv4 stack yet but it lays the necessary build-system work for that
> goal.
> 
> In addition, multiple subsystems Kconfig symbols across networking
> features like tunnels, drivers and filesystems have been adjusted to
> depend on IPv4. Keep on mind that follow-up work is required to convert
> the Kconfig symbol to bool and remove the dependency on IPv4 where it
> makes sense.
> 
> Acked-by: Chuck Lever <cel@kernel.org>
> Acked-by: Allison Henderson <achender@kernel.org> # rds
> Acked-by: Andy Moreton <andy.moreton@amd.com> # sfc
> Acked-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>  # mptcp
> Reviewed-by: Nagamani PV <nagamani@linux.ibm.com> # s390
> Signed-off-by: Fernando Fernandez Mancera <fmancera@suse.de>
> ---
>   drivers/infiniband/Kconfig                    |  2 +-
>   drivers/infiniband/sw/rxe/Kconfig             |  2 +-
>   drivers/net/Kconfig                           | 23 ++++++++++---------
>   drivers/net/ethernet/chelsio/Kconfig          |  2 +-
>   drivers/net/ethernet/intel/Kconfig            |  2 ++
>   drivers/net/ethernet/marvell/prestera/Kconfig |  1 +
>   .../net/ethernet/mellanox/mlx5/core/Kconfig   |  2 +-
>   drivers/net/ethernet/mellanox/mlxsw/Kconfig   |  1 +
>   drivers/net/ethernet/microchip/sparx5/Kconfig |  1 +
>   drivers/net/ethernet/qlogic/Kconfig           |  2 ++
>   drivers/net/ethernet/rocker/Kconfig           |  1 +
>   drivers/net/ethernet/sfc/Kconfig              |  1 +
>   drivers/net/ethernet/stmicro/stmmac/Kconfig   |  1 +
>   drivers/net/ethernet/sun/Kconfig              |  2 +-
>   drivers/net/ethernet/via/Kconfig              |  1 +
>   drivers/net/ppp/Kconfig                       |  1 +
>   .../broadcom/brcm80211/brcmfmac/Kconfig       |  1 +
>   drivers/net/wireless/intel/iwlwifi/Kconfig    |  1 +
>   drivers/nvme/host/Kconfig                     |  2 +-
>   drivers/nvme/target/Kconfig                   |  2 +-
>   drivers/s390/net/Kconfig                      |  1 +
>   drivers/scsi/cxgbi/cxgb3i/Kconfig             |  2 +-
>   drivers/scsi/cxgbi/cxgb4i/Kconfig             |  2 +-
>   drivers/target/iscsi/Kconfig                  |  2 +-
>   drivers/target/iscsi/cxgbit/Kconfig           |  2 +-
>   fs/Kconfig                                    |  1 +
>   fs/afs/Kconfig                                |  2 +-
>   fs/nfs/Kconfig                                |  2 +-
>   fs/nfsd/Kconfig                               |  2 +-
>   net/Kconfig                                   | 12 ++++++----
>   net/batman-adv/Kconfig                        |  6 ++---
>   net/bridge/Kconfig                            |  2 +-
>   net/bridge/netfilter/Kconfig                  |  3 ++-
>   net/ipv4/Kconfig                              | 21 ++++++++++++++---
>   net/ipv4/Makefile                             | 21 ++++++++---------
>   net/ipv4/netfilter/Kconfig                    |  2 +-
>   net/ipv6/Kconfig                              | 17 ++++++++++----
>   net/ipv6/netfilter/Kconfig                    |  2 +-
>   net/l2tp/Kconfig                              |  2 +-
>   net/mptcp/Kconfig                             |  2 +-
>   net/netfilter/Kconfig                         |  2 +-
>   net/netfilter/ipset/Kconfig                   |  2 +-
>   net/netfilter/ipvs/Kconfig                    |  2 +-
>   net/rds/Kconfig                               |  1 +
>   net/rxrpc/Kconfig                             |  2 +-
>   net/sched/Kconfig                             |  2 +-
>   net/sctp/Kconfig                              |  2 +-
>   net/smc/Kconfig                               |  2 +-
>   net/sunrpc/Kconfig                            |  2 +-
>   net/tipc/Kconfig                              |  1 +
>   net/xfrm/Kconfig                              | 10 ++++++--
>   security/smack/Kconfig                        |  1 +
>   52 files changed, 120 insertions(+), 66 deletions(-)
> 
> diff --git a/drivers/infiniband/Kconfig b/drivers/infiniband/Kconfig
> index 086195758a8a..e9302002b6ea 100644
> --- a/drivers/infiniband/Kconfig
> +++ b/drivers/infiniband/Kconfig
> @@ -3,7 +3,7 @@ menuconfig INFINIBAND
>   	tristate "InfiniBand support"
>   	depends on HAS_IOMEM && HAS_DMA
>   	depends on NET
> -	depends on INET
> +	depends on INET && IPV4
>   	depends on !ALPHA
>   	select DMA_SHARED_BUFFER
>   	select IRQ_POLL
> diff --git a/drivers/infiniband/sw/rxe/Kconfig b/drivers/infiniband/sw/rxe/Kconfig
> index 1ed5b63f8afc..e4272f863944 100644
> --- a/drivers/infiniband/sw/rxe/Kconfig
> +++ b/drivers/infiniband/sw/rxe/Kconfig
> @@ -1,7 +1,7 @@
>   # SPDX-License-Identifier: GPL-2.0-only
>   config RDMA_RXE
>   	tristate "Software RDMA over Ethernet (RoCE) driver"
> -	depends on INET && PCI && INFINIBAND && 64BIT
> +	depends on INET && IPV4 && PCI && INFINIBAND && 64BIT
>   	depends on INFINIBAND_VIRT_DMA
>   	select NET_UDP_TUNNEL
>   	select CRC32
For RDMA_RXE

Reviewed-by: Zhu Yanjun <yanjun.zhu@linux.dev>

ZhuYanjun
> diff --git a/drivers/net/Kconfig b/drivers/net/Kconfig
> index cb4d4bb87afc..cfee984cbc64 100644
> --- a/drivers/net/Kconfig
> +++ b/drivers/net/Kconfig
> @@ -40,7 +40,7 @@ if NET_CORE
>   
>   config BONDING
>   	tristate "Bonding driver support"
> -	depends on INET
> +	depends on INET && IPV4
>   	depends on TLS || TLS_DEVICE=n
>   	help
>   	  Say 'Y' or 'M' if you wish to be able to 'bond' multiple Ethernet
> @@ -73,7 +73,7 @@ config DUMMY
>   

