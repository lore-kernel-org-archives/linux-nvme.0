Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907E0606A68E
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 08:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AQUtN1NB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GwcHJhaiNdPPUPpypecUpa7pYTWbc0YD5pNg9774d8I=; b=AQUtN1NBVmvlsj
	bTjer2grfEzpI6akFBkpqXisxeLm2X3sRVhYUcTqOZiexOYqZMG1xz4//Gy3bsLauTMLizrKVDJL1
	tZbpenVZ6GA1EVwwd54kYZkvGg0pDJvlgrPw39dSW10H9iP09PH8brPbomXjhP+UY6Nmv9tJRzIEM
	sc2n5T7z4tkYO8OnIle3OlvZhrQURMde/AHjxEa2akd8Mfp3AjEQ4aIjfLSP2ICEKhWa8yMlrXI8D
	K49MD3X8cTp1eIexcoSU9KPMmo9aIg0qsU2+SXQqEEHF49eM0W8E0D40TN67y6h630tovckfLfa2D
	PLuZRIt8feFTji0efm5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSXC-00000003bWC-3zIT;
	Tue, 29 Dec 2026 08:26:18 +0000
Received: from out28-169.mail.aliyun.com ([115.124.28.169])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSX9-00000003bVg-2RhW
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 08:26:17 +0000
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.8744068|0.4389807;CH=green;DM=|SPAM|false|;DS=CONTINUE|ham_regular_dialog|0.109577-0.00665148-0.883771;FP=7591655669045236726|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045023102;MF=liaoxuan@open-hieco.net;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kYN9ox7_1798532764;
Received: from 172.25.20.248(mailfrom:liaoxuan@open-hieco.net fp:SMTPD_---.kYN9ox7_1798532764 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 16:26:07 +0800
Message-ID: <69550110-2b0c-42ad-85dc-4e55e4cab8b8@open-hieco.net>
Date: Tue, 29 Dec 2026 16:26:04 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: =?UTF-8?B?UmU6IOWbnuWkje+8mltQQVRDSCAxLzNdIG52bWU6IEFkZCBhZGFwdGl2?=
 =?UTF-8?Q?e_PCIe_link_rate_switching_function?=
To: Keith Busch <kbusch@kernel.org>
Cc: axboe <axboe@kernel.dk>, hch <hch@lst.de>, sagi <sagi@grimberg.me>,
 linux-nvme <linux-nvme@lists.infradead.org>,
 linux-kernel <linux-kernel@vger.kernel.org>,
 default avatarZheng Tan <tanzheng@kylinos.cn>
References: <cover.1790134954.git.liaoxuan@open-hieco.net>
 <85a11a4085d04a2823c04059702630cf34abf6d4.1790134954.git.liaoxuan@open-hieco.net>
 <auoxH197kQfUJGaE@kbusch-mbp>
 <34801e0a-5d66-47c4-9844-7844363072fe.liaoxuan@open-hieco.net>
 <auzfs1qAOkXm8i2W@kbusch-mbp>
Content-Language: en-US
From: Xuan Liao <liaoxuan@open-hieco.net>
In-Reply-To: <auzfs1qAOkXm8i2W@kbusch-mbp>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_002615_792539_E4DB722A 
X-CRM114-Status: GOOD (  15.27  )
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/6/2026 3:57 AM, Keith Busch wrote:
> On Thu, Nov 05, 2026 at 01:50:21PM +0800, 廖煊 wrote:
>> However, L1 is entered only when the link is completely idle (no
>> pending transactions). During active but low-utilization I/O, the link
>> cannot enter L1 and typically stays trained at its maximum rate. This
>> patch targets exactly that window: it dynamically downgrades the link
>> rate to the minimum sufficient for the current traffic, and upgrades
>> back to maximum when load rises.
> ASPM operates on microsecond idle periods, so a lightly used link spends
> most of its time detected as idle. Your threshold only selects the lower
> rate below roughly 1.5MB/s on a Gen4 x4 link, which is essentially idle
> where L1 would kick in more readily. Do you have shareable numbers that
> show a real power benefit beyond ASPM?
>
>> So the two mechanisms cover different link conditions and are
>> complementary rather than conflicting: ASPM L1 handles the idle link,
>> while this patch handles the active-but-underutilized link.
> I don't think this kind of policy belongs in the kernel, much less in
> the nvme driver. There are mechanisms for user space to control this,
> though: the bwctrl cooling device lets user space set the link speed,
> and diskstats provide utilization. A user space daemon can implement
> this without kernel changes.
>
> If you don't want to tie this to the PCIe thermal subsystem, maybe the
> current_link_speed attribute could add a writeable callback instead?
Thank you for the careful review and for pointing out the ASPM
interaction. It is a valid concern, so I did some measurements
to quantify the benefit beyond ASPM. Please find the summary below:

1. Server scenario
Many commercial U.2 NVMe drives do not support ASPM at all. On
such drives, switching four Gen5 x4 NVMe devices from Gen5 to
Gen1 saves more than 5 W, which addresses the power saving gap
for devices where ASPM cannot be enabled.

What's more, for drives that do support ASPM, enabling the rate switching on
top of ASPM saves an additional ~0.7 W.

2. Workstation / PC scenario
On desktop platforms with ASPM-capable NVMe drives, enabling the
rate switching on top of ASPM saves an additional ~1 W.

The measured power benefits are summarized below:

Scenario | ASPM Only | Rate Switching Only  | ASPM + Rate Switching
Server   |    6.74 W   |  5.59 W              |  7.50 W
PC       |  4.09 W   |  4.05 W              |  5.14 W

The data shows the feature provides a real power benefit beyond
ASPM, both for drives without ASPM support and as an additional
saving on top of ASPM.

Thanks,
Liao Xuan

