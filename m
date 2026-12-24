Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2E4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 07:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xEBTxUm8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=csFhzRrA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jm8Xsm5aaejMVQIm/GDiEuBEx6jZ5ISs8mzlBB911w4=; b=xEBTxUm8UogaXU
	MXUru7iehnkn2z2tIRo1N/s/43OHHtn6xAixqof9CvPvx2wwx0SKbNlV5glYOUzDLJVdXsL2s8cqX
	AmyDug+H9RG0wPRPtssaAcnXFXbjAjMstJPa+FpCXNv3+q+tQ6L3Y8WM09qn/NTN8rvVcEb66cgEV
	BX7cR2prDUprEWwd7x6iFjnp8dx5OTT9Xzvw2NJ6Ilg1cCdSENUznu6ISbFExq6gLvWmNPNHFqzc6
	AlBEK2ntNY7WOGd1yUl4+pS29tJ4/n4zOm54X4yw6jjrbpjntWNtR2+Y73mDHEybB/VFqrcZvBm91
	squaRYzXmjSbItCA/PeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdL3-0000000EceO-3U3U;
	Thu, 24 Dec 2026 07:34:13 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdL0-0000000EccS-043r
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 07:34:12 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-38a456f1491so30552eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 23:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097649; x=1798702449; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jm8Xsm5aaejMVQIm/GDiEuBEx6jZ5ISs8mzlBB911w4=;
        b=csFhzRrAKveXp0vLlDgoT3gr6F7YqfXxrHs0d+z51l9+mhUczQoMo5okNpxD0eAa2b
         9WYIVfg7IKN5Q8BneEKjSr1a/yhsBILybNHhy1wrGxJ/SM2bUBUnqgI6wqm26jwFLYrF
         ZkfoK2hv8CGLfvkh6U+RWOFWYnaxi6b+oQ3Em1FvSsfvp0KZNmD/BsFBnR0/pS3Wjv01
         fRyng+Me4BpGPihB6d6lwm3fGDsBWGHEVlvVdbxX3emJqeI17IggVcIGsqKSxBQoO7Cd
         FeOHh+MdrE9P+WvPyCuQ6JtyVoyGBOBKlN4YJYkp0Idi6PSkQMGsy0WPdxW0dOv/Tjqi
         5pDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097649; x=1798702449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jm8Xsm5aaejMVQIm/GDiEuBEx6jZ5ISs8mzlBB911w4=;
        b=0JME/XRhkc89VXIGvTPtGfjkxrfS9SqmSXrMA5YLTkFV1CPLbMY6ecfUM24FQblPmj
         aMOEbZeN48mZHoEHGfJ2gCayNk+mzaXVeZDCXfcgeRNUxF0xlmI2GSp/kwh9AykpA+Uk
         D74wGhFamQle+JgDSDx5WdRmJHjQnzYIp1eSRZ4UO1pF6u+QNucbnv3U5zvN6C/3I7lC
         q7G0h18XPbbzaadPE8BlWpDQFi4jIs7o72JiS3q4SalqrZ3VnPAASoy5WgidgiOKlKja
         Vxb/K9AaWPq/9pgzlK2r289G7qU67uyRnEQHKa1N8nQqNzfBaoC7+HYigv3ZvZQofnbV
         x9lg==
X-Forwarded-Encrypted: i=1; AL+hErEQs6I/kfGi1v9iVeO8GfaccQG9oEF0rMFSKXu0GZ5HxOGZa9JVbI6qRW95ftjL1TifWP+TMWNqt9UYZ90tthie@lists.infradead.org
X-Gm-Message-State: AB4q+uEvk71DLHStOgtnoTONPDcHTUqrS9/B0l9bcfrgVPmQl2hhejBj
	hgymf95SbA5oGU1Pwv3t2jL+NNCbqdR0tHCOYmvH4riCq4IyUeiUawoA
X-Gm-Gg: AZFdTZdBkBZFPg66+U+Mng7o/33YvS+zLx+IngGKvRWqD4+6tlsuOzKiav0YfE0y0zS
	N6IblsTzjhoqh7gQZE1LodCLLk19q7mKCTOw9IZUMGEQHoL2Gsx21d989CFTr1aXQlk66Wu8l2e
	t4i5kHFN/8qlbKUGr0ORy5OaVg0b4u0BLnogmTi/AlVR4Chbt4Z0xu6g+rGhkLWOUKzyGfqzTr0
	mQW2K0qlTOn6Ooq8gca0+flD1QDilGnWB1coL58ybVRYcGwd7z1K5Nnih8DlBHI3aFPAR3SIFCg
	pbgJgYN6LkAfibTWS4g+j7ychLof7seQehVdxcPaOH+BzrLEy/UWtIwisDjQbyOwRfYSWncatht
	EHrYCp+aj8E5MO0fVJ7O8yqKhbIC8sz2LLxo6vuBvzkCXVSMIdNxxCJhRmaTQNyuu6MPuTppw1K
	qa3Mh7++9dcY2wCIN0eSQqIb5Q38Weqdb4FzPR3N5m9VERXDevPyTIioVFfUjHMAEHgs9F3zevG
	ukf43N6JOZ62F6gwSjNrvNLkAPk8K7s/yhz1lU/cvuCU6nWfmPPRp7jixB9g+5XTQhsGzJ54SAs
	g9lXzXiF3IiiKYvk0VT1cmh5wEWmm5x6nWBskq24HPfA37+TC7RjwLAyOwAf56dmg1G3AjIqZ9O
	KqppCzQbmaQxydUP1UfTbbNxiSq4RJ/+IG7W4o+XxtfIZm/BIQjDwsTc77ZFnQA5vMQ==
X-Received: by 2002:a05:7300:7241:b0:38a:cc6b:bb94 with SMTP id 5a478bee46e88-38b18205e4emr10537789eec.6.1798097648923;
        Wed, 23 Dec 2026 23:34:08 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.34.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:34:08 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 4/7] reset: bcmbca-pmb: Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:56 +0800
Message-ID: <20261224073316.285601-5-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_233410_056628_B5B44FEA 
X-CRM114-Status: GOOD (  13.82  )
X-Spam-Score: -1.9 (-)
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

Add the PVTMON acquisition reset of the BCM47622.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/reset/reset-bcmbca-pmb.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/reset/reset-bcmbca-pmb.c b/drivers/reset/reset-bcmbca-pmb.c
index 80159b92de88..c5f64d88e03b 100644
--- a/drivers/reset/reset-bcmbca-pmb.c
+++ b/drivers/reset/reset-bcmbca-pmb.c
@@ -16,6 +16,7 @@
 #include <linux/reset-controller.h>
 #include <linux/string_choices.h>
 
+#include <dt-bindings/reset/brcm,bcm47622-pmb.h>
 #include <dt-bindings/reset/brcm,bcm6846-pmb.h>
 
 struct bcmbca_pmb_reset_block {
@@ -110,6 +111,28 @@ static const struct bcmbca_pmb_reset_variant bcm6846_pmb_variant = {
 	.num_groups = ARRAY_SIZE(bcm6846_pmb_reset_groups),
 };
 
+static const struct bcmbca_pmb_reset_block bcm47622_pvtmon_reset = {
+	.bus = 0,
+	.device = 2,
+	.offset = 17,
+	.mask = BIT(0),
+	.deassert_value = BIT(0),
+};
+
+static const struct bcmbca_pmb_reset_group bcm47622_pmb_reset_groups[] = {
+	[BCM47622_RESET_PVTMON] = {
+		.name = "PVTMON",
+		.blocks = &bcm47622_pvtmon_reset,
+		.num_blocks = 1,
+		.assert_hold_us = 1000,
+	},
+};
+
+static const struct bcmbca_pmb_reset_variant bcm47622_pmb_variant = {
+	.groups = bcm47622_pmb_reset_groups,
+	.num_groups = ARRAY_SIZE(bcm47622_pmb_reset_groups),
+};
+
 /* Best effort: never restart a partially reset group. */
 static void bcmbca_pmb_reset_cleanup(struct bcmbca_pmb_reset *rst,
 				     const struct bcmbca_pmb_reset_group *group)
@@ -208,6 +231,7 @@ static int bcmbca_pmb_reset_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_reset_of_match[] = {
+	{ .compatible = "brcm,bcm47622-pmb-reset", .data = &bcm47622_pmb_variant },
 	{ .compatible = "brcm,bcm6846-pmb-reset", .data = &bcm6846_pmb_variant },
 	{ }
 };
-- 
2.53.0


