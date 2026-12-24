Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53122606A680
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P769VSsF;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Y05eIsUd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YlZecBU0g/2ZZRc5RjFAteXCmUhAHUph7RLvuorM94s=; b=P769VSsFMxfWnV
	hB8WfRlGjHYRL3JEDkldy1kwkWGgiQrOfzcoCGHwE8RhpL7c8lomfYZx4awp3uIdMGeUFaW0j1CLf
	ctk2FfQin9bmHv8XXqDAHPpg1jxkL0kmZPkoseha+JFDz6hIP457ZYiS/ruVIC0/CvtIs9tLZtbOE
	vgpGiPCTxzhpIhLzuJ5kqrGBRSGexS61QysujGNuRc60KxcSXOKroonUuFAXdBLXCJGLmn6e4E8ZF
	csSIKco9HSHC5ZZHtnJwkKIjZQWUo81umsYuhVbSzF2SHr2509EN7WPtZr6jFAOI7+jBy55APcp7J
	oPBebFWxyTHbTDmwplKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDg-0000000EPYK-3YPZ;
	Thu, 24 Dec 2026 04:14:24 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDc-0000000EPRs-2LrW
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:14:22 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38acbc73b74so2599932eec.0
        for <linux-nvme@lists.infradead.org>; Wed, 23 Dec 2026 20:14:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085659; x=1798690459; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YlZecBU0g/2ZZRc5RjFAteXCmUhAHUph7RLvuorM94s=;
        b=Y05eIsUd0sLmKyljMZaJTL4TUaOcRNYOSol+8AP9EL19E5aSjywAhM3jMxD2QSDAl8
         vLDUoPG0s69mjnmfy45Qsytu/wPeKLIR+WDUxe3OlHT3PJ3XDU16K/uvUkzP0ZtGvnkH
         a9PPReW/vL65BNSlLUMQr8RuyAViDmaJM+lDCpYOI7VqoMLepZhD6hlUJ215Q/aY5fBk
         Q+Q2uemIoqirGY1QFM4pWBiR8oQz6UInL6O6DAYGo4ti4MhFUqstXVm/EDek4Zb+LJ5e
         PFSB0R7kse649SRoJtz/iJIk11MaR1pPsK/zHH4gDT0bzUItDUyOkgJTJkq4ByH85TLm
         rgxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085659; x=1798690459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YlZecBU0g/2ZZRc5RjFAteXCmUhAHUph7RLvuorM94s=;
        b=EAWI52X+PBylCMEg4r9yLdr7IH+pxlVOGXDQQ2aP7EtIy34e4zjZSIg3LKlyc/XCP9
         VwUno+SnPlAkDOHvCHVOd9E+TLo2G2w0MaWD8upxs84C5OIidXPT+nW4K7A5h5XzbGwt
         GujZbXnC028WJOLi3SkPcGkhMW5A8cKTwW+xvX+vqN9xOnzq8mT4oRZQJw1/a2OX5sK/
         zxugJB+FEYM6itARpef25AHZ8Kdn01I71U02J1oBoYHA+f3X5h22qpFZxkrA6ZUn/Rei
         vbYcF8NayR32X8ongenNzGI7MxUGKFEToxSCnqDk0Wo7wHDmc2Oc7JKrPodDk7a7SD8P
         724g==
X-Forwarded-Encrypted: i=1; AL+hErG3BF3+BqEf3DxrpVI21gtkZDsrzbTDN1lmUGpzMU2078a+eGwl2puQ4nbSdQ+ct/MgHBYC0knh4e0P@lists.infradead.org
X-Gm-Message-State: AB4q+uF/OWZ4Yf2oIXmUfjZnUjah2Ifuar5AfXrOlmg6iOjGu84Lj5NV
	0ys+lZz9VNN7+aWh2ycm4BcsKjtBEIO+KokBjYjzMUDnHw2Ezqp/23qJGgtBWMSzoAA=
X-Gm-Gg: AZFdTZcFaO/NSdHxn22dxAwIO2Dm0gCmAdUsZUdVw0XWXYLoo4knTo0mn3oC4/0FDkl
	o0hS8kEVp3EzqKmxXSE995q8x9je0QgsaA93woC7sw+YKtRo3PawG9BlxZV7Z7S4ok8pb2qoMrK
	kfBxvYABU+I/BBF3ZnAp6ekVqkpkRU3kVoNJ/M2ekJ1pdkX2tvrnb1w2UgICjTvnn63EbzRl3UK
	ne5vSZ86jrB06N4KMIwqQdXGQbL7qImfo/aCbwoA+qkYd0WP3TWXDKGz412I50/odDZl7vre/ZB
	9leVurOu61vtv8cyMnqZgwZU7frm7ioQ3Txujq03i8SzUbnqNJ+UWjMZFDzcMV8jLPhCcLlocRH
	KtVRjO2esqi/Ykvyh3nL+4m02ODR6j7Jr2P/omFkfdiSTg1hCO1VqoxwokKn5mQu23S55QhAvB8
	G6l96YWAIA9G4bAekgKhh2Gm9suIJH+uFkf52VvKxs3kKpZyPX+w0AiQIHORLUaAOEuRzQGtSAF
	fvqliWdohtig6y/8G0aS6McUXuNmJL9gLUG1Cf+5wA1tHMHI35c/59suPeu83n40SS57tZHXDsX
	aCC9oDdLEXO50rAErxWh4fmaueRQouhazV5WfNRC33U4jge8KenmPLD5dexDzcjVnGY7fokpE6d
	s2qs=
X-Received: by 2002:a05:7300:56a8:b0:38a:a7b2:5ee5 with SMTP id 5a478bee46e88-38ad4a6ed1dmr9862213eec.6.1798085659223;
        Wed, 23 Dec 2026 20:14:19 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:18 -0800 (PST)
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart833426@gmail.com>,
	Randy Jennings <randyj@purestorage.com>,
	Dhaval Giani <dgiani@purestorage.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Mohamed Khalfella <mkhalfella@purestorage.com>,
	Daniel Wagner <dwagner@suse.de>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Hannes Reinecke <hare@suse.de>
Subject: [PATCH v8 06/17] nvme: Rapid Path Failure Recovery read controller identify fields
Date: Wed, 23 Dec 2026 21:12:53 -0700
Message-ID: <20261224041350.4091690-7-mkhalfella@purestorage.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224041350.4091690-1-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_201420_639902_88BBCDC4 
X-CRM114-Status: GOOD (  17.01  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TP8028 Rapid Path Failure Recovery added new fields to controller
identify response. Read CIU (Controller Instance Uniquifier),
CIRN (Controller Instance Random Number), and CCRL (Cross-Controller
Reset Limit) from controller identify response. Expose CIU and CIRN
as sysfs attributes.

Together with CNTLID, CIU and CIRN identify the current instance of the
controller. A controller that is reset gets new values. Exporting them
lets a user tell controller instances apart, correlate an entry in the
CCR log page (which reports ICID and CIU) with a specific controller,
and issue a CCR command by hand when debugging. The values are cached
from the last Identify, so they are also available when the controller
can no longer process admin commands.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Hannes Reinecke <hare@suse.de>
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
---
 Documentation/ABI/stable/sysfs-nvme | 11 +++++++++++
 drivers/nvme/host/core.c            |  4 ++++
 drivers/nvme/host/nvme.h            |  3 +++
 drivers/nvme/host/sysfs.c           | 22 ++++++++++++++++++++++
 4 files changed, 40 insertions(+)

diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stable/sysfs-nvme
index 7dec65e306e7..00073fe2f522 100644
--- a/Documentation/ABI/stable/sysfs-nvme
+++ b/Documentation/ABI/stable/sysfs-nvme
@@ -9,6 +9,17 @@ Description:
 		of the NVMe controller, as reported in the Identify
 		Controller data structure.
 
+What:		/sys/class/nvme/nvmeX/cirn
+What:		/sys/class/nvme/nvmeX/ciu
+Date:		October 2026
+KernelVersion:	7.5
+Contact:	Mohamed Khalfella <mkhalfella@purestorage.com>
+Description:
+		Shows CIRN (Controller Instance Random Number) and CIU
+		(Controller Instance Uniquifier) of the current instance
+		of the NVMe controller as reported by Identify Controller
+		data structure.
+
 What:		/sys/class/nvme/nvmeX/cntlid
 Date:		February 2016
 KernelVersion:	4.6
diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 5296f9a118ce..01f11d2ff142 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -3738,6 +3738,10 @@ static int nvme_init_identify(struct nvme_ctrl *ctrl)
 	ctrl->crdt[1] = le16_to_cpu(id->crdt2);
 	ctrl->crdt[2] = le16_to_cpu(id->crdt3);
 
+	ctrl->ciu = id->ciu;
+	ctrl->cirn = le64_to_cpu(id->cirn);
+	ctrl->ccrl = id->ccrl;
+
 	ctrl->oacs = le16_to_cpu(id->oacs);
 	ctrl->oncs = le16_to_cpu(id->oncs);
 	ctrl->mtfa = le16_to_cpu(id->mtfa);
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 480e1aebd6d7..96d1762af41d 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -431,11 +431,14 @@ struct nvme_ctrl {
 	u16 crdt[3];
 	u16 oncs;
 	u8 dmrl;
+	u8 ciu;
 	u32 dmrsl;
+	u64 cirn;
 	u16 oacs;
 	u16 sqsize;
 	u32 max_namespaces;
 	atomic_t abort_limit;
+	u8 ccrl;
 	u8 vwc;
 	u32 vs;
 	u32 sgls;
diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index 65850d38337a..bf2ed0b82baf 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -491,6 +491,26 @@ nvme_show_int_function(queue_count);
 nvme_show_int_function(sqsize);
 nvme_show_int_function(kato);
 
+static ssize_t nvme_sysfs_ciu_show(struct device *dev,
+				   struct device_attribute *attr,
+				   char *buf)
+{
+	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
+
+	return sysfs_emit(buf, "%02x\n", ctrl->ciu);
+}
+static DEVICE_ATTR(ciu, S_IRUSR, nvme_sysfs_ciu_show, NULL);
+
+static ssize_t nvme_sysfs_cirn_show(struct device *dev,
+				    struct device_attribute *attr,
+				    char *buf)
+{
+	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
+
+	return sysfs_emit(buf, "%016llx\n", ctrl->cirn);
+}
+static DEVICE_ATTR(cirn, S_IRUSR, nvme_sysfs_cirn_show, NULL);
+
 static ssize_t nvme_sysfs_delete(struct device *dev,
 				struct device_attribute *attr, const char *buf,
 				size_t count)
@@ -950,6 +970,8 @@ static struct attribute *nvme_dev_attrs[] = {
 	&dev_attr_numa_node.attr,
 	&dev_attr_queue_count.attr,
 	&dev_attr_sqsize.attr,
+	&dev_attr_ciu.attr,
+	&dev_attr_cirn.attr,
 	&dev_attr_hostnqn.attr,
 	&dev_attr_hostid.attr,
 	&dev_attr_ctrl_loss_tmo.attr,
-- 
2.56.1


