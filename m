Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E046F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 01:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5EJJn66o;
	dkim=pass (2048-bit key) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=UWn8h4iD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8y9h5MvtX/DBL5iIHB1CUBl9DAHUVVBR4Abi8KSmIxM=; b=5EJJn66oOb66nX
	PHMcAWFzMlF0zIg76iIwJo+s+o+scLmhLYRNJZ+Ndbv00RfLAHxougSK2I9pEltLeGFrMpiQunx8H
	qvufG/hKjfOUtwFrwMiOvq0k2sinxaPTugRtKDemgArYS/ZusWxKLDbc4fod8pSUPUmFypnQYIyyH
	TXPvbXueBpcwpfsdPmhrnv4gt7QkMZ/6dKVx3E9ZzJn3KF2uuv8/rRPvhv89BTu1RIOSSipSj/HXT
	ZsSMAJmB4RnoKzhjjEMhfhHXgzgzybRHBc13NRSLa1HUjE1eWeJDyEfl8vK/Zumlhz0L8SuWjDNTk
	9AqxGXqbED/WAIFOQy+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiitZ-00000004tuN-3Nhr;
	Wed, 30 Dec 2026 01:54:29 +0000
Received: from mail.lucidmail.xyz ([78.46.175.68])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiitQ-00000004tqC-3O0N
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 01:54:22 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5579A1780A7;
	Wed, 30 Dec 2026 02:54:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798595658; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=8y9h5MvtX/DBL5iIHB1CUBl9DAHUVVBR4Abi8KSmIxM=;
	b=UWn8h4iDR8npIGv2s9e/NbdNxEpZJaWaW4WaLsSgWt9Q2ecSlVKe2s+H3XzbPdJ2b5CbZU
	ngVxcXXjeqRpX3T/R24ULO6HHkJerTT9sSKAk0Ors18qNa91uu85DDJ8lmhHVRncOxGCms
	1Fs5uQQBrfoq719d2WMCrNU8ZsfiLFSdQUWmPoTtE0JXZt2bwmNVoGcJuWL/faYE7SLrne
	yvAXvlKZNOunY1PGUyWlTWfZxCcyhL4MWmt4ugqBKF652knbEYmuwyq8K+p5Rpp+od6jV7
	KMnVoo9J5JvzMRpw35wF6V3mAtIhhJQbcjQt+p+qEg4xXHFoDDJrDi2Q5hi0qw==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] iommu/sun50i: Restore the registers after system suspend
Date: Wed, 30 Dec 2026 02:54:03 +0100
Message-ID: <20261230015403.2105669-3-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230015403.2105669-1-leow149@lucidmail.xyz>
References: <20261230015403.2105669-1-leow149@lucidmail.xyz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_175421_030579_5B065A70 
X-CRM114-Status: GOOD (  14.87  )
X-Spam-Score: -1.6 (-)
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
X-Spam-Status: No, score=-19.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FROM_SUSPICIOUS_NTLD,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	T_PDS_OTHER_BAD_TLD,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the A133, some IOMMU registers are cleared in system suspend, among
them the interrupt enable and the domain permissions. The driver only
writes them when a domain is attached, so they stay cleared after resume.

A page fault then raises no interrupt, and the master that caused it is
stuck. If that is the display engine, the screen freezes until the next
suspend.

Turn the IOMMU off in suspend and set it up again in resume.

Signed-off-by: Leonard Widler <leow149@lucidmail.xyz>
---
 drivers/iommu/sun50i-iommu.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/iommu/sun50i-iommu.c b/drivers/iommu/sun50i-iommu.c
index 14579ae6f..2d0ace757 100644
--- a/drivers/iommu/sun50i-iommu.c
+++ b/drivers/iommu/sun50i-iommu.c
@@ -1086,10 +1086,45 @@ static const struct of_device_id sun50i_iommu_dt[] = {
 };
 MODULE_DEVICE_TABLE(of, sun50i_iommu_dt);
 
+static bool sun50i_iommu_is_enabled(struct sun50i_iommu *iommu)
+{
+	return iommu->domain && iommu->domain != &sun50i_iommu_identity_domain;
+}
+
+/*
+ * The registers may be lost in system suspend. The masters are suspended in the
+ * normal phase, so use the late and early ones.
+ */
+static int sun50i_iommu_suspend_late(struct device *dev)
+{
+	struct sun50i_iommu *iommu = dev_get_drvdata(dev);
+
+	if (sun50i_iommu_is_enabled(iommu))
+		sun50i_iommu_disable(iommu);
+
+	return 0;
+}
+
+static int sun50i_iommu_resume_early(struct device *dev)
+{
+	struct sun50i_iommu *iommu = dev_get_drvdata(dev);
+
+	if (!sun50i_iommu_is_enabled(iommu))
+		return 0;
+
+	return sun50i_iommu_enable(iommu);
+}
+
+static const struct dev_pm_ops sun50i_iommu_pm_ops = {
+	LATE_SYSTEM_SLEEP_PM_OPS(sun50i_iommu_suspend_late,
+				 sun50i_iommu_resume_early)
+};
+
 static struct platform_driver sun50i_iommu_driver = {
 	.driver		= {
 		.name			= "sun50i-iommu",
 		.of_match_table 	= sun50i_iommu_dt,
+		.pm			= pm_sleep_ptr(&sun50i_iommu_pm_ops),
 		.suppress_bind_attrs	= true,
 	}
 };
-- 
2.98.0


