Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A3B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 19:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SHOlXRPE;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=61Gddz8s;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=KDUHfPof
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bt/H2oLw2qcecSf01vqzH3LjdvQjykn4aUHNxCTXzgo=; b=SHOlXRPE7wJcEY
	1ER8RD9jBDRRVW5d5ZHrErFB+zwSrUyPgXKrX8RF2yGlDAxexrqxkGTUig/8RvHFifcDtOvyxQc30
	KBT8iugIUn8veGKTy8JW2q3Ghw2yMlRKuAqxTVuExYswF2Fh2E+YUzPfakE2r+JM/kAl1NKhAgi8g
	A6fwkPkR9gbJv5mRR7zoXKyWEkUjKsMwiIcr6WWqtsfdWym5XOfftW/YKcHtcJplFhdoo2GcT3I8w
	NS6Edi+WK14Cb3qFB0RkLKmomHFGidNXP++Wl/WuWya6HTOfm0YTjHn91ilGGHInHzTI4LXCvF/9F
	NxxrZgRn/jp4Y+M0v0sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGk4-00000002nP6-3Ex5;
	Mon, 28 Dec 2026 19:50:48 +0000
Received: from mail.mainlining.org ([5.75.144.95])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGk2-00000002nO9-2lG9
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 19:50:47 +0000
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798487367; bh=bt/H2oLw2qcecSf01vqzH3L
	jdvQjykn4aUHNxCTXzgo=; b=61Gddz8sZXLFRyS4kGqR2V8g8aTmjd/YebRx5KCUBUTkJOzuNl
	1A/FVc7yOj8ettuSWldv0h7nnA1NpY8daBDg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798487367; bh=bt/H2oLw2qcecSf01vqzH3L
	jdvQjykn4aUHNxCTXzgo=; b=KDUHfPof4/Nm52zumdUbsvQunqxi2MfbyZl/oOjyQAKLObFQKz
	VhNhWprd/bKFARplP30ZhIHnTyDtuCk2WH1jdH7ZBFQCue9qCLNnkfTU1UEKyHRzL2YCTmOPbic
	wwZFsSyaFxUXMuaBCPkVPqg57z5/VtrXrzoXitpKT02Ve87qolbyWL9lQn/7oH0Uzd5aTKmlFn7
	HlBqdIt98tqbON36TGVoZwl9KxxVKGUGqgbcWpC9m/bQGIZbUpYqtVRr/gvzsYBOY6V0c0YOTKj
	inzyZLcAi0FA0BVglDBwyl7WpDJYeZdP9AtvPMGlnv4/eBw2EnjjizsO62LVkFjVbPA==;
Message-Instance: m=1; h=sha256:WvhF/HmXXNs4TmnxgxJ7rR/U8+drmP5wPz4YwoA+
	Hn4=:k+RvOKheUY0jrztJp/UtGizeslFn+7fP7CFo8K2RDsc=;
DKIM2-Signature: i=1; m=1; t=1798487367; d=mainlining.org; mf=PHNldG90YXVA bWFpbmxpbmluZy5vcmc+; rt=PGpvcm9AOGJ5dGVzLm9yZz4=,PHJvYmluLm11cnBoeUBhcm0u Y29tPg==,PHdpbGxAa2VybmVsLm9yZz4=,PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFk ZWFkLm9yZz4=,PGlvbW11QGxpc3RzLmxpbnV4LmRldj4=,PHNldG90YXVAbWFpbmxpbmluZy5v cmc+,PHJvYmluLmNsYXJrQG9zcy5xdWFsY29tbS5jb20+,PGpyb2VkZWxAc3VzZS5kZT4=,PGxp bnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==; s=v2-ed25519-20261206: ed25519-sha256:hvLGfthbJaG3hGgDqFiymuWPlgVX67zRV0v2hMsHjDM0FEit0q+zMPE96SEL fKuZBptbh5LEMJhtG1hFauW1BA==|v2-mldsa44-20261206:mldsa44:IvmSh3TvhAaxzuup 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|v2-rsa-20261206:rsa-sha256: LKm7zw6qKIw9oVTCxhZa5NA8pOIT14OR3ZL5PB8tIpGiGjYJAnKFqF2AiPXVk7fejeg7lX/W kc/B7oRKdBPYopHfkTqHKAPlK/cPnwxLAscjxgoiybFbQZMD9Kbw4y0i1d1DOPxP/3g8cgRt KyR3L/cqEGGTWuUN1WXrYRZ1lF4IZrEZW5XbNRDmcsxxGuMI8+sUH39MBWZjZtG9Bkcc1Oek
 /Hj1iR1JI+esoX4EMVcOrFoQG5FBdptVpAm7fx7RIR31dbUrYPY8YAYR6SI1To5AzcL6+jls XbHQFHlD3VwaI3OlrOgQe5ShcUJzC98qvuNLvKbu9zHzjknQU8BQyA==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Mon, 28 Dec 2026 22:49:21 +0300
Subject: [PATCH v2 1/2] iommu/arm-smmu: do not clobber group with ungrouped
 SID
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-qcom-iommu-dma-for-ipa2-v2-1-863c61cce9a3@mainlining.org>
References: <20261228-qcom-iommu-dma-for-ipa2-v2-0-863c61cce9a3@mainlining.org>
In-Reply-To: <20261228-qcom-iommu-dma-for-ipa2-v2-0-863c61cce9a3@mainlining.org>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Joerg Roedel <jroedel@suse.de>
Cc: Nickolay Goppen <setotau@mainlining.org>, 
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798487366; l=2039;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=k+RvOKheUY0jrztJp/UtGizeslFn+7fP7CFo8K2RDsc=;
 b=NZ7CYrGm1/UxvfbdfcDILrNYYNk9boV9wwpOy/3uUsF2/NexeosyhC9/azHlEBNOchFukkz7x
 KQAJO53VH8mAYoCULaWkVfJHimDvaizhtoWdQ+jnsHj2U1lU0QbD73q
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_115046_731028_D75A111C 
X-CRM114-Status: GOOD (  11.08  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

arm_smmu_device_group() overwrote a found group with NULL from an
ungrouped stream ID, so a device with one grouped and one ungrouped
SID got a second group and reprogammed the shared context bank.

Only assign group when the stream entry has one.

Fixes: 588888a7399db352d2b1a41c9d5b3bf0fd482390 ("iommu/arm-smmu: Intelligent SMR allocation")
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/iommu/arm/arm-smmu/arm-smmu.c | 30 +++++++++++++++++++-----------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/arm-smmu/arm-smmu.c
index d233781dfa22..6c690a0853c8 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
@@ -1544,22 +1544,30 @@ static struct iommu_group *arm_smmu_device_group(struct device *dev)
 			return ERR_PTR(-EINVAL);
 		}
 
-		group = smmu->s2crs[idx].group;
+		/*
+		 * Do not clobber a found group with NULL from an ungrouped
+		 * stream ID: a device with one grouped and one ungrouped SID
+		 * would otherwise lose its group and get a second one,
+		 * reprogramming the shared context bank.
+		 */
+		if (smmu->s2crs[idx].group)
+			group = smmu->s2crs[idx].group;
 	}
 
 	if (group) {
-		mutex_unlock(&smmu->stream_map_mutex);
-		return iommu_group_ref_get(group);
+		group = iommu_group_ref_get(group);
+	} else {
+		if (dev_is_pci(dev))
+			group = pci_device_group(dev);
+		else if (dev_is_fsl_mc(dev))
+			group = fsl_mc_device_group(dev);
+		else
+			group = generic_device_group(dev);
 	}
 
-	if (dev_is_pci(dev))
-		group = pci_device_group(dev);
-	else if (dev_is_fsl_mc(dev))
-		group = fsl_mc_device_group(dev);
-	else
-		group = generic_device_group(dev);
-
-	/* Remember group for faster lookups */
+	/* Remember group for faster lookups, including previously
+	 * ungrouped stream IDs.
+	 */
 	if (!IS_ERR(group))
 		for_each_cfg_sme(cfg, fwspec, i, idx)
 			smmu->s2crs[idx].group = group;

-- 
2.98.0


