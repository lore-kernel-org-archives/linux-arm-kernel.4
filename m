Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8A3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 07:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L4Wr4MyR;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xZ/jpkuk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W7CkIAwTV9BsqeNh0anBm/BT29G2nz/Kps+/cgSAWyE=; b=L4Wr4MyR0bWCbs
	q71ZcR7myz1cvxih95JfeEuReXKB59t6JFXHW1J+uSjAbYKVb5/r/Tn4VQKsLfOSL+YR+oLvSvKlY
	gt1IC1Dup2K8jfae0Rn+cdOIYXQdVSDNuVZEz8cGsAGxB3XwZ8VA1QDnbmzcJdzJYmh28GSdjYVRW
	L3ZWRdXX+owpv/6MfpSvPWaUP5lUpbT0WbVd/0tv0ygYZPnDuGI2Bzx0/ZRuG9S80Y9cGz612K+JL
	JBjI1HmOYvG6HnLiP61z6b+bnNzsrZA9TamaNu3A9g5FWl2OKps0yw8VjX4IshoVKlFx1uxaFgPjq
	2Sy+nhLliJNGC1PCL1Yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgH3q-0000000CjZy-03Qz;
	Wed, 23 Dec 2026 07:46:59 +0000
Received: from out199-18.us.a.mail.aliyun.com ([47.90.199.18])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgH1B-0000000Ciou-2evC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 07:44:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798011849; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=W7CkIAwTV9BsqeNh0anBm/BT29G2nz/Kps+/cgSAWyE=;
	b=xZ/jpkukWISJAJiipWEcZyRM7eKS/G50jULRncMrIHQeMVU/FeYe7mzKebORdisQwQ8Q26mJcsVNlyuJ7tHm55Plia96HOmBOyL9HUdD5z1kM0r1h1xXBoQUxeLfrfPTTiF3QB0jTM4VO8Te7kR5Iy85x5T3h7jSbFc3fT0irD8=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R211e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=37;SR=0;TI=SMTPD_---0XIEc0oY_1798011845;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIEc0oY_1798011845 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 15:44:07 +0800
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
Subject: [PATCH v3 8/9] VFIO: PCI: Retain reset slot references
Date: Wed, 23 Dec 2026 15:43:34 +0800
Message-ID: <20261223074336.1022834-9-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
References: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_234417_505958_48F05001 
X-CRM114-Status: GOOD (  18.40  )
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
X-Spam-Status: No, score=-27.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Device-set registration and reset probing must use the same PCI slot
object throughout the VFIO device lifetime. Switch all reset probes to
the device-based helpers and retain the slot kobject returned by
pci_probe_reset_dev_slot().

Release that reference after the device set is torn down, while holding
pci_slot_mutex, and keep the PCI-specific pointer in
vfio_pci_core_device so non-PCI configurations are unaffected.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/pci/pci.c                |  1 +
 drivers/vfio/pci/vfio_pci_core.c | 41 +++++++++++++++++++++++++-------
 include/linux/vfio_pci_core.h    |  1 +
 3 files changed, 35 insertions(+), 8 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index a32623b2f78a..5738e76d7035 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -38,6 +38,7 @@
 #include "pci.h"
 
 DEFINE_MUTEX(pci_slot_mutex);
+EXPORT_SYMBOL_GPL(pci_slot_mutex);
 
 const char *pci_power_names[] = {
 	"error", "D0", "D1", "D2", "D3hot", "D3cold", "unknown",
diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
index 677d44d0b892..dc2d0c6f1614 100644
--- a/drivers/vfio/pci/vfio_pci_core.c
+++ b/drivers/vfio/pci/vfio_pci_core.c
@@ -961,6 +961,7 @@ struct vfio_pci_walk_info {
 	int (*fn)(struct pci_dev *pdev, void *data);
 	void *data;
 	struct pci_dev *pdev;
+	struct pci_slot *slot_obj;
 	bool slot;
 	int ret;
 };
@@ -969,7 +970,8 @@ static int vfio_pci_walk_wrapper(struct pci_dev *pdev, void *data)
 {
 	struct vfio_pci_walk_info *walk = data;
 
-	if (!walk->slot || vfio_pci_dev_below_slot(pdev, walk->pdev->slot))
+	if (!walk->slot ||
+	    (walk->slot_obj && vfio_pci_dev_below_slot(pdev, walk->slot_obj)))
 		walk->ret = walk->fn(pdev, walk->data);
 
 	return walk->ret;
@@ -984,7 +986,14 @@ static int vfio_pci_for_each_slot_or_bus(struct pci_dev *pdev,
 		.fn = fn, .data = data, .pdev = pdev, .slot = slot, .ret = 0,
 	};
 
+	mutex_lock(&pci_slot_mutex);
+	walk.slot_obj = pdev->slot;
+	if (walk.slot_obj)
+		kobject_get(&walk.slot_obj->kobj);
 	pci_walk_bus(pdev->bus, vfio_pci_walk_wrapper, &walk);
+	if (walk.slot_obj)
+		kobject_put(&walk.slot_obj->kobj);
+	mutex_unlock(&pci_slot_mutex);
 
 	return walk.ret;
 }
@@ -1351,7 +1360,7 @@ static int vfio_pci_ioctl_get_pci_hot_reset_info(
 	hdr.flags = 0;
 
 	/* Can we do a slot or bus reset or neither? */
-	if (!pci_probe_reset_slot(vdev->pdev->slot))
+	if (!pci_probe_reset_dev(vdev->pdev))
 		slot = true;
 	else if (pci_probe_reset_bus(vdev->pdev->bus))
 		return -ENODEV;
@@ -1503,7 +1512,7 @@ static int vfio_pci_ioctl_pci_hot_reset(struct vfio_pci_core_device *vdev,
 		return -EINVAL;
 
 	/* Can we do a slot or bus reset or neither? */
-	if (!pci_probe_reset_slot(vdev->pdev->slot))
+	if (!pci_probe_reset_dev(vdev->pdev))
 		slot = true;
 	else if (pci_probe_reset_bus(vdev->pdev->bus))
 		return -ENODEV;
@@ -2331,6 +2340,12 @@ void vfio_pci_core_release_dev(struct vfio_device *core_vdev)
 	struct vfio_pci_core_device *vdev =
 		container_of(core_vdev, struct vfio_pci_core_device, vdev);
 
+	if (vdev->slot_kobj) {
+		mutex_lock(&pci_slot_mutex);
+		kobject_put(vdev->slot_kobj);
+		vdev->slot_kobj = NULL;
+		mutex_unlock(&pci_slot_mutex);
+	}
 	vfio_pci_free_excluded_ranges(vdev);
 	mutex_destroy(&vdev->igate);
 	mutex_destroy(&vdev->ioeventfds_lock);
@@ -2343,6 +2358,7 @@ int vfio_pci_core_register_device(struct vfio_pci_core_device *vdev)
 {
 	struct pci_dev *pdev = vdev->pdev;
 	struct device *dev = &pdev->dev;
+	struct pci_slot *reset_slot = NULL;
 	int ret;
 
 	/* Drivers must set a name.  Required for sequestering SR-IOV VFs */
@@ -2380,8 +2396,10 @@ int vfio_pci_core_register_device(struct vfio_pci_core_device *vdev)
 
 	if (pci_is_root_bus(pdev->bus) || pdev->is_virtfn) {
 		ret = vfio_assign_device_set(&vdev->vdev, vdev);
-	} else if (!pci_probe_reset_slot(pdev->slot)) {
-		ret = vfio_assign_device_set(&vdev->vdev, pdev->slot);
+	} else if (!pci_probe_reset_dev_slot(pdev, &reset_slot)) {
+		ret = vfio_assign_device_set(&vdev->vdev, reset_slot);
+		if (reset_slot)
+			vdev->slot_kobj = &reset_slot->kobj;
 	} else {
 		/*
 		 * If there is no slot reset support for this device, the whole
@@ -2390,8 +2408,15 @@ int vfio_pci_core_register_device(struct vfio_pci_core_device *vdev)
 		ret = vfio_assign_device_set(&vdev->vdev, pdev->bus);
 	}
 
-	if (ret)
+	if (ret) {
+		if (reset_slot) {
+			mutex_lock(&pci_slot_mutex);
+			kobject_put(&reset_slot->kobj);
+			mutex_unlock(&pci_slot_mutex);
+			vdev->slot_kobj = NULL;
+		}
 		return ret;
+	}
 	ret = vfio_pci_vf_init(vdev);
 	if (ret)
 		return ret;
@@ -2586,12 +2611,12 @@ vfio_pci_dev_set_resettable(struct vfio_device_set *dev_set)
 				vdev.dev_set_list)->pdev;
 
 	/* pci_reset_bus() is supported */
-	if (pci_probe_reset_slot(pdev->slot) && pci_probe_reset_bus(pdev->bus))
+	if (pci_probe_reset_dev(pdev) && pci_probe_reset_bus(pdev->bus))
 		return NULL;
 
 	if (vfio_pci_for_each_slot_or_bus(pdev, vfio_pci_is_device_in_set,
 					  dev_set,
-					  !pci_probe_reset_slot(pdev->slot)))
+					  !pci_probe_reset_dev(pdev)))
 		return NULL;
 	return pdev;
 }
diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
index e1c5dfb8b193..4737e04cc032 100644
--- a/include/linux/vfio_pci_core.h
+++ b/include/linux/vfio_pci_core.h
@@ -110,6 +110,7 @@ static inline int vfio_pci_core_get_dmabuf_phys(
 struct vfio_pci_core_device {
 	struct vfio_device	vdev;
 	struct pci_dev		*pdev;
+	struct kobject		*slot_kobj;
 	const struct vfio_pci_device_ops *pci_ops;
 	void __iomem		*barmap[PCI_STD_NUM_BARS];
 	bool			bar_mmap_supported[PCI_STD_NUM_BARS];
-- 
2.47.3


