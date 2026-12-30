Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A39C606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 09:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0PuD6eis;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=LY6HDJiE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cd2wH3bTzTebmcoZMuB/NJ6jcRqBHklZAxnsunna2Xo=; b=0PuD6eisWiOb+C
	vSSBZyNloGsQQ7Vjl5XLl2CltMpioC0ReN5n2WleEbDzkOz3gD1sbSFZy4pZJ6RfQ7WeDeqH1jDQP
	a4nQA3w5G4D1Ci0NsObIIteZcZwHbSXsGLsvUUXrueJfLTFO2olrXStWSLoCWDW24t/DzSM76HI/v
	41M9hhYF+YJm9LjnocOXNwKelSi4pM4dW50bMqdMDf4unDQNQQWUQmCpHK84t25Mwc5NPSsPBVGQO
	xGD6LcINAC/Mbm/izc+BIkH+ti6X4aeKDLEbqRIv+PaTKU9yD0zyGazGcVblVFcJ+czI5THtDPfLm
	dJNTeLQmiv6PfzJMy5xA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipaJ-00000005Ij9-3ciS;
	Wed, 30 Dec 2026 09:03:03 +0000
Received: from out30-124.freemail.mail.aliyun.com ([115.124.30.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipa9-00000005Ifv-03VX
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 09:02:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798621371; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=cd2wH3bTzTebmcoZMuB/NJ6jcRqBHklZAxnsunna2Xo=;
	b=LY6HDJiEhZLAvkGrtxn2JBh+YN7N9Mc2jlamOS6teLQc0EXiS0spzTOrHCN7Hi2xnlCKXYL+xo03NfHCjqpoDsxkQjDM9SJpOvt/9znFaDzuXaq9m2VleLzqkUGpGnqJxRJYJkMUWx89j0pBMWaVXC3pfX+u/wiZBMr7qTNQ974=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R231e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038125;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=37;SR=0;TI=SMTPD_---0XJ4xfI4_1798621366;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XJ4xfI4_1798621366 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 17:02:49 +0800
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
Subject: [PATCH v4 1/9] IOMMU: Add safe group handling for PCI resets
Date: Wed, 30 Dec 2026 17:02:26 +0800
Message-ID: <c4a16977d39c2a8c87d79aabec15d77352700976.1798619407.git.jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
References: <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_010253_472466_566A784D 
X-CRM114-Status: GOOD (  21.60  )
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

PCI reset preparation and restoration can race with group removal,
reprobe and handle replacement. Serialize group lookup with
iommu_probe_device_lock and hold a group reference and the group mutex
through each operation.

Track reset cookie and depth across prepare/done so nested resets,
release/reprobe and stale completion cannot restore the wrong group
device generation. Reject new preparation until stale depth is drained.

Check DMA aliases when preparing a reset and when attaching a newly
probed device. Reject aliases of blocked devices, including non-ATS
siblings, and skip release-domain attachment only when pre-attach
validation rejected the device. Preserve non-ATS and non-IOMMU no-op
paths.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/iommu/iommu.c | 269 +++++++++++++++++++++++++++++++++++++-----
 drivers/pci/ats.c     |   7 +-
 include/linux/iommu.h |  12 ++
 include/linux/pci.h   |   4 +
 4 files changed, 262 insertions(+), 30 deletions(-)

diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
index ad84d450eb92..ed4ed0760005 100644
--- a/drivers/iommu/iommu.c
+++ b/drivers/iommu/iommu.c
@@ -84,6 +84,7 @@ struct group_device {
 	 */
 	bool blocked;
 	unsigned int reset_depth;
+	u64 reset_cookie;
 };
 
 /* Iterate over each struct group_device in a struct iommu_group */
@@ -143,6 +144,9 @@ static int __iommu_device_set_domain(struct iommu_group *group,
 				     struct iommu_domain *new_domain,
 				     struct iommu_domain *old_domain,
 				     unsigned int flags);
+static int __iommu_group_attach_device(struct iommu_group *group,
+				       struct group_device *gdev,
+				       bool *attach_skipped);
 static int __iommu_group_set_domain_internal(struct iommu_group *group,
 					     struct iommu_domain *new_domain,
 					     unsigned int flags);
@@ -546,7 +550,9 @@ static int iommu_init_device(struct device *dev)
 	return ret;
 }
 
-static void iommu_deinit_device(struct device *dev)
+static void iommu_deinit_device(struct device *dev,
+				struct iommu_domain *old_domain,
+				bool attach_release)
 {
 	struct iommu_group *group = dev->iommu_group;
 	const struct iommu_ops *ops = dev_iommu_ops(dev);
@@ -572,7 +578,7 @@ static void iommu_deinit_device(struct device *dev)
 	 * Regardless, if a delayed attach never occurred, then the release
 	 * should still avoid touching any hardware configuration either.
 	 */
-	if (!dev->iommu->attach_deferred && ops->release_domain) {
+	if (attach_release && !dev->iommu->attach_deferred && ops->release_domain) {
 		struct iommu_domain *release_domain = ops->release_domain;
 
 		/*
@@ -584,8 +590,7 @@ static void iommu_deinit_device(struct device *dev)
 		    release_domain == ops->blocked_domain)
 			release_domain = ops->identity_domain;
 
-		release_domain->ops->attach_dev(release_domain, dev,
-						group->domain);
+		release_domain->ops->attach_dev(release_domain, dev, old_domain);
 	}
 
 	if (ops->release_device)
@@ -628,6 +633,7 @@ static int __iommu_probe_device(struct device *dev, struct list_head *group_list
 {
 	struct iommu_group *group;
 	struct group_device *gdev;
+	bool attach_skipped = false;
 	int ret;
 
 	/*
@@ -670,8 +676,7 @@ static int __iommu_probe_device(struct device *dev, struct list_head *group_list
 	if (group->default_domain)
 		iommu_create_device_direct_mappings(group->default_domain, dev);
 	if (group->domain) {
-		ret = __iommu_device_set_domain(group, dev, group->domain, NULL,
-						0);
+		ret = __iommu_group_attach_device(group, gdev, &attach_skipped);
 		if (ret)
 			goto err_remove_gdev;
 	} else if (!group->default_domain && !group_list) {
@@ -703,7 +708,7 @@ static int __iommu_probe_device(struct device *dev, struct list_head *group_list
 	list_del(&gdev->list);
 	__iommu_group_free_device(group, gdev);
 err_put_group:
-	iommu_deinit_device(dev);
+	iommu_deinit_device(dev, group->domain, !attach_skipped);
 	mutex_unlock(&group->mutex);
 	iommu_group_put(group);
 
@@ -752,20 +757,30 @@ static void __iommu_group_free_device(struct iommu_group *group,
 }
 
 /* Remove the iommu_group from the struct device. */
-static void __iommu_group_remove_device(struct device *dev)
+static void __iommu_group_remove_device_locked(struct device *dev)
 {
 	struct iommu_group *group = dev->iommu_group;
+	struct iommu_domain *old_domain;
 	struct group_device *device;
 
+	lockdep_assert_held(&iommu_probe_device_lock);
 	mutex_lock(&group->mutex);
 	for_each_group_device(group, device) {
 		if (device->dev != dev)
 			continue;
 
+		old_domain = device->blocked ? group->blocking_domain : group->domain;
+		if (device->reset_depth) {
+			device->reset_depth = 0;
+			device->reset_cookie = 0;
+			device->blocked = false;
+			if (!WARN_ON(group->recovery_cnt == 0))
+				group->recovery_cnt--;
+		}
 		list_del(&device->list);
 		__iommu_group_free_device(group, device);
 		if (dev_has_iommu(dev))
-			iommu_deinit_device(dev);
+			iommu_deinit_device(dev, old_domain, true);
 		else
 			dev->iommu_group = NULL;
 		break;
@@ -779,14 +794,18 @@ static void __iommu_group_remove_device(struct device *dev)
 	iommu_group_put(group);
 }
 
-static void iommu_release_device(struct device *dev)
+static void __iommu_group_remove_device(struct device *dev)
 {
-	struct iommu_group *group = dev->iommu_group;
+	guard(mutex)(&iommu_probe_device_lock);
+	__iommu_group_remove_device_locked(dev);
+}
 
-	if (group)
-		__iommu_group_remove_device(dev);
+static void iommu_release_device(struct device *dev)
+{
+	guard(mutex)(&iommu_probe_device_lock);
 
-	/* Free any fwspec if no iommu_driver was ever attached */
+	if (dev->iommu_group)
+		__iommu_group_remove_device_locked(dev);
 	if (dev->iommu)
 		dev_iommu_free(dev);
 }
@@ -4124,6 +4143,43 @@ int iommu_replace_group_handle(struct iommu_group *group,
 }
 EXPORT_SYMBOL_NS_GPL(iommu_replace_group_handle, "IOMMUFD_INTERNAL");
 
+
+static struct iommu_group *pci_reset_group_lock(struct pci_dev *pdev);
+static bool pci_reset_group_alias_unsupported(struct pci_dev *pdev,
+					      struct iommu_group *group,
+					      struct group_device *gdev);
+static u64 pci_reset_cookie;
+
+static bool pci_reset_done_stale_locked(struct pci_dev *pdev)
+{
+	lockdep_assert_held(&iommu_probe_device_lock);
+	if (!pdev->reset_iommu_depth)
+		return false;
+	if (!--pdev->reset_iommu_depth)
+		pdev->reset_iommu_cookie = 0;
+	return true;
+}
+
+static void pci_reset_done_without_group(struct pci_dev *pdev)
+{
+	mutex_lock(&iommu_probe_device_lock);
+	pci_reset_done_stale_locked(pdev);
+	mutex_unlock(&iommu_probe_device_lock);
+}
+
+static int pci_reset_prepare_without_group(struct pci_dev *pdev)
+{
+	int ret = 0;
+
+	mutex_lock(&iommu_probe_device_lock);
+	if (pdev->reset_iommu_depth ||
+	    (pci_ats_supported(pdev) && dev_has_iommu(&pdev->dev) &&
+	     pdev->dev.iommu_group))
+		ret = -EAGAIN;
+	mutex_unlock(&iommu_probe_device_lock);
+	return ret;
+}
+
 /**
  * pci_dev_reset_iommu_prepare() - Block IOMMU to prepare for a PCI device reset
  * @pdev: PCI device that is going to enter a reset routine
@@ -4150,27 +4206,56 @@ EXPORT_SYMBOL_NS_GPL(iommu_replace_group_handle, "IOMMUFD_INTERNAL");
  */
 int pci_dev_reset_iommu_prepare(struct pci_dev *pdev)
 {
-	struct iommu_group *group = pdev->dev.iommu_group;
+	struct iommu_group *group = NULL;
 	struct group_device *gdev;
 	unsigned long pasid;
 	void *entry;
 	int ret;
 
-	if (!pci_ats_supported(pdev) || !dev_has_iommu(&pdev->dev))
-		return 0;
 
-	guard(mutex)(&group->mutex);
+	group = pci_reset_group_lock(pdev);
+	if (IS_ERR(group))
+		return PTR_ERR(group);
+	if (!group)
+		return pci_reset_prepare_without_group(pdev);
 
 	gdev = __dev_to_gdev(&pdev->dev);
-	if (WARN_ON(!gdev))
+	if (WARN_ON(!gdev)) {
+		mutex_unlock(&group->mutex);
+		iommu_group_put(group);
+		mutex_unlock(&iommu_probe_device_lock);
 		return -ENODEV;
+	}
 
-	if (gdev->reset_depth++)
+	if (pdev->reset_iommu_depth || gdev->reset_depth) {
+		if (!pdev->reset_iommu_depth || !gdev->reset_depth ||
+		    gdev->reset_cookie != pdev->reset_iommu_cookie) {
+			mutex_unlock(&group->mutex);
+			iommu_group_put(group);
+			mutex_unlock(&iommu_probe_device_lock);
+			return -EAGAIN;
+		}
+		gdev->reset_depth++;
+		pdev->reset_iommu_depth++;
+		mutex_unlock(&group->mutex);
+		iommu_group_put(group);
+		mutex_unlock(&iommu_probe_device_lock);
 		return 0;
+	}
+	if (pci_reset_group_alias_unsupported(pdev, group, gdev)) {
+		mutex_unlock(&group->mutex);
+		iommu_group_put(group);
+		mutex_unlock(&iommu_probe_device_lock);
+		return -EOPNOTSUPP;
+	}
+	gdev->reset_depth = 1;
 
 	ret = __iommu_group_alloc_blocking_domain(group);
 	if (ret) {
 		gdev->reset_depth--;
+		mutex_unlock(&group->mutex);
+		iommu_group_put(group);
+		mutex_unlock(&iommu_probe_device_lock);
 		return ret;
 	}
 
@@ -4185,6 +4270,9 @@ int pci_dev_reset_iommu_prepare(struct pci_dev *pdev)
 					    old_domain);
 		if (ret) {
 			gdev->reset_depth--;
+			mutex_unlock(&group->mutex);
+			iommu_group_put(group);
+			mutex_unlock(&iommu_probe_device_lock);
 			return ret;
 		}
 	}
@@ -4211,7 +4299,13 @@ int pci_dev_reset_iommu_prepare(struct pci_dev *pdev)
 		}
 	}
 
+	gdev->reset_cookie = ++pci_reset_cookie;
+	pdev->reset_iommu_cookie = gdev->reset_cookie;
+	pdev->reset_iommu_depth = 1;
 	group->recovery_cnt++;
+	mutex_unlock(&group->mutex);
+	iommu_group_put(group);
+	mutex_unlock(&iommu_probe_device_lock);
 	return ret;
 }
 EXPORT_SYMBOL_GPL(pci_dev_reset_iommu_prepare);
@@ -4251,6 +4345,90 @@ static bool group_device_dma_alias_is_blocked(struct iommu_group *group,
 	return false;
 }
 
+static int __iommu_group_attach_device(struct iommu_group *group,
+				       struct group_device *gdev,
+				       bool *attach_skipped)
+{
+	lockdep_assert_held(&group->mutex);
+	if (group_device_dma_alias_is_blocked(group, gdev)) {
+		if (attach_skipped)
+			*attach_skipped = true;
+		return -EBUSY;
+	}
+	return __iommu_device_set_domain(group, gdev->dev, group->domain, NULL, 0);
+}
+
+static bool pci_reset_group_alias_unsupported(struct pci_dev *pdev,
+					      struct iommu_group *group,
+					      struct group_device *gdev)
+{
+	struct group_device *sibling;
+
+	lockdep_assert_held(&group->mutex);
+	for_each_group_device(group, sibling) {
+		if (sibling == gdev || !dev_is_pci(sibling->dev) ||
+		    !dev_has_iommu(sibling->dev))
+			continue;
+		if (pci_for_each_dma_alias(pdev, group_device_cmp_dma_alias,
+					   to_pci_dev(sibling->dev)))
+			return true;
+	}
+	return false;
+}
+
+static struct iommu_group *pci_reset_group_lock(struct pci_dev *pdev)
+{
+	struct iommu_group *group;
+
+	mutex_lock(&iommu_probe_device_lock);
+	if (!pci_ats_supported(pdev) || !dev_has_iommu(&pdev->dev)) {
+		mutex_unlock(&iommu_probe_device_lock);
+		return NULL;
+	}
+	group = pdev->dev.iommu_group;
+	if (!group) {
+		mutex_unlock(&iommu_probe_device_lock);
+		return ERR_PTR(-ENODEV);
+	}
+	iommu_group_ref_get(group);
+	mutex_lock(&group->mutex);
+	return group;
+}
+
+bool pci_dev_reset_iommu_required(struct pci_dev *pdev)
+{
+	guard(mutex)(&iommu_probe_device_lock);
+	return pci_ats_supported(pdev) && dev_has_iommu(&pdev->dev);
+}
+EXPORT_SYMBOL_GPL(pci_dev_reset_iommu_required);
+
+bool pci_dev_reset_iommu_alias_unsupported(struct pci_dev *pdev)
+{
+	struct iommu_group *group = NULL;
+	struct group_device *gdev;
+	bool unsupported;
+
+	group = pci_reset_group_lock(pdev);
+	if (IS_ERR(group))
+		return true;
+	if (!group)
+		return false;
+	gdev = __dev_to_gdev(&pdev->dev);
+	if (WARN_ON(!gdev)) {
+		mutex_unlock(&group->mutex);
+		iommu_group_put(group);
+		mutex_unlock(&iommu_probe_device_lock);
+		return true;
+	}
+
+	unsupported = pci_reset_group_alias_unsupported(pdev, group, gdev);
+	mutex_unlock(&group->mutex);
+	iommu_group_put(group);
+	mutex_unlock(&iommu_probe_device_lock);
+	return unsupported;
+}
+EXPORT_SYMBOL_GPL(pci_dev_reset_iommu_alias_unsupported);
+
 /**
  * pci_dev_reset_iommu_done() - Restore IOMMU after a PCI device reset is done
  * @pdev: PCI device that has finished a reset routine
@@ -4267,28 +4445,60 @@ static bool group_device_dma_alias_is_blocked(struct iommu_group *group,
  */
 void pci_dev_reset_iommu_done(struct pci_dev *pdev)
 {
-	struct iommu_group *group = pdev->dev.iommu_group;
+	struct iommu_group *group = NULL;
 	struct group_device *gdev;
 	unsigned long pasid;
 	void *entry;
 
-	if (!pci_ats_supported(pdev) || !dev_has_iommu(&pdev->dev))
-		return;
 
-	guard(mutex)(&group->mutex);
+	group = pci_reset_group_lock(pdev);
+	if (IS_ERR(group) || !group) {
+		pci_reset_done_without_group(pdev);
+		return;
+	}
 
 	gdev = __dev_to_gdev(&pdev->dev);
-	if (WARN_ON(!gdev))
+	if (WARN_ON(!gdev)) {
+		pci_reset_done_stale_locked(pdev);
+		mutex_unlock(&group->mutex);
+		iommu_group_put(group);
+		mutex_unlock(&iommu_probe_device_lock);
+		return;
+	}
+
+	if (gdev->reset_cookie != pdev->reset_iommu_cookie) {
+		if (!pci_reset_done_stale_locked(pdev))
+			WARN_ON(1);
+		mutex_unlock(&group->mutex);
+		iommu_group_put(group);
+		mutex_unlock(&iommu_probe_device_lock);
 		return;
+	}
 
 	/* Unbalanced done() calls would underflow the counter */
-	if (WARN_ON(gdev->reset_depth == 0))
+	if (WARN_ON(!gdev->reset_depth || !pdev->reset_iommu_depth)) {
+		mutex_unlock(&group->mutex);
+		iommu_group_put(group);
+		mutex_unlock(&iommu_probe_device_lock);
 		return;
-	if (--gdev->reset_depth)
+	}
+	gdev->reset_depth--;
+	pdev->reset_iommu_depth--;
+	if (gdev->reset_depth) {
+		mutex_unlock(&group->mutex);
+		iommu_group_put(group);
+		mutex_unlock(&iommu_probe_device_lock);
 		return;
+	}
+	pdev->reset_iommu_cookie = 0;
+	gdev->reset_cookie = 0;
 
-	if (WARN_ON(!group->blocking_domain))
+	if (WARN_ON(!group->blocking_domain)) {
+		mutex_unlock(&group->mutex);
+		iommu_group_put(group);
+		mutex_unlock(&iommu_probe_device_lock);
 		return;
+	}
 
 	if (group_device_dma_alias_is_blocked(group, gdev)) {
 		/*
@@ -4341,6 +4551,9 @@ void pci_dev_reset_iommu_done(struct pci_dev *pdev)
 
 	if (!WARN_ON(group->recovery_cnt == 0))
 		group->recovery_cnt--;
+	mutex_unlock(&group->mutex);
+	iommu_group_put(group);
+	mutex_unlock(&iommu_probe_device_lock);
 }
 EXPORT_SYMBOL_GPL(pci_dev_reset_iommu_done);
 
diff --git a/drivers/pci/ats.c b/drivers/pci/ats.c
index 9cb23780093d..34147f86376f 100644
--- a/drivers/pci/ats.c
+++ b/drivers/pci/ats.c
@@ -43,8 +43,11 @@ bool pci_ats_supported(struct pci_dev *dev)
 	if (!dev->ats_cap || dev->untrusted)
 		return false;
 
-	if (dev->is_virtfn)
-		return pci_ats_supported(pci_physfn(dev));
+	if (dev->is_virtfn) {
+		if (!dev->physfn)
+			return false;
+		return pci_ats_supported(dev->physfn);
+	}
 
 	return true;
 }
diff --git a/include/linux/iommu.h b/include/linux/iommu.h
index ef5043752a36..7682cd7e6d9f 100644
--- a/include/linux/iommu.h
+++ b/include/linux/iommu.h
@@ -1225,6 +1225,8 @@ void iommu_free_global_pasid(ioasid_t pasid);
 /* PCI device reset functions */
 int pci_dev_reset_iommu_prepare(struct pci_dev *pdev);
 void pci_dev_reset_iommu_done(struct pci_dev *pdev);
+bool pci_dev_reset_iommu_required(struct pci_dev *pdev);
+bool pci_dev_reset_iommu_alias_unsupported(struct pci_dev *pdev);
 #else /* CONFIG_IOMMU_API */
 
 struct iommu_ops {};
@@ -1557,6 +1559,16 @@ static inline int pci_dev_reset_iommu_prepare(struct pci_dev *pdev)
 static inline void pci_dev_reset_iommu_done(struct pci_dev *pdev)
 {
 }
+
+static inline bool pci_dev_reset_iommu_required(struct pci_dev *pdev)
+{
+	return false;
+}
+
+static inline bool pci_dev_reset_iommu_alias_unsupported(struct pci_dev *pdev)
+{
+	return false;
+}
 #endif /* CONFIG_IOMMU_API */
 
 #ifdef CONFIG_IRQ_MSI_IOMMU
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 4c1b1e557a60..91f56604f9cc 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -593,6 +593,10 @@ struct pci_dev {
 
 	/* These methods index pci_reset_fn_methods[] */
 	u8 reset_methods[PCI_NUM_RESET_METHODS]; /* In priority order */
+#ifdef CONFIG_IOMMU_API
+	u64 reset_iommu_cookie;
+	unsigned int reset_iommu_depth;
+#endif
 
 	struct gpio_desc *wake;		/* WAKE# GPIO */
 
-- 
2.47.3


