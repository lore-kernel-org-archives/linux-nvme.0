Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F54606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 15:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fgTCkUjr;
	dkim=pass (2048-bit key, unprotected) header.d=arkamax.eu header.i=@arkamax.eu header.a=rsa-sha256 header.s=mail1 header.b=UsGyi6pW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:From:
	Subject:Cc:To:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X+J5mfUczNwdyRSl+iarTyuXKdU41pQDTktGFst08jM=; b=fgTCkUjrf9GPT0
	p0/bu5aQQzczeTBqc1gyo9yhS+1w9FEsgNo/BEbsvrFlwctPfmXfnZVPdk4LPJnu5nGM1TAuOTGmb
	77foMFnlJGADCn3ibfsgtxf8rdG5dfnqJRUSNBgH7f8VxGD/M5jyYQcEqPdqJfFYY8TygwRwiBt/t
	YcZU6koZNbwgNvwNWst2GkFlBTj213y2DIoBbbx7VsAd0c+Jv32MnPXOd4L7kcmsWtj2JBFPmL4b9
	rDvGiTZMlNLnOh7HTOZSBFjZCCO5CfPER4h9QmTpZDUTEfPBTR6YfGhK4HpJvvkuN9gRTHYUiyAuP
	vUrLiSS/Qy5sMbuwaesA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrLI-0000000EFUP-01Rx;
	Wed, 16 Dec 2026 15:55:00 +0000
Received: from 128-116-240-228.dyn.eolo.it ([128.116.240.228] helo=arkamax.eu)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrLF-0000000EFTu-1OQA
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 15:54:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; s=mail1; bh=kTCUvEczrrKzv1
	wGGV9EmY6Lirw4NS56xy/X1zJEXBA=; h=in-reply-to:references:from:subject:
	cc:to:date; d=arkamax.eu; b=UsGyi6pWWjeUK4AV8T7lKGKkhzbwaTls/ImFj4RFdh
	eH0a8zRBIQKTpoT4A4JGFKQ/Oax/1y6YwnS+OypA0MOr3XPgtupRAgFJxOKjcrIr5bftCd
	fTOs5DqGQ4W/QuvBZXHlM6ebgssCPsIoqtrJO6g5CI3aznxo347im4fzt0kkgSredGTlWb
	IXbe2u8inAqpORy9vAVpa/yydtirhXzDJcM9GaWQQPWW8Zt2SIAmVO37dwGeSnbnCOTNYj
	ilOM4L9ErjkzNW/xbWosNueRXxQVmsVzBcp2Kmg5H/9hhi38lyVgVvu6vdLZF4NT/57cx0
	rKrNaM5yK1HEDHvqgkOA==
Received: from localhost (128-116-240-228.dyn.eolo.it [128.116.240.228])
	by arkamax.eu (OpenSMTPD) with ESMTPSA id 2779b10a (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 16 Dec 2026 16:54:52 +0100 (CET)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 16:54:51 +0100
Message-Id: <DNMA24ZL4L1W.3V00E2FYM0P2S@arkamax.eu>
To: "Yureka Lilian" <yureka@cyberchaos.dev>, "Maurizio Lombardi"
 <mlombard@arkamax.eu>, "Maurizio Lombardi" <mlombard@redhat.com>,
 <kbusch@kernel.org>
Cc: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <hare@suse.de>,
 <dwagner@suse.de>, <asahi@lists.linux.dev>, "Sven Peter" <sven@kernel.org>
Subject: Re: [PATCH] nvme: do not reset controllers in NVME_CTRL_NEW state
From: "Maurizio Lombardi" <mlombard@arkamax.eu>
X-Mailer: aerc 0.22.1
References: <20260915095827.698928-1-mlombard@redhat.com>
 <94912d46-381d-4988-800a-6ef3b595233f@cyberchaos.dev>
 <DLV7F9W5HSFS.1D5WQW59ZEHEL@arkamax.eu>
 <DLV87HMYWE6U.BG10862VYDK@arkamax.eu>
 <a8975c9a-b0c8-41cf-90e4-a770666e975a@cyberchaos.dev>
In-Reply-To: <a8975c9a-b0c8-41cf-90e4-a770666e975a@cyberchaos.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_075458_023130_C9774484 
X-CRM114-Status: GOOD (  30.30  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat Oct 3, 2026 at 4:22 PM CEST, Yureka Lilian wrote:
> On 10/3/26 15:09, Maurizio Lombardi wrote:
>> On Sat Oct 3, 2026 at 2:33 PM CEST, Maurizio Lombardi wrote:
>>> Thanks for reporting this,
>>> it seems that nvme-apple is the only driver that still initializes the
>>> controller by performing a reset directly from a NEW state.
>>>
>>> This should be easy to fix by moving the state to CONNECTING in
>>> apple_nvme_probe, just before nvme_reset_ctrl() is called.
>> Ops, this won't work, as we can enter the resetting state only when the
>> controller is live.
>>
>> Keith, I think we have no other option but revert this patch to unbreak
>> apple-nvme until I find a proper fix.
>>
>> Maurizio
>
>
> When you eventually propose a new variant of this, I can certainly test=
=20
> it with nvme-apple.

Hello,

would you be able to test this patch?
It must be applied on top of the "nvme: do not reset controllers in
NVME_CTRL_NEW state" patch.



nvme-apple: align initial probe state machine with nvme-pci

Currently, the nvme-apple driver relies on nvme_reset_ctrl() for its
initial probe, using a NEW -> RESETTING -> CONNECTING -> LIVE state
transition.

Refactor the initial probe to initialize the controller to match the
standard NVMe host pattern established by nvme-pci, so it directly
uses the correct NEW -> CONNECTING -> LIVE sequence.

- Extract the controller bring-up from apple_nvme_reset_work() into the
  reusable apple_nvme_boot(), apple_nvme_setup_io_queues() and
  apple_nvme_setup_ctrl() helpers, so that the initial probe and the
  reset path run the exact same sequence and only the parts that are
  specific to them are left in the two callers.

- Execute the controller bring-up synchronously in apple_nvme_probe().

- Drop the legacy async probe machinery, which only existed to wait for
  reset_work to complete, and set .probe_type =3D
  PROBE_PREFER_ASYNCHRONOUS like nvme-pci.

The controller becomes visible in sysfs as soon as nvme_add_ctrl()
returns, but a reset can no longer be started in the NEW state, and
reset requests are rejected while a controller is CONNECTING as well,
so reset_work() cannot run concurrently with the bring-up in probe()
up to the point where the controller is marked LIVE.

Since probe() now reports the failure to the driver core instead of
letting reset_work() tear the controller down asynchronously,
apple_nvme_remove() is no longer called on that path and probe() has
to do the full teardown itself:

As a result, apple_nvme_reset_work() is now exclusively invoked for
real resets, mirroring the behavior of nvme-pci.

Signed-off-by: Maurizio Lombardi <mlombard@redhat.com>
---
 drivers/nvme/host/apple.c | 134 ++++++++++++++++++++++++++------------
 1 file changed, 94 insertions(+), 40 deletions(-)

diff --git a/drivers/nvme/host/apple.c b/drivers/nvme/host/apple.c
index 7e104f43ecc9..4dd74b96c95c 100644
--- a/drivers/nvme/host/apple.c
+++ b/drivers/nvme/host/apple.c
@@ -9,7 +9,6 @@
  * Copyright (c) 2015-2016 HGST, a Western Digital Company.
  */
=20
-#include <linux/async.h>
 #include <linux/blkdev.h>
 #include <linux/blk-mq.h>
 #include <linux/device.h>
@@ -1040,20 +1039,10 @@ static void apple_nvme_init_queue(struct apple_nvme=
_queue *q)
 	apple_nvme_enable_queue(q);
 }
=20
-static void apple_nvme_reset_work(struct work_struct *work)
+static int apple_nvme_boot(struct apple_nvme *anv)
 {
-	unsigned int nr_io_queues =3D 1;
-	int ret;
 	u32 boot_status, aqa;
-	struct apple_nvme *anv =3D
-		container_of(work, struct apple_nvme, ctrl.reset_work);
-	enum nvme_ctrl_state state =3D nvme_ctrl_state(&anv->ctrl);
-
-	if (state !=3D NVME_CTRL_RESETTING) {
-		dev_warn(anv->dev, "ctrl state %d is not RESETTING\n", state);
-		ret =3D -ENODEV;
-		goto out;
-	}
+	int ret;
=20
 	/* there's unfortunately no known way to recover if RTKit crashed :( */
 	if (apple_rtkit_is_crashed(anv->rtk)) {
@@ -1181,22 +1170,19 @@ static void apple_nvme_reset_work(struct work_struc=
t *work)
 	dev_dbg(anv->dev, "Starting admin queue");
 	apple_nvme_init_queue(&anv->adminq);
 	nvme_unquiesce_admin_queue(&anv->ctrl);
+out:
+	return ret;
+}
=20
-	if (!nvme_change_ctrl_state(&anv->ctrl, NVME_CTRL_CONNECTING)) {
-		dev_warn(anv->ctrl.device,
-			 "failed to mark controller CONNECTING\n");
-		ret =3D -ENODEV;
-		goto out;
-	}
-
-	ret =3D nvme_init_ctrl_finish(&anv->ctrl, false);
-	if (ret)
-		goto out;
+static int apple_nvme_setup_io_queues(struct apple_nvme *anv)
+{
+	unsigned int nr_io_queues;
+	int ret;
=20
 	dev_dbg(anv->dev, "Creating IOCQ");
 	ret =3D apple_nvme_create_cq(anv);
 	if (ret)
-		goto out;
+		return ret;
 	dev_dbg(anv->dev, "Creating IOSQ");
 	ret =3D apple_nvme_create_sq(anv);
 	if (ret)
@@ -1229,11 +1215,65 @@ static void apple_nvme_reset_work(struct work_struc=
t *work)
 	blk_mq_update_nr_hw_queues(&anv->tagset, 1);
 	nvme_unfreeze(&anv->ctrl);
=20
+	return 0;
+
+out_remove_sq:
+	apple_nvme_remove_sq(anv);
+out_remove_cq:
+	apple_nvme_remove_cq(anv);
+	return ret;
+}
+
+/*
+ * Bring the controller up to the point where it is ready to be marked LIV=
E:
+ * boot the ANS firmware, mark the controller CONNECTING and run the NVMe
+ * initialization until the I/O queue is usable.
+ *
+ * Shared by the initial probe and by apple_nvme_reset_work().
+ */
+static int apple_nvme_setup_ctrl(struct apple_nvme *anv)
+{
+	int ret;
+
+	ret =3D apple_nvme_boot(anv);
+	if (ret)
+		return ret;
+
+	if (!nvme_change_ctrl_state(&anv->ctrl, NVME_CTRL_CONNECTING)) {
+		dev_warn(anv->ctrl.device,
+			 "failed to mark controller CONNECTING\n");
+		return -ENODEV;
+	}
+
+	ret =3D nvme_init_ctrl_finish(&anv->ctrl, false);
+	if (ret)
+		return ret;
+
+	return apple_nvme_setup_io_queues(anv);
+}
+
+static void apple_nvme_reset_work(struct work_struct *work)
+{
+	struct apple_nvme *anv =3D
+		container_of(work, struct apple_nvme, ctrl.reset_work);
+	enum nvme_ctrl_state state =3D nvme_ctrl_state(&anv->ctrl);
+	int ret;
+
+	if (state !=3D NVME_CTRL_RESETTING) {
+		dev_warn(anv->dev, "ctrl state %d is not RESETTING\n", state);
+		ret =3D -ENODEV;
+		goto out;
+	}
+
+	ret =3D apple_nvme_setup_ctrl(anv);
+	if (ret)
+		goto out;
+
 	if (!nvme_change_ctrl_state(&anv->ctrl, NVME_CTRL_LIVE)) {
 		dev_warn(anv->ctrl.device,
 			 "failed to mark controller live state\n");
 		ret =3D -ENODEV;
-		goto out_remove_sq;
+		goto out;
 	}
=20
 	nvme_start_ctrl(&anv->ctrl);
@@ -1241,10 +1281,6 @@ static void apple_nvme_reset_work(struct work_struct=
 *work)
 	dev_dbg(anv->dev, "ANS boot and NVMe init completed.");
 	return;
=20
-out_remove_sq:
-	apple_nvme_remove_sq(anv);
-out_remove_cq:
-	apple_nvme_remove_cq(anv);
 out:
 	dev_warn(anv->ctrl.device, "Reset failure status: %d\n", ret);
 	nvme_change_ctrl_state(&anv->ctrl, NVME_CTRL_DELETING);
@@ -1306,15 +1342,6 @@ static const struct nvme_ctrl_ops nvme_ctrl_ops =3D =
{
 	.get_virt_boundary =3D nvme_get_virt_boundary,
 };
=20
-static void apple_nvme_async_probe(void *data, async_cookie_t cookie)
-{
-	struct apple_nvme *anv =3D data;
-
-	flush_work(&anv->ctrl.reset_work);
-	flush_work(&anv->ctrl.scan_work);
-	nvme_put_ctrl(&anv->ctrl);
-}
-
 static void devm_apple_nvme_put_tag_set(void *data)
 {
 	blk_mq_free_tag_set(data);
@@ -1637,16 +1664,42 @@ static int apple_nvme_probe(struct platform_device =
*pdev)
 		goto out_uninit_ctrl;
 	}
=20
-	nvme_reset_ctrl(&anv->ctrl);
-	async_schedule(apple_nvme_async_probe, anv);
+	ret =3D apple_nvme_setup_ctrl(anv);
+	if (ret)
+		goto out_disable;
+
+	if (!nvme_change_ctrl_state(&anv->ctrl, NVME_CTRL_LIVE)) {
+		dev_warn(anv->ctrl.device,
+			 "failed to mark controller live state\n");
+		ret =3D -ENODEV;
+		goto out_disable;
+	}
+
+	nvme_start_ctrl(&anv->ctrl);
+
+	flush_work(&anv->ctrl.scan_work);
+	nvme_put_ctrl(&anv->ctrl);
=20
 	return 0;
=20
+out_disable:
+	nvme_change_ctrl_state(&anv->ctrl, NVME_CTRL_DELETING);
+	apple_nvme_disable(anv, true);
+	if (anv->ctrl.admin_q && !blk_queue_dying(anv->ctrl.admin_q)) {
+		nvme_unquiesce_admin_queue(&anv->ctrl);
+		blk_mq_destroy_queue(anv->ctrl.admin_q);
+	}
 out_uninit_ctrl:
 	nvme_uninit_ctrl(&anv->ctrl);
+
+	if (apple_rtkit_is_running(anv->rtk)) {
+		apple_rtkit_shutdown(anv->rtk);
+		writel(0, anv->mmio_coproc + APPLE_ANS_COPROC_CPU_CONTROL);
+	}
 out_put_ctrl:
 	nvme_put_ctrl(&anv->ctrl);
 	apple_nvme_detach_genpd(anv);
+	dev_err_probe(&pdev->dev, ret, "probe failed");
 	return ret;
 }
=20
@@ -1749,6 +1802,7 @@ static struct platform_driver apple_nvme_driver =3D {
 		.name =3D "nvme-apple",
 		.of_match_table =3D apple_nvme_of_match,
 		.pm =3D pm_sleep_ptr(&apple_nvme_pm_ops),
+		.probe_type =3D PROBE_PREFER_ASYNCHRONOUS,
 	},
 	.probe =3D apple_nvme_probe,
 	.remove =3D apple_nvme_remove,
--=20
2.56.1


Thanks,
Maurizio


