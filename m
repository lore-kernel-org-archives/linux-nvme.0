Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E55606A682
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 03:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XZU7XlVs;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=1sXNoKJ2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Subject:Cc:To:
	From:Mime-Version:Date:Message-ID:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lWVZT3v7LKvIRaayZJtjrPCkaX1UReVkP2kUIW5M1Jg=; b=XZU7XlVs6cCe6fYMASakHLtFrp
	ltlHUx47PIjBQ5Ob18TmTj+VQpqsx//PbyfNdhpoIk2tErvuN7XMLYUimKGuowR6N4fCee9eOr9Iq
	FGH/2WMcHS2RIScYnWP46UWB0jzdKzhXIfOFarV33vip3YFkr63ExCFznbmzaZVg4q7k06bn96R6E
	w976aMR7CX40otWYPdvMXhh4wgAiTQ1Oijps8uCJA3tdtD2fx/q0RxCsBuHw60LYJ63xmM4wfqTvb
	LdZKMPImpMfkjJ5wssazWyYXQd0eeRFC2T01K0ZivqZW013iN2WgdGGfBO9N5HzoYDaiFjSGG4362
	MM/aPkFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi1kd-00000001XeP-0CiO;
	Mon, 28 Dec 2026 03:50:23 +0000
Received: from mxhk.zte.com.cn ([160.30.148.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi1kZ-00000001Xdu-3DEh
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 03:50:21 +0000
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jyMmm0JFcz57DCg;
	Mon, 28 Dec 2026 11:50:16 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798429816;
	bh=Pb9LxXBfpSGgfusFZJX2MotpCF5vTzWwqZphuKvvX6g=;
	h=Date:From:To:Cc:Subject;
	b=1sXNoKJ2mOwi7+SXyFhJEqaNPSUN1rQvU1dsiSLACO1GsEPM5VlmzggzmTx7l4SIJ
	 6i9Ifo2D77WaBLlQcvefH6ruuvi6nDcHNxobsH4BGadwjQ/tW7TkbaTSKPD9ej2pfQ
	 rZ3IxiJTaGuH3S2j/NgZ9MVc/HtzcFxXEJG2uO5T52OWQRvf9IqofkDSWiG6X4Qzbr
	 xJzZhzLZjgZCA6Mby/v8+7k3B6iOxrXrGSxAoFwJ+SqOShzpkoGXvUH9mFppYMevFG
	 IHVdpnMit3pR/XgiTgVg9tWcDff3XLJTkDSIoCbUeVrWxAPdLZRbd71yg9+kflkiGD
	 xTTxeJW9NoMxg==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl1.zte.com.cn with SMTP id 6BS3oDAE015950;
	Mon, 28 Dec 2026 11:50:13 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Mon, 28 Dec 2026 11:50:14 +0800 (CST)
X-Zmail-TransId: 2af96b31dc769f3-f8892
X-Mailer: Zmail v1.0
Message-ID: <202612281150148390N3FQClMbzexn8KuoKc5j@zte.com.cn>
Date: Mon, 28 Dec 2026 11:50:14 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIHYzXSBudm1ldDogY29tcGFyZSB0aGUgZnVsbCBuYW1lIHdoZW4gcmVqZWN0aW5nIGEgZHVwbGljYXRlIGRpc2NvdmVyeSBOUU4=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL: mse-fl1.zte.com.cn 6BS3oDAE015950
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Mon, 28 Dec 2026 11:50:16 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B31DC78.000/4jyMmm0JFcz57DCg
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_195020_356059_94232D72 
X-CRM114-Status: GOOD (  14.60  )
X-Spam-Score: -3.1 (---)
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shao Mingyin <shao.mingyin@zte.com.cn>

nvmet_root_discovery_nqn_store() refuses a discovery NQN that collides
with an existing subsystem name, but it compares only the first len
characters of the subsystem name.  A subsystem whose NQN extends the
requested discovery NQN - for example "nqn.2026-01.com.example:storage"
when "nqn.2026-01.com.example" is written - is taken for a duplicate and
the write fails with -EINVAL, although the two names differ.

The check also compares against config_item_name(), which keeps the full
configfs name, instead of the subsystem NQN stored in nvmet_subsys.
nvmet_subsys_alloc() keeps at most NVMF_NQN_SIZE bytes while configfs
accepts names up to NAME_MAX, and discovery_nqn accepts up to
NVMF_NQN_FIELD_LEN - 1 bytes.  This allows a discovery NQN to slip past
the duplicate check and still match the same subsystem in
nvmet_find_get_subsys(), which compares NVMF_NQN_SIZE bytes.

In addition, a subsystem name of NVMF_NQN_SIZE bytes or more is stored
truncated to NVMF_NQN_SIZE bytes, while nvmet_format_discovery_entry()
truncates it further to NVMF_NQN_SIZE - 1 bytes.  Limiting discovery_nqn
to NVMF_NQN_SIZE - 1 bytes would then let it match a longer subsystem's
truncated discovery log NQN, so both entries are advertised with the same
subnqn and connections are routed to the discovery subsystem.  Reject
such subsystem names when creating a subsystem as well.

Limit the discovery NQN to NVMF_NQN_SIZE - 1 bytes, the same limit the
host enforces, compare it against subsys->subsysnqn with strcmp(), and
reject subsystem names of NVMF_NQN_SIZE bytes or more in
nvmet_subsys_make().

Fixes: 95409e277d83 ("nvmet: implement unique discovery NQN")
Fixes: a07b4970f464 ("nvmet: add a generic NVMe target")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Changes in v3:
- Reject subsystem names of NVMF_NQN_SIZE bytes or more in
  nvmet_subsys_make(), so a discovery NQN cannot match a truncated
  subsystem NQN in the discovery log.

v2: https://lore.kernel.org/all/202612242138164953SuiYPW1U1chMbOw0THL5@zte.com.cn/
v1: https://lore.kernel.org/all/20261223164257850FhrlfCb2VnEF7xYHWfQuv@zte.com.cn/

Tested on 7.4.0-next-20261221 (QEMU/TCG guest) with nvmet configfs.
A subsystem named nqn.2026-01.com.example:storage exists; writing
nqn.2026-01.com.example as discovery_nqn now succeeds, and writing the
same subsystem NQN is still rejected.  The same guest exercised the
discovery NQN length, a 240-byte subsystem name, and subsystem creation
with 222/223/240/255-byte names:

                            unpatched              patched
  prefix of subsystem NQN   -EINVAL (rc=-22)       success (rc=23)
  same subsystem NQN        -EINVAL (rc=-22)       -EINVAL (rc=-22)
  222-byte discovery NQN    success (rc=222)       success (rc=222)
  223-byte discovery NQN    success (rc=223)       -EINVAL (rc=-22)
  224-byte discovery NQN    success (rc=224)       -EINVAL (rc=-22)
  mkdir, 223 bytes          succeeds               -EINVAL (rc=-22)
  mkdir, 240 bytes          succeeds               -EINVAL (rc=-22)
  mkdir, 255 bytes          succeeds               -EINVAL (rc=-22)
  222-byte prefix of long   -EINVAL (rc=-22)       success (rc=222)

The patched kernel rejects the 240-byte subsystem name with the expected
"NQN ... is too long" error, so the 222-byte discovery_nqn has no long
subsystem entry to collide with in the discovery log.  Neither run
produced an Oops or WARNING.  No transport or host connect was run; the
discovery-log collision is inferred from the code paths.

 drivers/nvme/target/configfs.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index a276d0b849c7..d6729c072d7c 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -1900,6 +1900,11 @@ static struct config_group *nvmet_subsys_make(struct config_group *group,
 		return ERR_PTR(-EINVAL);
 	}
 
+	if (strlen(name) >= NVMF_NQN_SIZE) {
+		pr_err("NQN %s is too long\n", name);
+		return ERR_PTR(-EINVAL);
+	}
+
 	if (sysfs_streq(name, nvmet_disc_subsys->subsysnqn)) {
 		pr_err("can't create subsystem using unique discovery NQN\n");
 		return ERR_PTR(-EINVAL);
@@ -2475,7 +2480,7 @@ static ssize_t nvmet_root_discovery_nqn_store(struct config_item *item,
 	size_t len;
 
 	len = strcspn(page, "\n");
-	if (!len || len > NVMF_NQN_FIELD_LEN - 1)
+	if (!len || len >= NVMF_NQN_SIZE)
 		return -EINVAL;
 
 	new_nqn = kstrndup(page, len, GFP_KERNEL);
@@ -2486,9 +2491,10 @@ static ssize_t nvmet_root_discovery_nqn_store(struct config_item *item,
 	list_for_each(entry, &nvmet_subsystems_group.cg_children) {
 		struct config_item *item =
 			container_of(entry, struct config_item, ci_entry);
+		struct nvmet_subsys *subsys = to_subsys(item);
 
-		if (!strncmp(config_item_name(item), page, len)) {
-			pr_err("duplicate NQN %s\n", config_item_name(item));
+		if (!strcmp(subsys->subsysnqn, new_nqn)) {
+			pr_err("duplicate NQN %s\n", subsys->subsysnqn);
 			up_write(&nvmet_config_sem);
 			kfree(new_nqn);
 			return -EINVAL;

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.27.0

