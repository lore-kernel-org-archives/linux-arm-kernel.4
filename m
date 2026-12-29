Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9956B606A6A2
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 17:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tmj435EU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tW2Rdmj3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+wJciog6M3Um8HUz+oOgwgExQ4oPIdGs8Yi3/NhVa9A=; b=tmj435EUSo+xY4mJePEIlAYYZ+
	kbV9oOxRfcIcuJXXNsCLrIJ/gXKqKGDQvmNGCy7xIqRNMAbVKG1g5GNdsPfjb2d/dsFuZk1HvfSYj
	tOKffEGwapwhJf8aupSRh0KtKCZLDXLGjrIJfbfvJSf+kGlkIKRg/mgzoYvpLEOX0mUb/BHUA4Amz
	UnDOJUIC02B7zC4qTKhGIx3QvxbYLJeQ8oGg6/8nkSikltKIAeDfTL1hLV12fZrd87AP0XR3xKQkY
	JrQsB+xSiA7Pf/mkZdQPiPvxeoj2fKTlgSq67wdOJKdxwDeJXRE73ou/QO+BXVRsvUAu4pZ2x5maM
	HePKRuPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xibAU-00000004N9Y-1U7p;
	Tue, 29 Dec 2026 17:39:26 +0000
Received: from mail-qk1-x72b.google.com ([2607:f8b0:4864:20::72b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xibAR-00000004N9C-2KsF
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 17:39:24 +0000
Received: by mail-qk1-x72b.google.com with SMTP id af79cd13be357-95157d59e0cso700972085a.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 09:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798565962; x=1799170762; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+wJciog6M3Um8HUz+oOgwgExQ4oPIdGs8Yi3/NhVa9A=;
        b=tW2Rdmj3rHayu0a+H9Z/fQ8jZSaXa+br+XqpMl15sPhEUaAdPJSA7Um0YZ1ZRcGRk2
         OB58A0OXjnAnttwzCJ8J1fvVT4n9+i9QqlC2LhkZqZIwxQxf8FjUkgMSYb12+f68Q/bB
         Et043iGLoek6kqO1o6Tf51iZc0hjnOT9jd93kVoWnJAUwUlDS1aYP4681H6BeeyjxDhH
         FP7j8IpCH9gmHWrW+b5YNclVjBKAXzyRttxNVCPHax7Dkv8/LzEiOdabH/+J1cysV93K
         9NgIPpGDJf+R2oEo1V8dKIEfpy4rscx1b0RXcAx01aDtog7ZpEYUo0fHStIYCupgq8Ai
         IxGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565962; x=1799170762;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+wJciog6M3Um8HUz+oOgwgExQ4oPIdGs8Yi3/NhVa9A=;
        b=E8TkUQ/KQ22mQfFGtf8Wl9WlyuT4S0XKQy2wUZNbDNOuzmdYtVmCVYBzCDUuc4S4MF
         BZfY8jL+iz9t1q94UQfFN948sLAg78UAsjxXlqy+BEdp7BVB0vreVuzQNnUOn3KkOZL5
         JxwVHfQPdTagyc0MR0E4pkaESAjvORTKl++zPhgc8JThwjN5M5swJ44iHu8pQwrSsi0F
         /PVOT4KXm24uEF7Ei5e3U54Ghh49J3UTgdMfLoz7MvXSemrHTpgMVhguFnGulGgNlfK9
         0hD0ejA7GZc5Piui+xVye7EuOd1bBUfDIaYWUOK8KN96VDXIAjVvOcL078uhq0Fzto0x
         PCNA==
X-Forwarded-Encrypted: i=1; AL+hErEITW/QUo+wLyE2zCPS3HIXEMhbQXnDv+JHm5bGeaAWd1/MyTuPUghGsqhlWgVlnuZ48UoxKncynp7XKy8JqBSk@lists.infradead.org
X-Gm-Message-State: AB4q+uFDW0YxH7irBscPB06jZP6au2JSvRhsxmzfSJ1neri3OHK0ij0w
	ASr7qtP6M2SU0fU80qxqpcav39x7lALEItpmj4PFu3lLmKDpRFnKU4D7F3lmDnkBFTI=
X-Gm-Gg: AZFdTZdRXi4ddy846c1kgThAg69/aOGsTugHLFQeQHA+NT7vYN4cd73R+yCx490zqmz
	SCilqUGEnprtUPrVCT1fEXt9ipmih5UitgM5mWxMrN3Uk3B/4e9nK9wqE/pNPMvDX41piXcywML
	kVn5HH698kJm2feod+LhIYv8jmEKWiOnvKb25iWGUR1OFrfjsYaSKqIX4Ysw6jHtid210jYF46L
	1dhlxJJ4bOel+6FA6jZdsCOsV3RLGguN1URN7GnbA8z9+BMcPoRKye+bzmTLZ6y5pvyRMxVzqUw
	qM768kqBJEs7TRMBalgjG0pn4u/hPddkmR7d2bKwgu1fXS/bZTM1VnWvV8NlaL9sfDAnt7GqhMk
	jR8ftLShAGbxkA9TgqJxmnoErWT6MsUi17Eyn6EtxKNFnXImbMUSRX5nb/Mo/ScvhmQN3uFC/R9
	5Xc2SPoW/FjMDKYllbTtokyuL5iPiBv87j8F6TnO7fxrwJqwJYpdWmHJG1AOSqd3SLehwhKTO3U
	LJwezyHxDMPKnaxFI5xjjNT3emhE3+EG7UdP9TuyWzUSjebKRIYFZo5Bv2CX+iZJCdjOxdye5fB
	xJ2cdXeB5WuvLFHEj16R1Riokv23F3H9N9d6xoD/5tlk7cj02XMW6qk=
X-Received: by 2002:a05:620a:28c8:b0:94c:ab02:5af0 with SMTP id af79cd13be357-9562be12260mr4440869285a.49.1798565961926;
        Tue, 29 Dec 2026 09:39:21 -0800 (PST)
Received: from zephyrus.home ([174.95.48.236])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-954c98c3c34sm1972660585a.0.2026.12.29.09.39.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:39:21 -0800 (PST)
From: Jun Bo Bi <jambonmcyeah@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>,
	Joerg Roedel <joro@8bytes.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	iommu@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Jun Bo Bi <jambonmcyeah@gmail.com>
Subject: [PATCH] iommu/arm-smmu-qcom: Add SM8650 MDSS compatible
Date: Tue, 29 Dec 2026 12:39:03 -0500
Message-ID: <20261229173903.3088112-1-jambonmcyeah@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_093923_599921_9413498E 
X-CRM114-Status: GOOD (  10.56  )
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

Add the SM8650 MDSS compatible to the clients list, as it also needs an
identity domain at boot. Otherwise the scanout of the framebuffer left by
the bootloader faults as soon as the SMMU probes, and the Lenovo TB710FU
hangs.

Signed-off-by: Jun Bo Bi <jambonmcyeah@gmail.com>
---
Found and written with the help of Claude Code. Tested on a Lenovo TB710FU:
it hangs at boot without this patch.

 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 583bd58fc..a034863b8 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -432,6 +432,7 @@ static const struct of_device_id qcom_smmu_client_of_match[] __maybe_unused = {
 	{ .compatible = "qcom,sm8350-mdss" },
 	{ .compatible = "qcom,sm8450-mdss" },
 	{ .compatible = "qcom,sm8550-mdss" },
+	{ .compatible = "qcom,sm8650-mdss" },
 	{ .compatible = "qcom,x1e80100-mdss" },
 	{ }
 };
-- 
2.56.1


