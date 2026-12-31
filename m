Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5F9606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 01:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lJa1VKXn;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Eo8GH9qz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xlhyjyANXhJQZRS1j5w8JZkz8mdH43YNTHSl1OI1mDQ=; b=lJa1VKXnyfmtteF80YDS36gnj8
	ckhS5BtOX+FTG/96h+I4RxT3iJI8+8OvKotIIniY61ONpUkVuhHEFrKpLpi5hbvzAJKhcoYlosTFT
	SxRdHkWzE8De15cC1I1ulRdskirkxTtBbYxkMqw85dv7myLujMwFai7KmgmAJZtrGfGvxW0xP/w3Y
	RJQXfIAJPSCNqaFq5bC/ZM2WScnKzaTn+TvqJNf1IToEjkmazdINOuMZ7ZHNOTxuj3imnEXqyvSoM
	u+NcPGZUjHBGLvPRg9FeNFYWyCEsdI8bnX7Tl+s7e/aYhb83M3ylzvErTu9XjW4FDPUZ+5QgxKXXm
	oXhKr6FQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj4qB-00000006jwx-0zHr;
	Thu, 31 Dec 2026 01:20:27 +0000
Received: from pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com ([44.246.68.102])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj4q9-00000006jwU-0RrG
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 01:20:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798680025; x=1830216025;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=xlhyjyANXhJQZRS1j5w8JZkz8mdH43YNTHSl1OI1mDQ=;
  b=Eo8GH9qzCCzxLQYoyCEXCDbX0aKvX17eGuLQ36qSFFUeveGvAECx7o1t
   3wg7s6V0Wjg9dNZM9pJD+oaKQidefyx7u6I/6QE5YThNVde0NJg5F4Tg9
   U90cZ91NXinDMaUXpIF+PqxKNpINCiXAT43hMtcJoJHRvNS+DSbBdu3gf
   xbP+DS8n6Njo3okNDAxP34W7jf25hhgbDdeiJaJn76RLflAHUenTuhE4y
   w9al/JmUj7/n7u6M4oUZ16Lz+FLHsvKXcqFA57R5IjZfthtgdw8wpc/Gm
   vXe7+USpahN0rpWw6TwJSYg8wus0FpBlZzXe6KeI5/QvQ5ECybSyehaX2
   w==;
X-CSE-ConnectionGUID: IMd6XEkwTTevr9hR8CuFAw==
X-CSE-MsgGUID: WC14LEr1TiqQCxkpxBPYJw==
X-IronPort-AV: E=Sophos;i="6.29,136,1794873600"; 
   d="scan'208";a="38393704"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 01:20:23 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:14150]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.45.217:2525] with esmtp (Farcaster)
 id ebdbf550-ed37-4034-99af-7e13d86a4be4; Thu, 31 Dec 2026 01:20:23 +0000 (UTC)
X-Farcaster-Flow-ID: ebdbf550-ed37-4034-99af-7e13d86a4be4
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 01:20:22 +0000
Received: from dev-dsk-siakmun-60002.pdx1.corp.amazon.com (10.191.224.191) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 01:20:22 +0000
From: Zhuowen Chen <siakmun@amazon.com>
To: Marc Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>
CC: Lorenzo Pieralisi <lpieralisi@kernel.org>, Radu Rendec <radu@rendec.net>,
	Narayana Murty N <nnmlinux@linux.ibm.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<nh-open-source@amazon.com>
Subject: [PATCH] irqchip/gic-v3-its: Release LPIs with unused PCI device MSI domains
Date: Thu, 31 Dec 2026 01:20:15 +0000
Message-ID: <20261231012016.76912-1-siakmun@amazon.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_172025_205833_0BD1E620 
X-CRM114-Status: GOOD (  15.33  )
X-Spam-Score: -11.9 (-----------)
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ITS driver allocates the LPIs for the complete MSI/MSI-X table of a PCI
device when the per-device MSI domain is created and releases them when the
domain is torn down. PCI/MSI normally retains the domain after the vectors
are disabled, so a device which stays bound to its driver holds on to its
LPIs even when it is unused.

When many VFs are bound to vfio-pci and assigned to guests one after the
other, this exhausts the LPI space and further VFs can't get interrupts.

Require the removal of unused MSI device domains for the GICv3 ITS, so that
the LPIs are released when MSI/MSI-X is disabled. That was also the case
before the ITS driver was converted to the .msi_teardown() callback.

GICv5 allocates LPIs per interrupt and is not affected.

Fixes: 713335b6ee29 ("irqchip/gic-v3-its: Implement .msi_teardown() callback")
Signed-off-by: Zhuowen Chen <siakmun@amazon.com>
---

Notes:
    Tested in QEMU (virt, GICv3 ITS) with 40 functions bound to vfio-pci, each
    with 2048 MSI-X vectors. Using them one after the other fails from the 29th
    on without this patch, because the LPI space is exhausted. With it all 40
    work, also with lockdep and KASAN enabled. Also tested on real hardware on
    top of v6.18, with the prerequisites backported.
    
    Based on Linus' tree, which has commit 8366eb6b68f4 ("PCI/MSI: Allow opt-in
    removal of unused device MSI domains"). It is not in tip irq/drivers yet.
    
    An LLM was used for the analysis, the patch, the changelog and the tests.

 drivers/irqchip/irq-gic-its-msi-parent.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-gic-its-msi-parent.c b/drivers/irqchip/irq-gic-its-msi-parent.c
index b2b9d2068bb14..255452bc10cd5 100644
--- a/drivers/irqchip/irq-gic-its-msi-parent.c
+++ b/drivers/irqchip/irq-gic-its-msi-parent.c
@@ -321,7 +321,7 @@ static bool its_v5_init_dev_msi_info(struct device *dev, struct irq_domain *doma
 
 const struct msi_parent_ops gic_v3_its_msi_parent_ops = {
 	.supported_flags	= ITS_MSI_FLAGS_SUPPORTED,
-	.required_flags		= ITS_MSI_FLAGS_REQUIRED,
+	.required_flags		= ITS_MSI_FLAGS_REQUIRED | MSI_FLAG_REMOVE_UNUSED_DOMAIN,
 	.chip_flags		= MSI_CHIP_FLAG_SET_EOI,
 	.bus_select_token	= DOMAIN_BUS_NEXUS,
 	.bus_select_mask	= MATCH_PCI_MSI | MATCH_PLATFORM_MSI,

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.47.3


