Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67AB606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 20:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zif96qOs;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wt6Ve9E0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kkLV1iVtx66/Xf4V8YMzgwRtt0w3C/NVnYXrj/hDwFw=; b=zif96qOs+d1TrH
	jcEtNFZnk2l4evSC84ITbUTlyogvKpnyaX+UTWX9FGM9nOxun2nyBMzRqVcwlGn0Cu+Sihn785uvk
	lrAkgRRPY9t73Njl1BrnZRx8HyEPZdBbrogWxvToWutyMhTZsUpGVelAjDS2ek+tUa32KrBXEQ++d
	prCIFCWBZNJK79JjyFdx/06PlI5fZSxc1XW1u8czNiHSNAEGnxBxg6HG5FcHcsRdbYiUYwZtu2URS
	145XiZnrn08bDxg12yx6MVFaeegxy2JaPRAo9DcJbYz0VLKDnAIe7C2JlLKbf8qR/0HRivk7xRbt4
	/SrFr/ORYZS7KlPBcNOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgpTm-0000000FhFH-3aVg;
	Thu, 24 Dec 2026 20:32:02 +0000
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgpTf-0000000FhCa-13xx
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 20:31:56 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-ce1b324c772so1877822a12.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 12:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798144314; x=1798749114; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkLV1iVtx66/Xf4V8YMzgwRtt0w3C/NVnYXrj/hDwFw=;
        b=wt6Ve9E0Ll1PY1mWBzRuAya34IazMz6Bk4pAzSfUo+/MIhh+/zNi0Fc5uoIWyLzzXF
         KHT75zreC+JpxFgm1IofpCQe0xVFOyEfAjVD8/r0s6Ow3pp+8sirnnhR6JPBB2EMTEWR
         tDmSCwr7sw1yjQs/7tSlzlstkSELI9y1tdCcYFKkZYwM67l/vbUjbZBv+cURl/5bfVxG
         ro1TuhgvQSzai5diFBzW6evirlftbi7I6IGkr9i7vfq1UWU7dxMBlCChP2rlPIKaVF1B
         oIjsWvR4T+Jpi21VGzWs3kU5rwBPGbiwg4DaND7iqQ30BM5DMHiZUc2dLgr8Kqd4vTqj
         RBow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798144314; x=1798749114;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kkLV1iVtx66/Xf4V8YMzgwRtt0w3C/NVnYXrj/hDwFw=;
        b=azay1wweV6MEcO2KUrWQ9iV2tqNhbZmhbbOONxWTh3Tiu2VPxQ4NmMwvjo4Kxub7ID
         eU6cpDwIyL3Kz1vKGlejSdpF0nCr17tJzqcVD7VfJbjxh4Unz99gCsHcOhr3s3a/xUJi
         36hGXVU4HeIGXhZ/tK4o6CT2EOXbehHwByKeoZrnySgiAnHxOdZBUu1awkditDj9xTu0
         4qdNXhTFaZfuDFdZ6M08CGbkm6ddyJiD7pFKw7dBfLwWbqq8JswzFZ6U0Oxh8mTf3puK
         ry3W7kPPObXSJKZ+7ZTVMG8J1Os/r92sGrUDNXLypsBURD2nFyJxqx6LIA7ZYYqBgXyf
         rdZg==
X-Forwarded-Encrypted: i=1; AL+hErEFxHw5pYe9XHHV5TAwo/3i0DCo2ZU/O3eTmCEfLpgXLUDixsXezICPjG+kPaWvy3NuGoIMaCpv5Jxjv+VNC0XQ@lists.infradead.org
X-Gm-Message-State: AB4q+uE9SmaDta0yxK9S0fwhbYn9qyXS+5G/cc7n5UQxVWPfHcW5Egsr
	YpFN1JC9TX0+B1OyoF3LvTTUMABsdplOZ3LAlAtEBz/7fUeuwQojzYaO
X-Gm-Gg: AZFdTZeUuhNfraR7xp0lwwe4dblKcaHR5gugv6qP4Yidk3Y+OBqP9jJuAHoDYnmhhPB
	bdMl7FcDy36r5zz2xENwfAxfwdzLSsRV7Tn4StHq4rBtDHgfkJQCqO74rbc7u4s/p6ruRDdETHU
	ICfG3ZfcaWCr7fpRDmcF1tCEonfxrgDD02x30H4dkItiK6JLHnXjwiaUclNGh9rSpCizlnpj/mM
	59Io+1zOUEF7UXs/rB5cg0Lp3iBNqbNAofJ+XBCsyHgJMNZc91ew8nIRC6LZ0oZBnZ/NcJ2ArrD
	jNZfxLldWWB8Ryu+gRK40DvX1lBheoV9wFzyzIsSwSwb2OSU7s9A/UHtEaHZTh9p6p/MbtiGdAq
	mnEU0u9lVODNZ8F9sH//W8MCHlfCTgJfGPmHlY+8y7S9BWzzzwAw0Z4NbI1AiW+bFrnxxLYCIGE
	fmPQaP4Ll2o813QokdJFtD0iOa+wiHFcdSVDFt4pbcDUYOFhdcQv4y3v6y6cM3pLrjRCZtYegRF
	jcoHv32FOy7WlGHuq8wGUFK5qjyO/xUnLzi3fKnuHaesZ3GT046Ekzt2Fue1krYW2Z3iKg4xVzI
	F6doN20fC81CN2zfq8O5pD26RyJ4b9C0ymIBHd6LMoBt3EdGLZvdFJ+MAY/jbrEgPjoSj8F9Nkg
	1xml66Ictdi7f2J9c25kMIamQbXxAenrQr0SBVdn8rJ8Y1PhK69p/3aQ2hKbKrA==
X-Received: by 2002:a05:6a21:8a8b:b0:3e2:13e9:fbdf with SMTP id adf61e73a8af0-430dd613ea1mr9173555637.35.1798144314315;
        Thu, 24 Dec 2026 12:31:54 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34aec5sm14079132a12.22.2026.12.24.12.31.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:31:53 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Thu, 24 Dec 2026 12:31:42 -0800
Subject: [PATCH 2/3] iommu/arm-smmu-qcom: use identity mapping for X1E Q6V5
 in EL2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-mica-adsp-v1-2-798e8b7f7390@gmail.com>
References: <20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com>
In-Reply-To: <20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-remoteproc@vger.kernel.org, 
 Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1653; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=mXynNJqGm0W9qK85W7tcnMGxF6M2TTUMRGYrKSCAutI=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNm6jaaNqxvTvlVJNzeJ1Ngxtk9JnHVnwhU/qb4nKy5rt
 tq5T5zSUcrCIMbFICumyLJT6fPXwIzCy3eEG9fBzGFlAhnCwMUpABMJfcXwmy1x/3PXlYEpD1ad
 nL8+dX7ZvWsnls3jXRUqujBOvtzs/nRGhq5ZD6Wm/TDNVvp84OaanR4ZE1i0Zj7LNXv679Viicy
 H7KwA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_123155_308306_F9BF4FC1 
X-CRM114-Status: GOOD (  12.72  )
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

When in EL2 but SCM lacks QCOM_SCM_PIL_PAS_GET_RSCTABLE, we have no
choice but to fall back to IOMMU_DOMAIN_IDENTITY.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 583bd58fc7b5c..3a743ce3d89ce 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -436,6 +436,12 @@ static const struct of_device_id qcom_smmu_client_of_match[] __maybe_unused = {
 	{ }
 };
 
+static const struct of_device_id qcom_smmu_pas_client_of_match[] __maybe_unused = {
+	{ .compatible = "qcom,x1e80100-adsp-pas" },
+	{ .compatible = "qcom,x1e80100-cdsp-pas" },
+	{ }
+};
+
 static const char * const qcom_smmu_500_tlbival_errata[] = {
 	"qcom,eliza-smmu-500",
 	"qcom,glymur-smmu-500",
@@ -617,10 +623,14 @@ static void qcom_smmu_write_s2cr(struct arm_smmu_device *smmu, int idx)
 
 static int qcom_smmu_def_domain_type(struct device *dev)
 {
-	const struct of_device_id *match =
-		of_match_device(qcom_smmu_client_of_match, dev);
+	if (of_match_device(qcom_smmu_client_of_match, dev))
+		return IOMMU_DOMAIN_IDENTITY;
+
+	if (of_match_device(qcom_smmu_pas_client_of_match, dev) &&
+	    !qcom_scm_is_pas_get_rsc_table_available())
+		return IOMMU_DOMAIN_IDENTITY;
 
-	return match ? IOMMU_DOMAIN_IDENTITY : 0;
+	return 0;
 }
 
 static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)

-- 
2.98.0.rc2.307.g244b56dba8-goog


