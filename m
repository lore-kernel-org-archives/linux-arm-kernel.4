Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606A8606A321
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 08:16:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=shjhLcvG;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Hl5jOpws
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Ln/cojCIWY6S5yz9bAEDwPi8/PquVelalRP2VyimPGs=; b=shjhLcvGi3XgvriXrmP1S5unFR
	r6itiX4d44/iFvHra2cJuDvzatk3tqmP4plGjILKkU2qDkxZBSy5ocfszEzlGqhL+wfJzga9SaWR4
	iTnu3OzjlaHDKtw7QDAbnkSDocBCc/B5QiOljdTxUchHaUw8/25xmxqcTawDbCloJV2PiidyY2D+b
	NHYmmFIWtCiZqtDjQ153oVMUp/O+q5yrboh8N6H/wxMKTmpsoltP4+vdEx+wEtRQ0/TyVDRdsZhDR
	+6m7CLuql4+gsgbpiYmqeH3Z00U1A4bDGtQZeOTsObaInnBxK+fpvG84Xn475LB2D2vw/RRo7/UW0
	7PqvCDIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTtQ-00000004tHS-2axy;
	Mon, 07 Dec 2026 08:16:16 +0000
Received: from canpmsgout03.his.huawei.com ([113.46.200.218])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTtM-00000004tGi-1tuO
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 08:16:15 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Ln/cojCIWY6S5yz9bAEDwPi8/PquVelalRP2VyimPGs=;
	b=Hl5jOpwsVB0XTO7j85eCkAI7mMXY/43pBm7DP3kmjJLBbmD578GM0DZUO2wRQBGfXDdI+HRp4
	DsBCvOyrq1CjrzV9VhvjPC6jKvtdzLGX5mEVGwvRs7f583xcJQ/YFMsqv94cl6MQCxbr9WH0Q9E
	geWq9LWN9RjcqovtgHjaqDU=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jjZdS2bgdzpSv2;
	Mon,  7 Dec 2026 16:14:36 +0800 (CST)
Received: from whupemo200006.china.huawei.com (unknown [7.152.185.252])
	by mail.maildlp.com (Postfix) with ESMTPS id F401740537;
	Mon,  7 Dec 2026 16:15:59 +0800 (CST)
Received: from DESKTOP-8RFUVS3.china.huawei.com (10.174.178.219) by
 whupemo200006.china.huawei.com (7.152.185.252) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 16:15:58 +0800
From: Zenghui Yu <yuzenghui@huawei.com>
To: <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
CC: <maz@kernel.org>, <lpieralisi@kernel.org>, <tglx@kernel.org>,
	<radu@rendec.net>, <wangzhigang17@huawei.com>, Zenghui Yu
	<yuzenghui@huawei.com>
Subject: [PATCH v2] irqchip/gic-v5: Replace the dead linear IST ID cap with a build-time check
Date: Mon, 7 Dec 2026 16:15:54 +0800
Message-ID: <20261207081554.404-1-yuzenghui@huawei.com>
X-Mailer: git-send-email 2.23.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 whupemo200006.china.huawei.com (7.152.185.252)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_001613_374402_77D1FD8B 
X-CRM114-Status: GOOD (  22.94  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

gicv5_irs_init_ist_linear() has a cap intended to keep the linear IST
within the kmalloc() limit. It is broken in two ways:

(a) It adds @istsz instead of subtracting it when computing the ID bits;

(b) and it only updates its local lpi_id_bits, so the caller keeps using
    the original, uncapped value when publishing the LPI ID space
    (gicv5_init_lpis()).

The branch is dead code, though.

On 1-level-only HW, lpi_id_bits is at most max(LPI_ID_BITS_LINEAR,
MIN_LPI_ID_BITS). We currently choose LPI_ID_BITS_LINEAR as 12; and
MIN_LPI_ID_BITS is at most 14 as per the architecture. A table with 14 LPI
ID bits and 16-byte ISTEs is 256KB, while KMALLOC_MAX_SIZE is 4MB on arm64
with 4K pages and larger with 16K/64K pages.

On 2-level-capable HW, a linear table is used only when the whole ID space
fits in one L2 table. The table is then at most 64KB, which is far smaller
than KMALLOC_MAX_SIZE.

Rather than fixing the dead code, remove the cap and add a build-time
assertion: the maximum possible linear table, derived from
GICV5_IRS_LINEAR_MAX_ID_BITS and the largest ISTE, must fit in
KMALLOC_MAX_SIZE. This catches a future increase of LPI_ID_BITS_LINEAR or a
page/MAX_ORDER configuration that would make the table too large.

Signed-off-by: Zenghui Yu <yuzenghui@huawei.com>
---

* From v1 [1]:
  - merge the two comment blocks, so 14 is explained where it is introduced
    (Lorenzo)
  - for 2-level-capable HW: make it explicit that the linear table can not
    be bigger than 64KB

[1] https://lore.kernel.org/20261204092042.1457-1-yuzenghui@huawei.com

 drivers/irqchip/irq-gic-v5-irs.c   | 46 ++++++++++++++++--------------
 include/linux/irqchip/arm-gic-v5.h |  2 ++
 2 files changed, 27 insertions(+), 21 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v5-irs.c b/drivers/irqchip/irq-gic-v5-irs.c
index ead76560ea08..4a58e8aada91 100644
--- a/drivers/irqchip/irq-gic-v5-irs.c
+++ b/drivers/irqchip/irq-gic-v5-irs.c
@@ -7,7 +7,6 @@
 
 #include <linux/acpi.h>
 #include <linux/kmemleak.h>
-#include <linux/log2.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/spinlock.h>
@@ -16,11 +15,30 @@
 #include <linux/irqchip/arm-gic-v5.h>
 
 /*
- * Hardcoded ID_BITS limit for systems supporting only a 1-level IST
- * table. Systems supporting only a 1-level IST table aren't expected
- * to require more than 2^12 LPIs. Tweak as required.
+ * Upper bound of LPI ID bits used by a linear IST.
+ *
+ * On hardware that only supports a 1-level IST, gicv5_irs_init_ist()
+ * asks for at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID
+ * bits. LPI_ID_BITS_LINEAR is the hardcoded LPI_ID_BITS limit for such
+ * systems, which aren't expected to require more than 2^12 LPIs.
+ * MIN_LPI_ID_BITS is at most 14 as per the architecture, so currently
+ * the table is at most 256KB (with 16-byte ISTEs).
+ *
+ * LPI_ID_BITS_LINEAR may be raised above 14 as required; the assertion
+ * below makes sure the maximum possible table fits in one kmalloc()
+ * chunk.
+ *
+ * On hardware with 2-level IST support, it uses a linear table only
+ * when the whole ID space fits in one L2 table. The table is then at
+ * most 64KB, which the assertion below already covers.
  */
 #define LPI_ID_BITS_LINEAR		12
+#define GICV5_IRS_LINEAR_MAX_ID_BITS	\
+	((LPI_ID_BITS_LINEAR) > 14 ? (LPI_ID_BITS_LINEAR) : 14)
+
+static_assert(BIT(GICV5_IRS_LINEAR_MAX_ID_BITS + 2 +
+		  GICV5_IRS_IST_CFGR_ISTSZ_MAX) <= KMALLOC_MAX_SIZE,
+	      "GICv5 linear IST does not fit in KMALLOC_MAX_SIZE");
 
 static DEFINE_PER_CPU_READ_MOSTLY(struct gicv5_irs_chip_data *, per_cpu_irs_data);
 /* Synchronization requests must not overlap in an IRS Domain. */
@@ -81,20 +99,6 @@ static int __init gicv5_irs_init_ist_linear(struct gicv5_irs_chip_data *irs_data
 	n = max(5, lpi_id_bits + 1 + istsz);
 
 	l2istsz = BIT(n + 1);
-	/*
-	 * Check memory requirements. For a linear IST we cap the
-	 * number of ID bits to a value that should never exceed
-	 * kmalloc interface memory allocation limits, so this
-	 * check is really belt and braces.
-	 */
-	if (l2istsz > KMALLOC_MAX_SIZE) {
-		u8 lpi_id_cap = ilog2(KMALLOC_MAX_SIZE) - 2 + istsz;
-
-		pr_warn("Limiting LPI ID bits from %u to %u\n",
-			lpi_id_bits, lpi_id_cap);
-		lpi_id_bits = lpi_id_cap;
-		l2istsz = KMALLOC_MAX_SIZE;
-	}
 
 	ist = kzalloc(l2istsz, GFP_KERNEL);
 	if (!ist)
@@ -320,9 +324,9 @@ static int __init gicv5_irs_init_ist(struct gicv5_irs_chip_data *irs_data)
 	 * number of IDs.
 	 *
 	 * For 1-level tables, we should support a number of bits that
-	 * is >= min_lpi_id_bits but cap it to LPI_ID_BITS_LINEAR lest
-	 * the level 1-table gets too large and its memory allocation
-	 * may fail.
+	 * is >= min_lpi_id_bits but default to LPI_ID_BITS_LINEAR to keep
+	 * the table small. The worst case is checked at build time, see
+	 * GICV5_IRS_LINEAR_MAX_ID_BITS.
 	 */
 	if (two_levels) {
 		lpi_id_bits = idr2_id_bits;
diff --git a/include/linux/irqchip/arm-gic-v5.h b/include/linux/irqchip/arm-gic-v5.h
index 34e22e7d4a4c..8fa7c06be420 100644
--- a/include/linux/irqchip/arm-gic-v5.h
+++ b/include/linux/irqchip/arm-gic-v5.h
@@ -252,6 +252,8 @@
 #define GICV5_IRS_IST_CFGR_ISTSZ_8	0b01
 #define GICV5_IRS_IST_CFGR_ISTSZ_16	0b10
 
+#define GICV5_IRS_IST_CFGR_ISTSZ_MAX	GICV5_IRS_IST_CFGR_ISTSZ_16
+
 #define GICV5_IRS_IST_CFGR_L2SZ_4K	0b00
 #define GICV5_IRS_IST_CFGR_L2SZ_16K	0b01
 #define GICV5_IRS_IST_CFGR_L2SZ_64K	0b10
-- 
2.33.0


