Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA3E606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 13:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VJVQsKjy;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=LJJqIt6c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kxpluZPPIAOIoW9YEQWUf/CJf/twv7fU9a+3y1LMRm8=; b=VJVQsKjyuTu+z2+6tJsSek282x
	cgFWkHYb2W+TyllB7thCZAtNl1n03/fyKpvK1NlWjLPB7yEv6ylNwIAsOHkAJhcehop5nwdzzvdIa
	DmWPyFBBJ/Mu+3NA8xRdWeGDFp8uLAdFhOX17nFMd5nkIRo9fm/kZfNqSm2brwMOvE+54kDFHoozm
	dpQew/hjK9tvWWqWSNY8BVaVTwu5BJQ+IwfJXSOUbrSi9MC+KCXC7vWyxgneRhhhHRQSFVgN1x7Kd
	yqlk/RSz6yzfEBIPWFcFBsaMOlt5gtf1k/0ZrSEQYyAs4JgnxNkgFVC+OIvQqRzhrtvJhZpxELfbc
	v8jWLSXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauwk-000000093CP-02UL;
	Tue, 08 Dec 2026 13:09:30 +0000
Received: from canpmsgout07.his.huawei.com ([113.46.200.222])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauwd-0000000939F-2H8N
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 13:09:29 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=kxpluZPPIAOIoW9YEQWUf/CJf/twv7fU9a+3y1LMRm8=;
	b=LJJqIt6c4u3BqtwQcQRS5aQKK7ME5EGqbpDPoiuHxOwFlp2s0keCk3yWVxZsk5n4BFtyR6aCl
	BjXNXefsSZCtpiUwgTDgIrG/B5Agd68DOpDJYZDhXXuIuU8we7dbyY5LfOhIzhDMmh2lhIanqIm
	E1dpxL4WS8T2hbWZ//i+TVw=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jkK573XDXzLlSL;
	Tue,  8 Dec 2026 21:07:39 +0800 (CST)
Received: from whupemo200006.china.huawei.com (unknown [7.152.185.252])
	by mail.maildlp.com (Postfix) with ESMTPS id 6FCC3405A1;
	Tue,  8 Dec 2026 21:09:13 +0800 (CST)
Received: from DESKTOP-8RFUVS3.china.huawei.com (10.174.178.219) by
 whupemo200006.china.huawei.com (7.152.185.252) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 21:09:11 +0800
From: Zenghui Yu <yuzenghui@huawei.com>
To: <linux-arm-kernel@lists.infradead.org>, <kvmarm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: <maz@kernel.org>, <lpieralisi@kernel.org>, <tglx@kernel.org>,
	<radu@rendec.net>, <sascha.bischoff@arm.com>, <oupton@kernel.org>,
	<fuad.tabba@linux.dev>, <joey.gouly@arm.com>, <seiden@linux.ibm.com>,
	<suzuki.poulose@arm.com>, <wangzhigang17@huawei.com>, Zenghui Yu
	<yuzenghui@huawei.com>
Subject: [PATCH v3 1/2] irqchip/gic-v5: Move the ISTE/IST size helpers to the shared header
Date: Tue, 8 Dec 2026 21:09:03 +0800
Message-ID: <20261208130904.643-2-yuzenghui@huawei.com>
X-Mailer: git-send-email 2.23.0.windows.1
In-Reply-To: <20261208130904.643-1-yuzenghui@huawei.com>
References: <20261208130904.643-1-yuzenghui@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemo200006.china.huawei.com (7.152.185.252)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_050923_814229_84F69AD4 
X-CRM114-Status: GOOD (  10.84  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move GICV5_ISTE_SIZE() and GICV5_LINEAR_IST_SIZE() from KVM to arm-gic-v5.h
so that they can be shared by both the host and KVM code.

Signed-off-by: Zenghui Yu <yuzenghui@huawei.com>
---
 arch/arm64/kvm/vgic/vgic-v5-tables.c | 4 ----
 include/linux/irqchip/arm-gic-v5.h   | 4 ++++
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v5-tables.c b/arch/arm64/kvm/vgic/vgic-v5-tables.c
index 8f72704209b0..e82ee8d7f556 100644
--- a/arch/arm64/kvm/vgic/vgic-v5-tables.c
+++ b/arch/arm64/kvm/vgic/vgic-v5-tables.c
@@ -75,10 +75,6 @@ static DEFINE_XARRAY(vm_info);
 #define GICV5_ISTL2E_PRIORITY		GENMASK(15, 11)
 #define GICV5_ISTL2E_IAFFID		GENMASK(31, 16)
 
-#define GICV5_ISTE_SIZE(istsz)		BIT((istsz) + 2)
-#define GICV5_LINEAR_IST_SIZE(id_bits, istsz)	\
-	(BIT(id_bits) * GICV5_ISTE_SIZE(istsz))
-
 /*
  * The LPI and SPI configuration is stored in the 2nd and 3rd 64-bit chunks of
  * the VMTE (0-based). We call this a section here in an attempt to simplify the
diff --git a/include/linux/irqchip/arm-gic-v5.h b/include/linux/irqchip/arm-gic-v5.h
index 299e75bc9525..3489e285c90f 100644
--- a/include/linux/irqchip/arm-gic-v5.h
+++ b/include/linux/irqchip/arm-gic-v5.h
@@ -252,6 +252,10 @@
 #define GICV5_IRS_IST_CFGR_ISTSZ_8	0b01
 #define GICV5_IRS_IST_CFGR_ISTSZ_16	0b10
 
+#define GICV5_ISTE_SIZE(istsz)		BIT((istsz) + 2)
+#define GICV5_LINEAR_IST_SIZE(id_bits, istsz)	\
+	(BIT(id_bits) * GICV5_ISTE_SIZE(istsz))
+
 #define GICV5_IRS_IST_CFGR_L2SZ_4K	0b00
 #define GICV5_IRS_IST_CFGR_L2SZ_16K	0b01
 #define GICV5_IRS_IST_CFGR_L2SZ_64K	0b10
-- 
2.33.0


