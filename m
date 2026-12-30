Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D859606A689
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 09:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q5N4LRFP;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=HUWxVD/p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=R37HhKOBKAIX8MULjcF3XpOgJU7UMZtY1zPIVZ5WBcg=; b=Q5N4LRFPlsOET7
	ExClsmIJpF3SdzKD+QiOg7H/4wHByodSgq90sqgQiYpQPsxieI88tuuP9UFubSEOXc7Eaf3s9FeAl
	FlqU8PuhNTb4EpT8sizql1tOTRBH57kPhBNlBD/8GSVa3Uc9vGFsdXoy8jOVuha0X874O2mx+Hv/3
	mLjPFXCtYWy4r/9gDJsZeqt5oWuIRYhT0PpgXqXmDDjrmFbQXWcDhg+ZejkInHEXO/nxWvqRg4i/o
	65pKjeHOk+QIe0WMnLNCsCUrboc2PgKZzjR+C3VYH53+mHn0Y8MYIMDmBApXzhrj6f2CaMK84XTOB
	39kmiwTUByeGWJ9yOkig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipa9-00000005IgI-37r3;
	Wed, 30 Dec 2026 09:02:53 +0000
Received: from out30-131.freemail.mail.aliyun.com ([115.124.30.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipa6-00000005Ifg-1RlM
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 09:02:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798621368; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=R37HhKOBKAIX8MULjcF3XpOgJU7UMZtY1zPIVZ5WBcg=;
	b=HUWxVD/p/SGqeJLwkU2QsAT1lyRd8f9E+Ng/X4LE8FtI5Nz8+YJIN2BbgSiMLLZIFiTuar33THhdjVEnC8WiqbklXDYnObr0KF6FqivNhi0HA2ctCQx5ChD+3Yea4bNPyz55WrINmFBlk257u6BMrouKR6clya7z57P8n3ZeCWA=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037045043;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=37;SR=0;TI=SMTPD_---0XJ4xfGw_1798621363;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XJ4xfGw_1798621363 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 17:02:45 +0800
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
Subject: [PATCH v4 0/9] PCI: Block IOMMU activity during slot and bus resets
Date: Wed, 30 Dec 2026 17:02:25 +0800
Message-ID: <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
References: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_010250_560900_D2CD86CC 
X-CRM114-Status: GOOD (  11.33  )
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Slot and bus resets can reset several functions and downstream devices.
This series blocks IOMMU activity before the physical reset and restores
it before driver reset_done callbacks.

The reset path uses referenced scopes and rechecks the topology. It
restores PCI config, ACS and PASID state before IOMMU RID/PASID state and
ATS re-enable, then invokes driver callbacks only after the entire scope
has recovered.

It also fixes reset object lifetime and lock context handling for IOMMU
groups, hotplug slots and subordinate buses, and propagates transient
reset serialization failures through PowerPC EEH.

Ordinary function reset behavior is unchanged. AER PCI_RESET_NO_RESTORE
is outside the new IOMMU blocking coverage.

---

Changes in v4:
- Complete locked link retraining and rollback, fail-fast public reset
  locking and PowerNV -EAGAIN propagation.
- Track reset cookie/depth across nested completion and release/reprobe;
  reject blocked-alias probing and avoid release-domain attachment after
  pre-attach rejection.
- Use stable VFIO slot membership, per-slot multi-slot reset and precise
  -ENOTTY-only fallback.
- Expand production-path KUnit coverage to 39 cases, including hotplug
  alias probing, deinit, retrain contention and multi-slot cleanup.
- Fix intermediate-build dependencies, reduced-configuration stubs and
  kernel-doc.

Validation:
- ARM64 W=1 object builds at each of the nine patches.
- LOCKDEP, no-LOCKDEP and KASAN+DEBUG_KOBJECT_RELEASE QEMU: 39/39 each.
- PowerPC PowerNV hotplug, EEH and pseries objects built with Clang 17
  and LLD.
- Reduced builds: no-IOMMU, no-IOV, no-KUnit, PCI_QUIRKS=n and
  PCIEPORTBUS=n.
- L3 security review: no findings.
- checkpatch: no errors.

AI-assisted code analysis and KUnit development were used during this
rework.

v3: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>

Jiangtian Feng (9):
  IOMMU: Add safe group handling for PCI resets
  PCI: Retain slot and bus references during resets
  PCI: Serialize hotplug resets and add locked bus wait
  PCI: host-common: Use locked reset during root-port recovery
  powerpc/EEH: Propagate rescan lock state through PE resets
  PCI: Serialize public bridge resets with rescan/remove
  PCI: Block IOMMU activity during slot and bus resets
  VFIO: PCI: Retain reset slot references
  PCI: KUnit: Test IOMMU-aware slot and bus resets

 arch/powerpc/include/asm/eeh.h               |    2 +-
 arch/powerpc/include/asm/ppc-pci.h           |    1 +
 arch/powerpc/kernel/eeh.c                    |   46 +-
 arch/powerpc/kernel/eeh_driver.c             |    2 +-
 arch/powerpc/platforms/powernv/eeh-powernv.c |   15 +-
 arch/powerpc/platforms/pseries/eeh_pseries.c |    3 +-
 drivers/iommu/iommu-priv.h                   |   11 +
 drivers/iommu/iommu.c                        |  354 +++-
 drivers/pci/Kconfig                          |   10 +
 drivers/pci/ats.c                            |    7 +-
 drivers/pci/controller/pci-host-common.c     |    2 -
 drivers/pci/hotplug/pci_hotplug_core.c       |    9 +-
 drivers/pci/hotplug/pciehp.h                 |    6 +-
 drivers/pci/hotplug/pciehp_ctrl.c            |    2 +-
 drivers/pci/hotplug/pciehp_hpc.c             |   22 +-
 drivers/pci/hotplug/pciehp_pci.c             |   30 +-
 drivers/pci/hotplug/pnv_php.c                |   12 +-
 drivers/pci/hotplug/s390_pci_hpc.c           |    3 +-
 drivers/pci/iov.c                            |   10 +-
 drivers/pci/pci.c                            | 1046 ++++++++--
 drivers/pci/pci.h                            |    9 +
 drivers/pci/pci_kunit_group_test.c           |  691 +++++++
 drivers/pci/pci_kunit_test.c                 | 1941 ++++++++++++++++++
 drivers/pci/pcie/bwctrl.c                    |   33 +-
 drivers/pci/quirks.c                         |   30 +-
 drivers/pci/slot.c                           |   13 +-
 drivers/vfio/pci/vfio_pci_core.c             |   55 +-
 include/linux/iommu.h                        |   12 +
 include/linux/pci.h                          |   17 +
 include/linux/pci_hotplug.h                  |    4 +-
 include/linux/vfio_pci_core.h                |    1 +
 31 files changed, 4157 insertions(+), 242 deletions(-)
 create mode 100644 drivers/pci/pci_kunit_group_test.c
 create mode 100644 drivers/pci/pci_kunit_test.c


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.47.3


