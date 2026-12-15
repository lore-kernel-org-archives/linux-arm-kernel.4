Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D077606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:47:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jmnbS7yZ;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mUDlk01w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dtlodQ8YvEALRO5ddPPSx6Ylqc2id5gizQVxpH/S7eo=; b=jmnbS7yZvCme6RSq3GlF89HeHm
	zuGgZj4NnPur6xHMOO7tqHEtz9PbcOo1TGhK+TJbYJWj9hWuwThdrrC/cshvmThHaq+86ln4r/Uy3
	Gur2pXP6dGWwH6MvoRENXF0jVCP/3HkgvaanEM/klV63DEi8uVlOsIw7oOFt27J48OnGwH2VCv1jT
	HKf+iyj8U3bzklmXGImtag32Qqh9AmNTWorvS1NQDpgs8RzHc7I9iIX3QFPaID6KASv/4wf7GP5yP
	mF4vvNIXZLOtqfqYFjzXBBYm6isSA/kMIVFkG7CG0opsXyZZJQFK3dKckICY2YnGZOA8Z89zuOXkb
	PeaFy0/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRwQ-0000000AXcn-3808;
	Tue, 15 Dec 2026 12:47:38 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRwN-0000000AXcF-3zCd
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:47:37 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 37F2A143D;
	Tue, 15 Dec 2026 04:47:30 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 147B93F86F;
	Tue, 15 Dec 2026 04:47:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797338852; bh=FmheRshzs1s2neUjuDqxkn/b7QnQCdnfFyEu3UxdiEo=;
	h=From:To:Cc:Subject:Date:From;
	b=mUDlk01wE0qOH+sQaflGJv0BT1Zfpm4EuyN2//rIhAb+ITHzD+SMp6ug42cEZUVZo
	 Ro1Vbk70idT2S1mVe48aKzg95EJgwJIOlMqqK1M/h+lVee84eHA6CKOlz4MhaTbp0x
	 btiRsSxYRPMgOsQ8vMMaDOoEvlTGjfDjsfHOXuSA=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Radu Rendec <radu@rendec.net>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Nianyao Tang <tangnianyao@huawei.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] irqchip/gic-v3-its: Work around GIC-700/700T/720AE VMAPP errata
Date: Tue, 15 Dec 2026 12:47:01 +0000
Message-Id: <20261215124701.3374208-1-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_044736_068029_7D85ED2D 
X-CRM114-Status: GOOD (  19.35  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GICv4.1 defines VMAPP {V=0} as self-synchronising, so the driver does
not follow it with a VSYNC. On GIC-700 (erratum 4850137), GIC-700T
(erratum 4860755) and GIC-720AE (erratum 4860751), the ITS advances
GITS_CREADR without waiting for the Distributor to complete the unmap.
As a result:

- the virtual pending table can still be read or written for some time
  after a VMAPP {V=0, Alloc=1};

- a VMAPP {V=0, Alloc=0} and a VMAPP {V=0, Alloc=1} issued on different
  ITSs can be reordered, leading to spurious VMAPP_NO_MAP errors.

The erratum requires a SYNC or VSYNC on the same ITS after the VMAPP.
Use a VSYNC: on affected parts, keep the vPE as the sync object for
the unmap, so that the driver follows it with a VSYNC as on GICv4.0.
The driver waits for the VSYNC before unmapping the vPE from the next
ITS, which also takes care of the reordering.

This VSYNC was removed by commit 80e9963fb3b5 ("irqchip/gic-v3-its:
Fix VSYNC referencing an unmapped VPE on GIC v4.1"), since the
architecture allows a VSYNC to a vPE that is not mapped to generate
an SError. The affected parts do not report an error in this case.

No fixed revision is currently documented. Match by product ID and
implementer, leaving the workaround enabled for all revisions of
these products.

The additional VSYNC is only issued when unmapping a vPE; it does
not add overhead to the normal interrupt delivery or vCPU load/put
paths.

Suggested-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Jia He <justin.he@arm.com>
---
 Documentation/arch/arm64/silicon-errata.rst |  6 ++++
 drivers/irqchip/irq-gic-v3-its.c            | 33 +++++++++++++++++++--
 2 files changed, 37 insertions(+), 2 deletions(-)

diff --git a/Documentation/arch/arm64/silicon-errata.rst b/Documentation/arch/arm64/silicon-errata.rst
index bffaa46c664b..e7a9cea22519 100644
--- a/Documentation/arch/arm64/silicon-errata.rst
+++ b/Documentation/arch/arm64/silicon-errata.rst
@@ -299,6 +299,12 @@ stable kernels.
 +----------------+-----------------+-----------------+-----------------------------+
 | ARM            | GIC-700         | #2941627        | ARM64_ERRATUM_2941627       |
 +----------------+-----------------+-----------------+-----------------------------+
+| ARM            | GIC-700         | #4850137        | N/A                         |
++----------------+-----------------+-----------------+-----------------------------+
+| ARM            | GIC-700T        | #4860755        | N/A                         |
++----------------+-----------------+-----------------+-----------------------------+
+| ARM            | GIC-720AE       | #4860751        | N/A                         |
++----------------+-----------------+-----------------+-----------------------------+
 | ARM            | SI L1           | #4311569        | ARM64_ERRATUM_4311569       |
 +----------------+-----------------+-----------------+-----------------------------+
 | ARM            | CMN-650         | #3642720        | N/A                         |
diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-its.c
index 86222ce8b901..e12c7df533b8 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -49,6 +49,7 @@
 #define ITS_FLAGS_WORKAROUND_CAVIUM_23144	(1ULL << 2)
 #define ITS_FLAGS_FORCE_NON_SHAREABLE		(1ULL << 3)
 #define ITS_FLAGS_WORKAROUND_HISILICON_162100801	(1ULL << 4)
+#define ITS_FLAGS_VMAPP_NEEDS_VSYNC		(1ULL << 5)
 
 #define RD_LOCAL_LPI_ENABLED                    BIT(0)
 #define RD_LOCAL_PENDTABLE_PREALLOCATED         BIT(1)
@@ -895,9 +896,11 @@ static struct its_vpe *its_build_vmapp_cmd(struct its_node *its,
 			its_encode_alloc(cmd, alloc);
 			/*
 			 * Unmapping a VPE is self-synchronizing on GICv4.1,
-			 * no need to issue a VSYNC.
+			 * no need to issue a VSYNC, except on parts that can
+			 * still write to the VPT after the unmap.
 			 */
-			vpe = NULL;
+			if (!(its->flags & ITS_FLAGS_VMAPP_NEEDS_VSYNC))
+				vpe = NULL;
 		}
 
 		goto out;
@@ -4892,6 +4895,14 @@ static bool its_set_non_coherent(void *data)
 	return true;
 }
 
+static bool its_enable_vmapp_vsync(void *data)
+{
+	struct its_node *its = data;
+
+	its->flags |= ITS_FLAGS_VMAPP_NEEDS_VSYNC;
+	return true;
+}
+
 static bool __maybe_unused its_enable_quirk_hip09_162100801(void *data)
 {
 	struct its_node *its = data;
@@ -4988,6 +4999,24 @@ static const struct gic_quirk its_quirks[] = {
 		.init   = its_enable_rk3588001,
 	},
 #endif
+	{
+		.desc	= "ITS: GIC-700 erratum 4850137",
+		.iidr	= 0x0400043b,
+		.mask	= 0xff000fff,
+		.init	= its_enable_vmapp_vsync,
+	},
+	{
+		.desc	= "ITS: GIC-700T erratum 4860755",
+		.iidr	= 0x0800043b,
+		.mask	= 0xff000fff,
+		.init	= its_enable_vmapp_vsync,
+	},
+	{
+		.desc	= "ITS: GIC-720AE erratum 4860751",
+		.iidr	= 0x0700043b,
+		.mask	= 0xff000fff,
+		.init	= its_enable_vmapp_vsync,
+	},
 	{
 		.desc   = "ITS: non-coherent attribute",
 		.property = "dma-noncoherent",

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.34.1


