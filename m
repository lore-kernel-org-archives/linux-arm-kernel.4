Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 378AF606A687
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 09:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qMLdIUe2;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=A6WLT3v7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8YSCMHD1r/kUBaYPlT7ZYlfOfYPNtRiPurfol6Aj5Bc=; b=qMLdIUe2/+FJrx
	NkaONBGYKb6WRcp6Co8i8BF3CzfgSnd7ld7kXYxONdv9NdUzxnNQC5bvABDObZpy6YzR8Xyo1eAvg
	/Pzbf/hI5AaXrdwoWzfgryy5IZwY4tWA2Lp7EzfylZV9EKV06gUpofZUv1+ZiIzKhN65HzWKSUtlq
	mpWPN9k7nd71WpSRgOwaNtLsdv3BE/tV/KbfiHTpQpGIjMbZGf94fhyUGNYSdqRNrl3qx7HFVOw94
	Dzx2pybhLrqV4mgJ6BNvSd/ZxTngdG0zFreuqRbKMFEH1/4N7DfsMMMduSDa8vEnIUEuyb64pAEsx
	qzQwzPiReBAJYoaLMhTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipbB-00000005JEG-3ROQ;
	Wed, 30 Dec 2026 09:03:57 +0000
Received: from out30-101.freemail.mail.aliyun.com ([115.124.30.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipaJ-00000005IiK-4Ajb
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 09:03:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798621381; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=8YSCMHD1r/kUBaYPlT7ZYlfOfYPNtRiPurfol6Aj5Bc=;
	b=A6WLT3v7QfEhL4RLmzdcvOMfq0J/PKhcQTg9aUcR+KhAw83Nku2khRea5mn4Tp/ypgapBwgLCpdQlV4w0+ATtsISCfyYmJGbZvyVM+hw8rEiVTutG7FAcsR2VODLZaYUu95nF+VhdJI5Yucj1HEwBhlS89/oF+bek7wH5N81t90=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=37;SR=0;TI=SMTPD_---0XJ4xfQE_1798621378;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XJ4xfQE_1798621378 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 17:02:59 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: linux-pci@vger.kernel.org
Cc: Sourabh Jain <sourabhjain@linux.ibm.com>,
	"Oliver O'Halloran" <oohall@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Niklas Schnelle <schnelle@linux.ibm.com>,
	Gerd Bayer <gbayer@linux.ibm.com>,
	Alex Williamson <alex@shazbot.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Simon Song <xinmengs@nvidia.com>,
	Manish Honap <mhonap@nvidia.com>,
	Matt Evans <mattev@meta.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-s390@vger.kernel.org,
	kvm@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v4 6/9] PCI: Serialize public bridge resets with rescan/remove
Date: Wed, 30 Dec 2026 17:02:31 +0800
Message-ID: <3b548e1d561a7c382b8c1ef67c25f275a6693bfe.1798619407.git.jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
References: <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_010304_232314_8C86E7B7 
X-CRM114-Status: GOOD (  14.90  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-27.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A bridge's subordinate pointer and bus slots are protected by the
rescan/remove topology lock. Require that lock in pci_reset_bridge()
and use mutex_trylock() in the public error-reset, try-reset and SR-IOV
paths so contention returns -EAGAIN instead of forming a wait cycle.

Host-common uses the public fail-fast wrapper. PowerNV propagates
-EAGAIN in locked and unlocked contexts instead of continuing with a
physical fallback after transient serialization or reference failures.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 arch/powerpc/platforms/powernv/eeh-powernv.c |  2 ++
 drivers/pci/controller/pci-host-common.c     |  4 +---
 drivers/pci/iov.c                            | 10 ++++++++--
 drivers/pci/pci.c                            | 19 +++++++++++++++++--
 4 files changed, 28 insertions(+), 7 deletions(-)

diff --git a/arch/powerpc/platforms/powernv/eeh-powernv.c b/arch/powerpc/platforms/powernv/eeh-powernv.c
index 4f71dc097e6e..058f589d38ff 100644
--- a/arch/powerpc/platforms/powernv/eeh-powernv.c
+++ b/arch/powerpc/platforms/powernv/eeh-powernv.c
@@ -1116,6 +1116,8 @@ static int pnv_eeh_reset(struct eeh_pe *pe, int option, bool rescan_locked)
 			rc = pci_bus_error_reset_locked(bus->self);
 		else
 			rc = pci_bus_error_reset(bus->self);
+		if (rc == -EAGAIN)
+			return rc;
 		if (!rc)
 			return 0;
 	}
diff --git a/drivers/pci/controller/pci-host-common.c b/drivers/pci/controller/pci-host-common.c
index 7885dbe0e2f7..e2c42fcce15c 100644
--- a/drivers/pci/controller/pci-host-common.c
+++ b/drivers/pci/controller/pci-host-common.c
@@ -329,9 +329,7 @@ static pci_ers_result_t pci_host_reset_root_port(struct pci_dev *dev)
 {
 	int ret;
 
-	pci_lock_rescan_remove();
-	ret = pci_bus_error_reset_locked(dev);
-	pci_unlock_rescan_remove();
+	ret = pci_bus_error_reset(dev);
 	if (ret) {
 		pci_err(dev, "Failed to reset Root Port: %d\n", ret);
 		return PCI_ERS_RESULT_DISCONNECT;
diff --git a/drivers/pci/iov.c b/drivers/pci/iov.c
index 9185934a900f..fc3562044a2d 100644
--- a/drivers/pci/iov.c
+++ b/drivers/pci/iov.c
@@ -470,7 +470,10 @@ static ssize_t sriov_numvfs_store(struct device *dev,
 
 	if (num_vfs == 0) {
 		/* disable VFs */
-		pci_lock_rescan_remove();
+		if (!mutex_trylock(&pci_rescan_remove_lock)) {
+			ret = -EAGAIN;
+			goto exit;
+		}
 		ret = pdev->driver->sriov_configure(pdev, 0);
 		pci_unlock_rescan_remove();
 		goto exit;
@@ -484,7 +487,10 @@ static ssize_t sriov_numvfs_store(struct device *dev,
 		goto exit;
 	}
 
-	pci_lock_rescan_remove();
+	if (!mutex_trylock(&pci_rescan_remove_lock)) {
+		ret = -EAGAIN;
+		goto exit;
+	}
 	ret = pdev->driver->sriov_configure(pdev, num_vfs);
 	pci_unlock_rescan_remove();
 	if (ret < 0)
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index e4843c43cb0f..96e554c7442c 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5952,6 +5952,8 @@ static int pci_try_reset_bus(struct pci_bus *bus)
  * This function will first try to reset the slots on this bus if the method is
  * available. If slot reset is not available, this will fall back to a
  * secondary bus reset.
+ *
+ * Context: The caller must hold pci_rescan_remove_lock.
  */
 static int pci_reset_bridge(struct pci_dev *bridge, bool restore)
 {
@@ -5961,6 +5963,7 @@ static int pci_reset_bridge(struct pci_dev *bridge, bool restore)
 	unsigned int nr_slots = 0, i;
 	int ret = 0;
 
+	lockdep_assert_held(&pci_rescan_remove_lock);
 	bus = pci_bus_get(bridge->subordinate);
 	if (!bus)
 		return -ENOTTY;
@@ -6039,7 +6042,13 @@ static int pci_reset_bridge(struct pci_dev *bridge, bool restore)
  */
 int pci_bus_error_reset(struct pci_dev *bridge)
 {
-	return pci_reset_bridge(bridge, PCI_RESET_NO_RESTORE);
+	int rc;
+
+	if (!mutex_trylock(&pci_rescan_remove_lock))
+		return -EAGAIN;
+	rc = pci_reset_bridge(bridge, PCI_RESET_NO_RESTORE);
+	pci_unlock_rescan_remove();
+	return rc;
 }
 EXPORT_SYMBOL_GPL(pci_bus_error_reset);
 
@@ -6051,7 +6060,13 @@ int pci_bus_error_reset_locked(struct pci_dev *bridge)
 EXPORT_SYMBOL_GPL(pci_bus_error_reset_locked);
 int pci_try_reset_bridge(struct pci_dev *bridge)
 {
-	return pci_reset_bridge(bridge, PCI_RESET_RESTORE);
+	int rc;
+
+	if (!mutex_trylock(&pci_rescan_remove_lock))
+		return -EAGAIN;
+	rc = pci_reset_bridge(bridge, PCI_RESET_RESTORE);
+	pci_unlock_rescan_remove();
+	return rc;
 }
 
 /**
-- 
2.47.3


