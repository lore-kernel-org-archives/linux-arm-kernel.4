Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E3F606A335
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 01:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YlS+7TlM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+Ghvu09
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kkLV1iVtx66/Xf4V8YMzgwRtt0w3C/NVnYXrj/hDwFw=; b=YlS+7TlM4YuZ9J
	yOhpqlPmcgovJnXQ1DBF3nMZQWp+NYuUyYlxzCIe/+MXoy0DZk+IpnQtDsyif2WKYJxZro1yQ7AAg
	glq59F4GCAWGbvWl8uYpdzNfscNQQKubW40Qpuxm3xvgJknLisgL7Y1iEMX6cx43qM+IICP10rGjZ
	KRiL6mXDhy+Ktenzx2/2Hic/Wuqdt64Q6JWIuR5TN7BLmrBInM9a8BgKCS2CVkQgfQkj8UEy+ozYT
	A8EJO9gI6sh02DpCTtBYqp+MFdc/BPZt/8jJ8a90aWsGj3d4aGshJUA5EjDSWOeGh9mUoaw812BIW
	B5XNtlQY1s460yUz1UNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiM4U-00000003GrC-41dp;
	Tue, 29 Dec 2026 01:32:14 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiM4L-00000003Gmp-1yPJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 01:32:06 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso3902563b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 17:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798507924; x=1799112724; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkLV1iVtx66/Xf4V8YMzgwRtt0w3C/NVnYXrj/hDwFw=;
        b=x+Ghvu09oohgOTfsiafBE8BPALgpdGIey9Y4mQKAH22hAU/YiU/TqZsoOarvEuwJyr
         YYp+Uz3ViVSkVtLkZpWiTBjWZsAM7iWhhNqKad7dKD/7ZeGd2S0vbbIhlmasPhGrtHgf
         jyKEzMti9ZU6NKfemx/LcwhJ7vL0FhsZAlAPbXaIZfKToavyIfsXqfpUR4/n3ZgZIPGe
         LBewenfJ0LgSbFc0J8FZ7xbqltoMkloFm77lunrGWqmfwqXodFiU1o/qDwOy+j9kXlVR
         oeIZXlLDMzeOl/Lm71ET5yOpJjqfgRIYI9MjOGO07ZnFzYEZdKOhaUgWw6Qiekp1AzHc
         Vi9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798507924; x=1799112724;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kkLV1iVtx66/Xf4V8YMzgwRtt0w3C/NVnYXrj/hDwFw=;
        b=rSk+rHzU1ZILNzc4NSnrgVCGkYmrfrTWmQtQZ5dPp5wI9wjg6Gw2mBd2Qdpn8tl3jL
         FimrzMpkTMZTGT5QkA5rh7X2kHitpsL7qaeCmUf5kYK6JK9LXdmtDbx234Ajy9hN+wWl
         uEQXugNAY6doBy2A4hJutJiQwXGQarF3uXOqTz2YjbbSnl2buRLnDxmvcz0uM/u53dWZ
         8oI4RZj7BsBnkdNmhW1Gf/SlYzADlgz9IkoczUgog/0R9guO+kZnhxoiejTWLEISo2/3
         IsmOJDIYpwX9WtQ4JqgusAiJryW59kClWJTwfbKO7fvMyqnrjYbyb60bWx6o9d5iA01W
         Brlw==
X-Forwarded-Encrypted: i=1; AL+hErEnwMBDHh1ilyWeoz1zFIK6HfRQJ2KG0c4aNPnEhnmZ8M0zLd7824DaNyMy5HE1pA4sE6qDuAZY3AiVLRq9xtlO@lists.infradead.org
X-Gm-Message-State: AB4q+uGMQDMcpfs7gcgO7dmCs47BF17IiVOyfQcTDkZ9W681i5R4QZL7
	cTnNj2KtIV0U1Yluym0Vv7033jE7f5+574leCW10p1jGN231VnlqzKBL
X-Gm-Gg: AZFdTZczI/ECRpSlnrQnvP4oGmm98pZwKHin37fQ/SLe8N9U42yDTVobZv+tAz2AqYA
	PzXRYQuX7PQW2Qul/OFzrQTWDp3RONeG3TlP7+o6UGRVbolYXTQlEqM0abqcEDr+PSclSVUhqGg
	Nr2SHfGKu+eRw0V6v7+rBtnMrzM6qGOff/zzpXHZOZEVmXeKTl0Pb+ViDhrPz8awZMDV+jwFGLn
	1Ja85H0v9FAwNz/Z9tFiOFfx50Z3OPzjEmm0TlJKY6OxaW+ymusER9ftB/PoEVoeOtFsZhDNRuX
	Ie7ReH3mDzN24aegwbEg63vrSqVrFy3Ix42XYTlJbsgbYKdBKkqKvyCa9ex7EdlKmJkMoOMD5XX
	qQKH/j0uVYbVCrY0g5Pf7bdO9XbVFoPWjLyBJwNiCzWsEyc6DwPhT7G1u8kCYnHdZEBcfvtnK0Z
	DbJNLUj+jnO2yVNKy6aUvOFvUL141fpqJmejIP0fpfy4Jk1bPqt0FqshTuKUAdbK1xDpdvpZRIx
	qjk5iEPeaK2vyzg1UEZ+VIYplLM+/ZGBExb+Fw/XCCL/MXEPk/nLQzYq5CmFLVio5lTvCE+14ir
	YlvzAsxSvXbdH0yNyJRqtteY0tWCSVAi//oSpRc01P/DlXtu9vkIMjvzNAKqkSt9dms8MN244BL
	jysuDZmy/VNaIyg9gDvZUDkvUWc/2qLJ1nkZpPNMn
X-Received: by 2002:a17:90b:5109:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3bbbb7c5becmr17001731a91.47.1798507924351;
        Mon, 28 Dec 2026 17:32:04 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm45264810a91.5.2026.12.28.17.32.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:32:03 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 17:31:40 -0800
Subject: [PATCH v2 2/5] iommu/arm-smmu-qcom: use identity mapping for X1E
 Q6V5 in EL2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-mica-adsp-v2-2-4605bb83dce9@gmail.com>
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
In-Reply-To: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Srinivas Kandagatla <srini@kernel.org>, 
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 linux-remoteproc@vger.kernel.org, Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1653; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=mXynNJqGm0W9qK85W7tcnMGxF6M2TTUMRGYrKSCAutI=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvH2npjcqlGlaZLUd/OttsjL+5s9zx8OfMf2Jl5dnX
 Mcb/HVyRykLgxgXg6yYIstOpc9fAzMKL98RblwHM4eVCWQIAxenAEzEx4uRYXfDYq6jU0+ukVxl
 Ou2I9qol/c3yBt55Wc1yXTGZyyf4rGdkeDLZ5vn1dRsX7pZYG37Kf/uvU6G2B0Ik5hd+dxHc8G1
 eOjsA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_173205_511830_CEFE3D17 
X-CRM114-Status: GOOD (  13.46  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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


