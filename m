Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E7EC606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 17:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V7Xw/Qjv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4y+M70e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uPpXkESONllPcnhHEMXGsZOSLpUzN5WUt9jYRJk9zXk=; b=V7Xw/QjvWXTqse
	g/Xp4GvZolfcJjM+uWBQ/jlPmeJsEJsxXAm7tFfLSmXc2d7BQoztRKhhdF/rs/c698h8M6BD/f+mA
	zx3/nDtsRmi3Z677d914uG4piFf0LKL82yaqodMRt2URyAXYy6I0zoeoTt81uPjeoDv2eZJig08l+
	V02oEXFAPuiPfDrId+MRO+W4QtXLnson/YYoRM5me/EVYEhetuHMPD7ZdQW7q9/Cd56s1+AJB6tBG
	2rJfflZRZZHDB3hbp2ALateYWOhI41w5a65RgYsm3bGlBxn2Eub9bpnQi8tl1lUaOqiKQ3Y3/W663
	kuv08Yykvtl/cAoUvYZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgmlm-0000000FZML-49Uo;
	Thu, 24 Dec 2026 17:38:26 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgmlk-0000000FZKs-3t82
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 17:38:26 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-1a3c08d6928so3392731c88.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 09:38:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133904; x=1798738704; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uPpXkESONllPcnhHEMXGsZOSLpUzN5WUt9jYRJk9zXk=;
        b=s4y+M70eiSD4ZuTumIOWEH+K8GBYLnjAFPSRg50VHbaRf4AASzSvsi07vEsv871la2
         cNPWvZxLDfbI78hK6q0qUFOsU0D9juYoq8CazCGl0n4xaOFY3q0IXGnxkIaFMrntOR5R
         6cU65VYmKdmLONxn+OBjkUW5gXYpiwJleYFfL8JoDfRe0k6w5ZBG+3KOqpBjXXE6umJS
         EQ3qb3Zz96xkl2aByb20Dm4D2rqkxQx8cvRYl3UZOBsLf+h1HqwwOxBk5w65XTTzILwZ
         JGHLiuWHhEKfwKmF8o3fwV2Ns+mIATx98HQ7PLaoVP1ZfEF72IpSFTMZ7dQss3gSSEX/
         DspA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133904; x=1798738704;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uPpXkESONllPcnhHEMXGsZOSLpUzN5WUt9jYRJk9zXk=;
        b=R6H2fJZ1qpUiS57B3SRYjDUiP1QxrAVFqG/71tRjWCYL/IxhYVj0sbbKOU6Ix/YLf1
         lhZ4i0gikomg5cgLetxRe+2JDBqpdv9RtcmtkRVrF8vAtGFEwF1HAc78YR+XwAxrXFgu
         GbW5fDGo8AyoGyQjGhYPwi5J3ghXpH3aw2B7n/YsC0bCtp2zWrVvc1al4Pmm0Ka4i/E4
         fczApEVs1CkmPr0P92p0U1XvDl6Rj/6m52fxSYPxhrQnR/vXv5adrGFKT3hzpHi0owhP
         3w+e6HFF9z6y+7kyluOFw0pl4Wq+IM75fs1uIDla7K+BFjsnxKup7he6o89dOEmfW8l6
         8dtQ==
X-Forwarded-Encrypted: i=1; AL+hErFdtIIwv/cr9nC8sHBevQkbV1CSVsKX4nJLCDOsFDo6Ad+Lm3ZjeJScUlZcKoPfriyFYYbWBQUCCWc26h+WFIdi@lists.infradead.org
X-Gm-Message-State: AB4q+uFHQZQJraLIc0P9Lm9DeXTlhZ9xzHZvG8tcdO54PAkZVDZb7xZk
	Dqo/+e1WugsZWfnTLj1a7+N57x4J3JOKDW9t1TZRiT3OiihWw0tLJY8F
X-Gm-Gg: AZFdTZcgGhMfwypandZeFH/cx+ldPhnkSAfvCAwXEjx7c8MQu/X7lWxsZkpQdFD5U/F
	rAJ84jbBRhsAukeLo+LgKgXr9y/SsOQjvti8zhWCnr6326cYa64PtakXlm3yJPpfX5B8k1DRoHu
	HdFGYMt6MlH0FfjPBu4ZO14Vj5z79uVk9GyVQnLBRflhC8dvmazU9TM4Zu/FUNT7qL8z2b/WWnm
	2/ikUBMCkhom7XlGDRcFTVVPXqr7VoUveZ6m4BWxnUajp+eD5uBKgsllzv4djcxzBNgHQiFWzsG
	IG51LlyG0PsxIdbeGoNFqh4qaoZiKsSGQqmrSMJZscNozBccs7GMUvICLfJQnKCf/fSfIBZ85NI
	kaKA1Ndx2eOoCq9xfNWMMCb2j9W/1XvI+obrLSesxRDusc1KwMdiwswP5eQVyUrapfaHRmyMYLH
	fWKoJq+84ThQ5srJ4HjN7GmkIyqQl1eo826bVkUzaEAXSu+ifnuJCSmtI5EySLK1aLnUcQV+18C
	NDjkRf0uedGH7Y8tCkLMy5p2hF+vyrS4YD1+ypD3UT83vJv76JxHS1UB7TmgKDJYxWXa/JPuTax
	qehOU0JcjlcFYxQdByDQ4IiSE4Vx76a2OYmKh1O9cqlXZmkJbPX8Nipb3f9QEmKAp9x0lRnlu39
	eWmCgBg==
X-Received: by 2002:a05:7022:281:20b0:1c3:4d6e:973f with SMTP id a92af1059eb24-1c9b5ed8760mr8161670c88.10.1798133903947;
        Thu, 24 Dec 2026 09:38:23 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm49907083c88.12.2026.12.24.09.38.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:38:23 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 14:37:57 -0300
Subject: [PATCH 2/4] iommu/arm-smmu-qcom: Rename the interconnect voting
 helpers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-sdm630-mmss-smmu-path-v1-2-59eb5f9fc6d7@gmail.com>
References: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
In-Reply-To: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, 
 Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798133881; l=2526;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=aTBkXfJgTzE+m+j7doluZDwqI1MeIvlcHsO+D9otby0=;
 b=siO0V5PjZBs4jgMHcn9JuZlDNKQEso/TfUpNHL45l0Y3sBb2tHufzfi3590C+cFlh7Nxx4oEK
 bnHq8S6ObnzCL0aGd1CgfUV9vkIqDI3TwEWTL+RP0iM773D7OlZtbpb
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_093824_975387_BFD5BA10 
X-CRM114-Status: GOOD (  11.34  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The helpers that get an SMMU's interconnect path and vote on it at
runtime resume and suspend do nothing specific to the Adreno SMMUs.
Name them qcom_smmu_icc_*, so another SMMU can use them.

No functional change.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 2ea0daed70d2..106dfd4032c8 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -642,7 +642,7 @@ static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
 	return ret;
 }
 
-static int qcom_adreno_smmu_icc_init(struct arm_smmu_device *smmu)
+static int qcom_smmu_icc_init(struct arm_smmu_device *smmu)
 {
 	struct qcom_smmu *qsmmu = container_of(smmu, struct qcom_smmu, smmu);
 	int err;
@@ -661,7 +661,7 @@ static int qcom_adreno_smmu_icc_init(struct arm_smmu_device *smmu)
 			     "failed to get interconnect path\n");
 }
 
-static int qcom_adreno_smmu_runtime_resume(struct arm_smmu_device *smmu)
+static int qcom_smmu_icc_runtime_resume(struct arm_smmu_device *smmu)
 {
 	struct qcom_smmu *qsmmu = container_of(smmu, struct qcom_smmu, smmu);
 	int ret;
@@ -671,7 +671,7 @@ static int qcom_adreno_smmu_runtime_resume(struct arm_smmu_device *smmu)
 	return ret;
 }
 
-static int qcom_adreno_smmu_runtime_suspend(struct arm_smmu_device *smmu)
+static int qcom_smmu_icc_runtime_suspend(struct arm_smmu_device *smmu)
 {
 	struct qcom_smmu *qsmmu = container_of(smmu, struct qcom_smmu, smmu);
 	int ret;
@@ -736,8 +736,8 @@ static const struct arm_smmu_impl qcom_adreno_smmu_500_impl = {
 	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
 	.write_sctlr = qcom_adreno_smmu_write_sctlr,
 	.tlb_sync = qcom_smmu_tlb_sync,
-	.runtime_resume = qcom_adreno_smmu_runtime_resume,
-	.runtime_suspend = qcom_adreno_smmu_runtime_suspend,
+	.runtime_resume = qcom_smmu_icc_runtime_resume,
+	.runtime_suspend = qcom_smmu_icc_runtime_suspend,
 	.context_fault_needs_threaded_irq = true,
 };
 
@@ -821,7 +821,7 @@ static const struct qcom_smmu_match_data qcom_smmu_500_impl0_data = {
 	.adreno_impl = &qcom_adreno_smmu_500_impl,
 	.cfg = &qcom_smmu_impl0_cfg,
 	.client_match = qcom_smmu_actlr_client_of_match,
-	.icc_init = qcom_adreno_smmu_icc_init,
+	.icc_init = qcom_smmu_icc_init,
 };
 
 /*

-- 
2.56.1


