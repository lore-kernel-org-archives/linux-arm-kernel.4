Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A22606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GjnOm3Dz;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=X3IHyURX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=labOZ+m1KYCOGi9h6Kpwxc98jBeWhtt/XLdXfpUJEd4=; b=GjnOm3DzlwrlCN6JA+pJS36ZC5
	SLkakvvpZFaoVbopin8iLapyDJbQWwUL8aWBNASSFn5ptaUt3/oFPPFYJfG2eGKLrxBJHTLWDLL6C
	0JUUyGZ8wvT9xiYlYOnDdHk1cDKHg9p6OuHh2qp33JS92Szc/Sppm0n7ELEyZsJX+cxCxnuYub/D9
	1PBmtnNaUsegvtb1b6hNy+qN04gxcJeOBbyyChtpLJ/FGSVb+kggRiBeXE76h8KKl3B5Sn3NN/UU/
	mi2fQS6aOxO6MjQZWXO7YbPlO7z7CGTZBgL8JaGc/5q+mhG2B/9jJZe53N/8lL2ZyllpK9uVuctUe
	lJmho1KA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd65s-00000007fy0-0DDi;
	Mon, 14 Dec 2026 13:27:56 +0000
Received: from m16.mail.163.com ([117.135.210.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd65n-00000007fvq-42Bh;
	Mon, 14 Dec 2026 13:27:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=la
	bOZ+m1KYCOGi9h6Kpwxc98jBeWhtt/XLdXfpUJEd4=; b=X3IHyURX/QalZQd62V
	+uooj489hEt09is6IBmhIBzxN/NYRDk/peeB92kdrl8FeK16VAToKpyfS0aJgQJc
	I+v80hfjHBApyesC3VfHpZUsOWUfrzw3VvmDvgYro4Xw4NchZVHkJgijms2hfIWQ
	TnxGhdfqtg4b53zt0rrrzVMlA=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wDnDyHN7h9rRJalOg--.5496S2;
	Mon, 14 Dec 2026 21:27:41 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] platform/raspberrypi: vchiq: fix instance UAF in vchiq_dump_platform_instances()
Date: Mon, 14 Dec 2026 21:27:41 +0800
Message-ID: <20261214132741.227923-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDnDyHN7h9rRJalOg--.5496S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF13trWkWr13tryfWF1xKrg_yoWrZF1UpF
	WDuFy8JryUJr45twnrXF4UCr1rWws0q3y3urykA3ZIv3W2vr9IvwsFkryS9rs0yrs3X3yD
	XrWaqrs8u3yUCw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jyCJPUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Q6R4Wsf7s4d4QAA37
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_052752_422585_5A9DF095 
X-CRM114-Status: GOOD (  12.22  )
X-Spam-Score: -1.8 (-)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vchiq_dump_platform_instances() scans state->services[] for entries with
service->base.callback == service_callback (used by character-device
clients), drops rcu_read_lock(), and then dereferences and writes to
service->instance outside RCU protection.

Concurrently, character-device teardown in vchiq_release() (which does
not hold state->mutex) and kernel-client teardown in vchiq_shutdown()
terminate the instance's services and free the vchiq_instance with
kfree(instance) without waiting for an RCU grace period, while freed
services remain reachable until kfree_rcu().

Hold state->mutex across vchiq_dump_platform_instances() to serialize
concurrent dumpers touching instance->mark, skip VCHIQ_SRVSTATE_FREE
services, keep the seq_printf() and instance->mark accesses inside
rcu_read_lock(), and wait with synchronize_rcu() before kfree(instance) in
both vchiq_release() and vchiq_shutdown().

Compile-tested only on x86_64.

Fixes: 3c27a36f2711 ("staging: vc04_services: use kref + RCU to reference count services")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/platform/raspberrypi/vchiq-interface/vchiq_arm.c | 11 ++++++++---
 drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c |  2 ++
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/platform/raspberrypi/vchiq-interface/vchiq_arm.c b/drivers/platform/raspberrypi/vchiq-interface/vchiq_arm.c
index 8823d9526fbe..434f1321b8e0 100644
--- a/drivers/platform/raspberrypi/vchiq-interface/vchiq_arm.c
+++ b/drivers/platform/raspberrypi/vchiq-interface/vchiq_arm.c
@@ -409,6 +409,7 @@ int vchiq_shutdown(struct vchiq_instance *instance)
 	dev_dbg(state->dev, "core: (%p): returning %d\n", instance, ret);
 
 	free_bulk_waiter(instance);
+	synchronize_rcu();
 	kfree(instance);
 
 	return ret;
@@ -858,13 +859,15 @@ void vchiq_dump_platform_instances(struct vchiq_state *state, struct seq_file *f
 	 * marking those that have been dumped.
 	 */
 
+	mutex_lock(&state->mutex);
 	rcu_read_lock();
 	for (i = 0; i < state->unused_service; i++) {
 		struct vchiq_service *service;
 		struct vchiq_instance *instance;
 
 		service = rcu_dereference(state->services[i]);
-		if (!service || service->base.callback != service_callback)
+		if (!service || service->srvstate == VCHIQ_SRVSTATE_FREE ||
+		    service->base.callback != service_callback)
 			continue;
 
 		instance = service->instance;
@@ -879,7 +882,8 @@ void vchiq_dump_platform_instances(struct vchiq_state *state, struct seq_file *f
 
 		rcu_read_lock();
 		service = rcu_dereference(state->services[i]);
-		if (!service || service->base.callback != service_callback) {
+		if (!service || service->srvstate == VCHIQ_SRVSTATE_FREE ||
+		    service->base.callback != service_callback) {
 			rcu_read_unlock();
 			continue;
 		}
@@ -889,7 +893,6 @@ void vchiq_dump_platform_instances(struct vchiq_state *state, struct seq_file *f
 			rcu_read_unlock();
 			continue;
 		}
-		rcu_read_unlock();
 
 		seq_printf(f, "Instance %pK: pid %d,%s completions %d/%d\n",
 			   instance, instance->pid,
@@ -899,7 +902,9 @@ void vchiq_dump_platform_instances(struct vchiq_state *state, struct seq_file *f
 			   instance->completion_remove,
 			   MAX_COMPLETIONS);
 		instance->mark = 1;
+		rcu_read_unlock();
 	}
+	mutex_unlock(&state->mutex);
 }
 
 void vchiq_dump_platform_service_state(struct seq_file *f,
diff --git a/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c b/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c
index f1c9c0d4b96a..c82d14ba14d1 100644
--- a/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c
+++ b/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c
@@ -10,6 +10,7 @@
 #include <linux/slab.h>
 #include <linux/compat.h>
 #include <linux/miscdevice.h>
+#include <linux/rcupdate.h>
 
 #include <linux/raspberrypi/vchiq_core.h>
 #include <linux/raspberrypi/vchiq_arm.h>
@@ -1305,6 +1306,7 @@ static int vchiq_release(struct inode *inode, struct file *file)
 
 	vchiq_debugfs_remove_instance(instance);
 
+	synchronize_rcu();
 	kfree(instance);
 	file->private_data = NULL;
 
-- 
2.43.0

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24


