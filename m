Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26112606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 13:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AW+scjdq;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=LbZsYhiN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tllywFSQzEcRUZtwvihukwFqpJrXzJRt2SEQoTPPFrc=; b=AW+scjdqTuJ6I2
	dbdvIyX1oKIcJykDvZYyqHFHKcHTXpuBRsPu9T+V07Rmk5m0RgBVjZyf3WvMmDFpJrqAD0OxVglP3
	NT/4ks7U4fK3e4TdbbojYOlau2XixoBV2rPqikZZTEqe/gTqnzZ+kLtd7MziI0fubat1XcBpAnSLW
	SzIwuv1beHipy7fLR6L29Egne0T4Vucg4p/QuCzlWPIKRP+eaSzibxIKuDVYTHsWhT5zuDoN838v+
	yk42515Bzl1VZVVBcagItRxPiE3YONIonxijNhx7JgBlFWmeuoCu4dNpRS0f7RsllysGbEPj45bXc
	troxfV7rljBdmMvk7Xyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitHX-00000005f3o-0Xl1;
	Wed, 30 Dec 2026 12:59:55 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitHJ-00000005ezB-0ydY
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 12:59:44 +0000
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72c0588f0;
	Wed, 30 Dec 2026 20:59:29 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: james.morse@arm.com,
	ben.horgan@arm.com,
	reinette.chatre@intel.com,
	fenghuay@nvidia.com,
	gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	andriy.shevchenko@linux.intel.com
Cc: johan@kernel.org,
	corbet@lwn.net,
	ruanjinjie@huawei.com,
	driver-core@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v3 1/2] Revert "devres: Remove unused devm_free_percpu()"
Date: Wed, 30 Dec 2026 20:59:18 +0800
Message-ID: <20261230125919.1743252-2-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230125919.1743252-1-liguangshuo@mail.sdu.edu.cn>
References: <20261230125919.1743252-1-liguangshuo@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2c708c23903a1kunm76f7e5ec9e795
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHkJLVk4ZGRhDGUwZSkIdTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTk
	xOVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=LbZsYhiNLF8tNqptL5iJ/Ez1RbQZckoMIQANHLkbEV5k11Iem98rZ/WXzBRpKUGOYPjLkh/lOP7CwZBTX2KWypQk5ek4PMHQtj71toWRZc4EtDm5yfR23fyBWr9uZnQPRqmk/0rnLDAAu6S+Lb7FA6DZS90IR1fn0DnPZgARFBQ=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=tllywFSQzEcRUZtwvihukwFqpJrXzJRt2SEQoTPPFrc=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_045942_194499_2FA4A34F 
X-CRM114-Status: GOOD (  10.03  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This reverts commit 4d24145a7833c14a6521dfab57c5f10076a0110f, placing
the declaration in include/linux/device/devres.h alongside
__devm_alloc_percpu().

The arm_mpam driver needs to allocate its per-CPU error IRQ dev_id with
devm_alloc_percpu() so early probe failures clean it up automatically,
while also freeing that allocation explicitly when MPAM disables itself
at runtime without unbinding the platform driver (matching its existing
devm_free_irq() and devm_kfree() teardown). Restore devm_free_percpu()
for this user.

Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 .../driver-api/driver-model/devres.rst        |  1 +
 drivers/base/devres.c                         | 25 +++++++++++++++++++
 include/linux/device/devres.h                 |  1 +
 3 files changed, 27 insertions(+)

diff --git a/Documentation/driver-api/driver-model/devres.rst b/Documentation/driver-api/driver-model/devres.rst
index 4f0b90e7e138..2249965af6de 100644
--- a/Documentation/driver-api/driver-model/devres.rst
+++ b/Documentation/driver-api/driver-model/devres.rst
@@ -384,6 +384,7 @@ NET
 
 PER-CPU MEM
   devm_alloc_percpu()
+  devm_free_percpu()
 
 PCI
   devm_pci_alloc_host_bridge()  : managed PCI host bridge allocation
diff --git a/drivers/base/devres.c b/drivers/base/devres.c
index 9d9842fc5a19..18f334a36502 100644
--- a/drivers/base/devres.c
+++ b/drivers/base/devres.c
@@ -1311,6 +1311,13 @@ static void devm_percpu_release(struct device *dev, void *pdata)
 	free_percpu(p);
 }
 
+static int devm_percpu_match(struct device *dev, void *data, void *p)
+{
+	struct devres *devr = container_of(data, struct devres, data);
+
+	return *(void **)devr->data == p;
+}
+
 /**
  * __devm_alloc_percpu - Resource-managed alloc_percpu
  * @dev: Device to allocate per-cpu memory for
@@ -1346,3 +1353,21 @@ void __percpu *__devm_alloc_percpu(struct device *dev, size_t size,
 	return pcpu;
 }
 EXPORT_SYMBOL_GPL(__devm_alloc_percpu);
+
+/**
+ * devm_free_percpu - Resource-managed free_percpu
+ * @dev: Device this memory belongs to
+ * @pdata: Per-cpu memory to free
+ *
+ * Free memory allocated with devm_alloc_percpu().
+ */
+void devm_free_percpu(struct device *dev, void __percpu *pdata)
+{
+	/*
+	 * Use devres_release() to prevent memory leakage as
+	 * devm_free_pages() does.
+	 */
+	WARN_ON(devres_release(dev, devm_percpu_release, devm_percpu_match,
+			       (void *)(__force unsigned long)pdata));
+}
+EXPORT_SYMBOL_GPL(devm_free_percpu);
diff --git a/include/linux/device/devres.h b/include/linux/device/devres.h
index a17077e07590..c5cf705f7528 100644
--- a/include/linux/device/devres.h
+++ b/include/linux/device/devres.h
@@ -210,6 +210,7 @@ devm_kasprintf(struct device *dev, gfp_t gfp, const char *fmt, ...);
 	((typeof(type) __percpu *)__devm_alloc_percpu((dev), sizeof(type), __alignof__(type)))
 
 void __percpu *__devm_alloc_percpu(struct device *dev, size_t size, size_t align);
+void devm_free_percpu(struct device *dev, void __percpu *pdata);
 
 unsigned long devm_get_free_pages(struct device *dev, gfp_t gfp_mask, unsigned int order);
 void devm_free_pages(struct device *dev, unsigned long addr);
-- 
2.43.0


