Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CACA0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 20:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RmjiHpRL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hzz4CQGM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ptY1n5lii72N0978cNBJQHxXClSSTBfkS+m/uB6NW+4=; b=RmjiHpRLm8Q/42
	AnZcdS3rH6zkf2Jy4gX2rrhTq5806q9B5dBy8bUQUkQymK3z7QsLuEUqKPrwxidy2R85FLhHV2LW0
	NDrRbw5qtCB2/rM7wobonP+MfuHHf9bHzjhrl1tVEI4yxbckbboRmZC6YtjHQVbKxYjFNebKaoQZm
	OynXW6uIKjkZzzYDhCfhSUTITh2xxV8k8LagzcN7CSHTEimobL2WDgkQpEH5QiOHeZHsvHTs8+y0H
	Z2+gLpj0irZH5/8AXweRPaHJDmYiT8fK2UVv1JohNwgsSGxP6JWoWHTCliINHsXOI6tGAMIke3UAw
	KRjiDfpDYwtX6OnANm5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgpTm-0000000FhF7-3CNF;
	Thu, 24 Dec 2026 20:32:02 +0000
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgpTe-0000000FhCL-0veg
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 20:31:55 +0000
Received: by mail-pl1-x62b.google.com with SMTP id d9443c01a7336-2f79ad9e321so14432665ad.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 12:31:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798144313; x=1798749113; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ptY1n5lii72N0978cNBJQHxXClSSTBfkS+m/uB6NW+4=;
        b=Hzz4CQGMREyZZ3xrKsY7lZ/+6K0AaZht4GWE7uggTLsTYdXY+vjjxlza5ruOfqfH6f
         TfJmrGbyLdWBIwaH3whY2DumQ7cF79RbXpHiRIdX8saxtOBlwli7ZKa+qm7xFag6IffX
         49GKwLNM37B2jPTFdhyAdIL5sE4tK9oL7nMkhDojZLVJLHgBoRXMV+7kiESGOUfhfJVR
         Z03EWAfxdhueIH6qHJwuerlmAnhdEMXzJouAgT52I+qvawEPzRNtcLwBi/Cqkw3oRFpr
         Gu2etBv1waecHb2OzJgyp1ngXti4N7MPNQlZVUGMSWTuQsLaS1yoqogU3r5daPyH8KJZ
         gX8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798144313; x=1798749113;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ptY1n5lii72N0978cNBJQHxXClSSTBfkS+m/uB6NW+4=;
        b=Yyzlko7nkLN4c1VC3j96GyurX3bqcyYXJdmFdTVP4mQVfk2n+B5lai0IuQHqFLn2T1
         3hICGQKN0AgYoE0e4MIN4EI7NbpSgoBRovOCm+jOOCjYdjG2mK8mbIY2tP8XS8dCUM60
         9pAEwTfTgOWa5+obGQQKIRZUQwuXVk6BoLIEwr3Mdn+X4kfG6OeQtb1/dxIagNLt0mVC
         dQWdZk03TjB++IgUo8VKNjWNqWc21dhkmITJ2E8I/Q3wJcor+LKtvXZHL7bkpaoP74QE
         ZZ3YwkLNW7YV/gmR9QwJlQWE4hUo46QSq7o8JACPR8Y7BQys83pChUhmuJr2P93BetwO
         ag6Q==
X-Forwarded-Encrypted: i=1; AL+hErG9ic31mjO6KImsWP9yqhEoqYWMVNYv0LeTrj6qv9eiPeGYOv7m6ldPoOWGsoGT7HYcjX2QC53BJ7oL4fyr9BJd@lists.infradead.org
X-Gm-Message-State: AB4q+uGR0yzl9WeyQuTWRMZzyJiqirLwu6jAQd60NUUNo83LLdDoqfBE
	ouJGebVgz7t5NtW51T0r2o3J06SRCltTk3kxMaP3rEB9YZLiA9Hc1IFf
X-Gm-Gg: AZFdTZfb3Gyaoq9OugBNIDe+1OV5B5BypRWTb6wpIW/RV6BvQh/mB5runzdj64gUpjJ
	CtX4ZzR6zsJeGITlXayhuO+hMJ3DrUtJTgAlXeKMauZUKwyvgs0jkg5tkVrQ7q7msIfQvj/+s+d
	PVJSIfGW2MlJ3TkXoIpS8pAdCaJs4OK5Yfos+KXT0czJ+DjNBHKBGxnyHslouFMBGGg16x6++ug
	xVQ8ecxhq60ioBiPMFHYMPdRZfxNJg3/TY1PbB9Sj6WtpSxuEEa3jkolApcTPwRb7wkkTT4Ntm2
	6p4lquecShY3PgjO8+ubIPOtTLXKtGxaungsIvICqg0Q7at6EugABxDI7aUW0oJIoPg3EFmmbxB
	BwLCyuSQ7SETKowEE1Iqzj6HavgYUv2w8Li1+o7TKq91CPi79ROMw3YwT8IXB0PjkM4wLNu/P+r
	yX+UJQHM4T3NreMhfqOEyTJQauhh8zcDoQRsNFWoK5hkpzS/25Fa/yseyUXIcrFw2cNDwjTCV+r
	0BJ+RsASm7lrJ6vaw2hcsFZ5igYEe5XoIiDz7WhZRwFUF8hNpw/obLnP54HWSSj8s/KxZd9bs4v
	uZpAiHE9FrCZRJN1HMN4FTKpdXvhd+dY5PJ7IIE655CEHyx/s1SbyGd2OIssdM9ohlwmIvczuga
	rCfbATcI+GjjvegFc52vRyg5sysd2uqt+NxBSpIQ4
X-Received: by 2002:a17:902:db0a:b0:2ef:f656:2dc2 with SMTP id d9443c01a7336-2f7721278c0mr98012425ad.31.1798144313331;
        Thu, 24 Dec 2026 12:31:53 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f712e37061sm105409275ad.16.2026.12.24.12.31.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:31:53 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Thu, 24 Dec 2026 12:31:41 -0800
Subject: [PATCH 1/3] firmware: qcom: scm: add
 qcom_scm_is_pas_get_rsc_table_available
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-mica-adsp-v1-1-798e8b7f7390@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1774; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=/BVYqtQLKIPQumewPFFq6fb5WcXgzOIqilnzMmsTQjk=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNm6jSZSbpf5Nikvm8awSCHkVe0n7vt85gkPw343H75ud
 7n5zumAjlIWBjEuBlkxRZadSp+/BmYUXr4j3LgOZg4rE8gQBi5OAZjItf8Mf8VvFtj4nLwjcCRx
 RsC2Q8V3Xny3ZfhW5h0dKp4Qm8hyfS3DP12fM5xJvkr72CdtY2wUFJvzzEnn5lWXxsgnd833GE2
 azQgA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_123154_264838_8A9A56E0 
X-CRM114-Status: GOOD (  10.35  )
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

When QCOM_SCM_PIL_PAS_GET_RSCTABLE is not available, we might need to
fall back to IOMMU_DOMAIN_IDENTITY for iommu.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/firmware/qcom/qcom_scm.c       | 13 +++++++++++++
 include/linux/firmware/qcom/qcom_scm.h |  1 +
 2 files changed, 14 insertions(+)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index ee2d801892b0c..1da2bc5544243 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -1038,6 +1038,19 @@ static bool qcom_scm_is_pas_available(void)
 	return true;
 }
 
+/**
+ * qcom_scm_is_pas_get_rsc_table_available() - Check if PAS resource table
+ *					       retrieval is available via SCM
+ *
+ * Return: true if QCOM_SCM_PIL_PAS_GET_RSCTABLE is available, otherwise false.
+ */
+bool qcom_scm_is_pas_get_rsc_table_available(void)
+{
+	return __qcom_scm_is_call_available(__scm->dev, QCOM_SCM_SVC_PIL,
+					    QCOM_SCM_PIL_PAS_GET_RSCTABLE);
+}
+EXPORT_SYMBOL_GPL(qcom_scm_is_pas_get_rsc_table_available);
+
 static int __qcom_scm_pas_mss_reset(struct device *dev, bool reset)
 {
 	struct qcom_scm_desc desc = {
diff --git a/include/linux/firmware/qcom/qcom_scm.h b/include/linux/firmware/qcom/qcom_scm.h
index 48e627079e978..e1d08a062729a 100644
--- a/include/linux/firmware/qcom/qcom_scm.h
+++ b/include/linux/firmware/qcom/qcom_scm.h
@@ -60,6 +60,7 @@ enum qcom_scm_ice_cipher {
 #define QCOM_SCM_PERM_RWX (QCOM_SCM_PERM_RW | QCOM_SCM_PERM_EXEC)
 
 bool qcom_scm_is_available(void);
+bool qcom_scm_is_pas_get_rsc_table_available(void);
 
 int qcom_scm_set_cold_boot_addr(void *entry);
 int qcom_scm_set_warm_boot_addr(void *entry);

-- 
2.98.0.rc2.307.g244b56dba8-goog


