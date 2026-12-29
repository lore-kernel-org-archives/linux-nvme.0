Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 456FE606A683
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 18:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4ato71Vk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZEsBhF7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/eaalX5WUtzGDV8jbonGdnWLgASR2Smw3LoppPbSP3Y=; b=4ato71VkxoNGdP
	mKTQcULH+XAuj5tTM73++1qsWPw2mnnj/iGtqpFNp3jdvDIS8QXa2elXfqehwWAJvsT1ecoSS1OMV
	TacxY68SaVtY4igJnF5EcA1wt8GyV1oZDS2Q/hw1OUcWiUzZAmsl0iUrQn4TaQB8l/jLIShCpdT2t
	uDB1T5qqHqGDJRsRRq8rnSKdis4J3Jvzm3wYWtOfZLSGvhJ+B+T9EexWyV5rhJFOCLYQsSOHOEiiY
	AyxY6GZ1VF7jxryd4jfe0MnQvJlZWRrysLr2l/X4uU8sI72Kj5ZX0LuTor2aRrcnBPN/14qoleHCY
	RGDey3lNmrXxvp0RWT6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xicPd-00000004S3z-11EI;
	Tue, 29 Dec 2026 18:59:09 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xicPb-00000004S3f-3qXh
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 18:59:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 520104143E;
	Tue, 29 Dec 2026 18:59:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A3D71F000D9;
	Tue, 29 Dec 2026 18:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798570747;
	bh=/eaalX5WUtzGDV8jbonGdnWLgASR2Smw3LoppPbSP3Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=KZEsBhF7/Dcn02GqjbP35jjIbUs0Hbe7Vg+YD8ofGquHHVotAbQW6LAbcg1ujdehl
	 BK4G+aCMjqiYrsRiz0pyTJ56MGYKLsoxFYpfecysEZtALo1p6OvsyEXyZqsuPOfKtS
	 q/Izk4j93iyjEHYJFuHyO68nYX4ryRit6eDUQWU8xlUFCNAYqZkrpBiTGGqH23XakM
	 9zHwb0filpi5hftPUm55tzDbuQ0NN1gzylzMX/yLReYdQym1w2rLCMMBisOJxSYxle
	 26FJKdeHVs8u/Y+sUACfdsu9XSHzJl58yH5OzFBfd311bT7wxIQqCjXxBdUY8otgtr
	 cbTUph2zwYhVQ==
Message-ID: <88309c53-d0c2-42dd-8a22-b4632e5ab009@kernel.org>
Date: Tue, 29 Dec 2026 12:59:04 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] ACPI: PM: Honour StorageD3Enable for devices below
 VMD
Content-Language: en-US
To: Szymon Durawa <szymon.durawa@linux.intel.com>,
 "Rafael J . Wysocki" <rafael@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Len Brown <lenb@kernel.org>, Lukas Wunner <lukas@wunner.de>,
 Nirmal Patel <nirmal.patel@linux.intel.com>, linux-acpi@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261228231133.337933-1-szymon.durawa@linux.intel.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261228231133.337933-1-szymon.durawa@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/28/26 17:11, Szymon Durawa wrote:
> Storage devices below Intel VMD have no ACPI companion of their own, so
> acpi_storage_d3() ignores the StorageD3Enable property that firmware
> puts on the VMD controller, and the drives stay in D0 in s2idle.
> 
> Patch 2 reads the property from the companion of pci_real_dma_dev().
> Patch 1 adds a !CONFIG_PCI stub for it, so patch 2 needs no #ifdef.
> Patch 2 depends on patch 1, so it would be easiest to take both through
> the ACPI tree.
> 
> Szymon Durawa (2):
>    PCI: Add pci_real_dma_dev() stub for CONFIG_PCI=n
>    ACPI: PM: Honour StorageD3Enable of the DMA device for devices below
>      VMD
> 
>   drivers/acpi/device_pm.c | 11 ++++++++++-
>   include/linux/pci.h      |  5 +++++
>   2 files changed, 15 insertions(+), 1 deletion(-)
> 
> 
> base-commit: 7161004595a766697526af856704f9cebad77ff6

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>

