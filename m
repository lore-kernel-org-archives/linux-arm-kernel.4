Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77BDE606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 00:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CrzKojk5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0e5aVbPt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qLbF7q3hPNhpqDYYSIbbmtqSY1/QWZrWb0kSvliYUSs=; b=CrzKojk5kBLduBk3QpWizsmPZ7
	MUtqPDITAQ/8fGC8dUixCXMcSjPSWT28y3hN31mOgAO44c4eSCaMPLIaeMW7HLnVS0e7qWDamAcOm
	ZCYn5oGMoqlbd1lWP2aXu66qn8Fyv4m48M9QgiWEpfyCOxoA26Vshqg1JdR/r1nhshtAzFFGQHreq
	ykbmXjApYPLHzOnGE7SI0m8v2HtZ6rUh6Z6kvEpqJCWhFWWBvB09BmRrxQXBpWFnmt0+CZaWH8zT+
	Kv1rVlFbhlLGu6jXU04XqQZ2lfR/Ovd9oL4unU0lGtqQ44aV0o6Y/5QzKgaf6bD8/3RaUZ3Ndg6/V
	xyedxJ4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHc7-0000000GHpl-2SW4;
	Fri, 04 Dec 2026 00:57:27 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHc0-0000000GHov-1iGt
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 00:57:25 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f048476ab9so3739765ad.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 16:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345839; x=1796950639; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qLbF7q3hPNhpqDYYSIbbmtqSY1/QWZrWb0kSvliYUSs=;
        b=0e5aVbPtq8kYIFYc2uJoSfXrWmp8jKG64+8iFly+CSSVrBrOjKe971boXLlE/iaCyl
         Fmc28yLbjiin7pbNQvwPq46ICL7kLHvSidvYTi5FKaXmhVko/198nAA/5pZ/7PJJtoxo
         r18kCH36rCjAXbShXZoT1cLsAt0hrnniV+A91cWkQsSmoP9si0fD5SqP/n7X//aXHypx
         7IM5AO6V2uDYanuB1WB4Qd8WAR/+bZw8inlggQM1bv4E863yZznWb5XWV84NrDdjQT01
         uCTGlL12dfSOM6l88+Rcj0LxqI5ydYx4elXbKkB/2ZqwDm2z4BryRBBgOYTFRVjNfjzm
         Rltg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345839; x=1796950639;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qLbF7q3hPNhpqDYYSIbbmtqSY1/QWZrWb0kSvliYUSs=;
        b=Qiivb29iYMfO0eAXCvtY8lAYanop+6sJdzVax23WOoeMmU4bRj3rdf6hXkxcjWePBI
         w0SgoBWcmTdMK0bvznqzDEJ8YIrCtb/5YDBh/ijZ1P3jiDEoZRdFXDCutScV7nzBTmdX
         0lQOo5iZwJds1knAtDkbR07Gqs0siyvvolWqSR3KXXNaFZOd7dC0jBXWc9PRZYVS0Mmz
         H7o0+PR2xCc6NGq6PZa7XmhGpLys6BwEr6XucGFi+pOzxwsvNWxsYCC3MqgYnGeYOVx7
         Mc6ha8e4aNunwcM0fEkInKQr5g/h+jbyfXv53riKLKgUsjMxJG47OUchL4eidqEH0ErI
         6myQ==
X-Forwarded-Encrypted: i=1; AL+hErGuuA/FeJGb9dhfy9wHJgFiMtkoGuKYU0adD61XA23C4Ymaq8f9pPbYhCkQiRja0XzKzz0whQn1jCmkLLE5arob@lists.infradead.org
X-Gm-Message-State: APuU4Z+VU3sNxs97l4l6aDOVWchH9zGpg5o/YOGEMi6uRAiHBkTuxg8u
	K6Ul+99XWAU9WXbnVjCxZROBKnKDX7+GUXpkSGLUsl2Xis818Go+DtHgP7vGd4NS
X-Gm-Gg: AZFdTZfKsPD05UEV+4a6kIhKSjGQbZKi+iV2DqEcJvFXXfvUpjI1SB7QcvKYC+74yHP
	XYZI8vtZhE+Vv8qUO2Smp6CUmDPOFN3lbBoJZopB23ZrHZ2YH4oCbjRgp/pJKxuDxSLgf7iXdcg
	juz1GyCn73dzDH4RCOUgxJidBESlICFuNR3UHHJYU8XbJBjxNSr2c7CL3HN+qByyF4C3aiZRUZm
	4xagYgo4r71aw8vtUTZOviX7pD6Pt90E/06lgbijAV8iQvWE6TNIW09EUuujf5h6gmYWssU9rPz
	yc/euPYhSEy0NdAfQv67TiHqdpKkeI2I4lQAW4oeKdnSvOfgyUPMwNvc3a2R5NKK385vZMwi+yg
	bc46ufOLWOjdxr3Oe76bJiy3K8EEtrtrtoJoXN3ud5Fcj+jqeL3dEOuuj6fNUc6ps2mZJz09bMP
	SPLexzsBF5An51qIAjXluklgsJRMyhBiO2gjXgjc7s5mK/CT1g8N5H7K/c4nvf1Kv70WhwP1rz0
	q4KMzvG/WGuKRziCIItaZeY1J1prpSUn9Opl9w7H2eLBX0dvYhUozccWJaQJ7u/FCnSCR5ELJpw
	kYNuWfyMlqQYKP5Wdjq9I3YL42FfzjAOQKg9zoTWBk0K10jBxjhHlzUL83JztWx6wYisqWRiT0q
	Nd4VThy5K0ToLSSI=
X-Received: by 2002:a17:902:da90:b0:2ed:21fb:e764 with SMTP id d9443c01a7336-2f1ba13c22dmr2960465ad.16.1796345839243;
        Thu, 03 Dec 2026 16:57:19 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7962452sm2114405ad.60.2026.12.03.16.57.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:57:18 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Stefan Schaeckeler <sschaeck@cisco.com>,
	Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-edac@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] EDAC/aspeed: do not fail probe when ECC is disabled
Date: Fri,  4 Dec 2026 08:56:37 +0800
Message-ID: <20261204005637.2354401-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_165720_478466_1919DA71 
X-CRM114-Status: GOOD (  14.25  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Running an AST2600 without DRAM ECC is a normal setup, but
aspeed_probe() returns -EPERM in that case, so every such board logs
"probe with driver aspeed-edac failed with error -1" at boot.

Return -ENODEV, which the driver core does not report as a probe
failure, and lower the message to dev_info.

Fixes: 9b7e6242ee4e ("EDAC, aspeed: Add an Aspeed AST2500 EDAC driver")
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
v2:
- Shorter changelog; the AI note moved below the --- line (Ryan Chen).
- v1: https://lore.kernel.org/all/20261118151907.3949719-1-ericyunlinchiang@gmail.com/

Tested: on QEMU ast2600-evb, mainline d06ce6f1eb5e prints
"probe with driver aspeed-edac failed with error -1"; with this patch
only the info line "ECC mode is not configured in u-boot" remains.
Both kernels booted to the initramfs, which then stopped because no
flash image was attached. Not tested on hardware.

This change was prepared with the help of an AI coding assistant
(Claude); I reviewed it and stand behind it.

 drivers/edac/aspeed_edac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index 6e069b255..e6f8cf78a 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -295,8 +295,8 @@ static int aspeed_probe(struct platform_device *pdev)
 	/* bail out if ECC mode is not configured */
 	regmap_read(aspeed_regmap, ASPEED_MCR_CONF, &reg04);
 	if (!(reg04 & ASPEED_MCR_CONF_ECC)) {
-		dev_err(&pdev->dev, "ECC mode is not configured in u-boot\n");
-		return -EPERM;
+		dev_info(&pdev->dev, "ECC mode is not configured in u-boot\n");
+		return -ENODEV;
 	}
 
 	edac_op_state = EDAC_OPSTATE_INT;
-- 
2.53.0


