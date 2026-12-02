Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20EC6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BDloQZO2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7AnO5m4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iZOwwMj86VpS8N/Qwq08PlBIcB2Qoyq2wz7u+yfKCoE=; b=BDloQZO2WDMcVn
	mxi8I/sB5Y2fJhw9HJmzQzlcRxncXiG7Ejt0JSfiB+0Z1BYBqrKEiheXkAFppapD2NuGu01uBW3yr
	FeXGNduwE023H+YzSC3I0cDCaNhN2v/3lvuKMzxelvjEe0SJxMEIXmFoOcL2x2ytWpAFQiTcekFNF
	XTQ8vMO+Jsp5G6BXO9Hoq4kLicV01m0IcdO22zYF+xZZ7N/+eKhgQSReFKCaem/UQxKoo5k2anU/5
	C0ASyZ2/HN5cPQuRwgrlOnZVRUDXdo/tpm0gkrh0EqTG3Q0Md0onyS16xyT/ifgmDR62f5whZTqRW
	c4eRYSVO3wsQtY7tIHIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhHG-0000000B3TT-2FcY;
	Wed, 02 Dec 2026 10:09:30 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhHC-0000000B3NN-23Zd
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:09:28 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso13391141eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206166; x=1796810966; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iZOwwMj86VpS8N/Qwq08PlBIcB2Qoyq2wz7u+yfKCoE=;
        b=l7AnO5m4kvdcYmSCrkVbmnkwhYYg3IcsRll6wf3qsMadZYqyhrTyvJu5TZqtiLug02
         MvFjqxB976AAJPd17lALb96YxjQ8sJRiokL+mKgvkFMW13St3oLPhuOGOiT8Y8Wm5pWG
         HFXTNn447MqFjIR6nBupkUNJotpZ8/JhbOO+U15h9uG2oir4y0r3YvwyNmIwWiRj5trP
         tzd8gCV6OpMyZaDG5kZ/OKn3VHpIWnKegflPjrfa9QdlPZ/mfpfuRGLOvUJSNpH7ybHn
         bCQZPZkGngXle/e7TdkyHV90IotfqhQfDmTZUBsIiArWzlf8ii+qGLAxAZbeoemiMK3d
         aj7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206166; x=1796810966;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iZOwwMj86VpS8N/Qwq08PlBIcB2Qoyq2wz7u+yfKCoE=;
        b=YCGdKaA/yiXUc2aLvTRjTdAMFpHt9tlGRYG5VPIYRAu7wuMsXuU8iaVAiZjK04fJmF
         O1IprieB+sOtDs8QLWSePtXRDs8w1okQG7O4UrJV5nlAakRuiCTRN4ZJqw6JagniJxPO
         qQFV+0ggv3lzfj1zLurx2VVDBon834AovcVY6lXw6+y6pHopdLND8UPZa4j0ablKBdJK
         JohBqOzGnOcgCHmkeLSxm+JUuIfVFjBTb+js2+PrDF8N8oDUf32J6yJbLggK0mqurCta
         RjURIkne8F2novThD26wvF0+u4xA+y0vijIxynjz0ikGYZwEZAOGBCJpH1GUAWbhDphk
         dxKw==
X-Forwarded-Encrypted: i=1; AL+hErEA6rhA8kRFSssfoddy7pfQR0F2kelZHSjVcnr4DD1hsuiXiII2eeFylUxeryI0NIyPsCf5RsgqbaOEJshq4uoQ@lists.infradead.org
X-Gm-Message-State: APuU4Z9CsW3qHk14CH1vSemGruJWVHfy0tOfur9MBZudvFa9g2aufzqR
	IjaHihWnhAr+QPq9oW4PsGh5j/Icc0qoLCuuHmq5GrekP8iBmU5/lYc=
X-Gm-Gg: AZFdTZeIOywwkqaNNv57VTQoC1l1gxZ1EVOL2IxjH7dZMrjNx/hck+LvFm2Yh3sMSG0
	BtpyQxYMCfDJZmw7NM4Wc+Om5bfcnrsW+hXQ+qSdedwmxQ8LCdykoqW1ngBhQP/ejNnWbAdjw8e
	2Vi5igyMAwuo49cx0bRyhvc+7kgXocvnk+nKG+Dk9W9x8mVq+SzUTG9qnpzIyNZvBP9OCf5FxxA
	SsYJMq2zch8oO7Asn1thSthWjBNuF/Lx1GoAepYamLa20t1AUZQc0mFsyqxWpJ6BGqi0WvKpVQk
	A0CXzZeWpJ/rFCnPZopfLuwVwFYUh7BE01655ZeGWRc+J5xbybDvyr9AnsA+LQEMpl1LMnF+AKi
	RDKoTVJQG+qlL79O+GVxG5XGN5hOPM5KNoFNXKaMSDvdMpdydI3z9pACR3XpkMDiqesgjKmShpS
	phQfEl/Cr2W8MlIcAUHVvYBjYsNp4S4jHMhUBY/MLdbXg4GOVvPUW0gbiKJygOq0++vUpszRfIr
	S/qANfTFpCbvU3GKxpfguF7v8Ajb0JMogKFNmV6FVe+cUVFGQhKuuVS7PvblkU4Q7exJTXCAr2K
	SBWHhars1162Q4vDV70TJqiUe7Z2ApbwDX69LXhiDL1ALz43NaWHf9/euzypAZNXEaFD
X-Received: by 2002:a05:7300:c00c:10b0:387:2fe5:907b with SMTP id 5a478bee46e88-3872fe590bcmr2581586eec.21.1796206165597;
        Wed, 02 Dec 2026 02:09:25 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:cd04:33e8:ca6f:ad5e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e99fdsm134764015eec.5.2026.12.02.02.09.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 02:09:25 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>,
	Leo Yan <leo.yan@arm.com>,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/3] coresight: tpdm: Fix fwnode reference leak on probe failure
Date: Wed,  2 Dec 2026 18:09:18 +0800
Message-ID: <20261202-coresight-fwnode-v3-1-0a96d911fa55@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202-coresight-fwnode-v3-0-0a96d911fa55@gmail.com>
References: <20261202-coresight-fwnode-v3-0-0a96d911fa55@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020926_566486_C8B50C6F 
X-CRM114-Status: GOOD (  13.42  )
X-Spam-Score: -1.8 (-)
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

coresight_get_platform_data() takes a reference to the destination
firmware node of each output connection. The core drops those references
on registration failure or when the device is unregistered. Device
resource cleanup alone does not release them.

tpdm_probe() can return before registration if driver data allocation,
MMIO mapping, dataset setup or device name allocation fails. Move the
platform data lookup after these steps so every successful lookup
reaches coresight_register().

Static analysis flagged the TPDM error paths.

Fixes: b3c71626a933 ("Coresight: Add coresight TPDM source driver")
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
 drivers/hwtracing/coresight/coresight-tpdm.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tpdm.c b/drivers/hwtracing/coresight/coresight-tpdm.c
index 8464edbba2d45efa5ba041dae70149a946c20465..f4b879bfca1a153f50012757e1b078605fa87944 100644
--- a/drivers/hwtracing/coresight/coresight-tpdm.c
+++ b/drivers/hwtracing/coresight/coresight-tpdm.c
@@ -1408,11 +1408,6 @@ static int tpdm_probe(struct device *dev, struct resource *res)
 	struct coresight_desc desc = { 0 };
 	int ret;
 
-	pdata = coresight_get_platform_data(dev);
-	if (IS_ERR(pdata))
-		return PTR_ERR(pdata);
-	dev->platform_data = pdata;
-
 	/* driver data*/
 	drvdata = devm_kzalloc(dev, sizeof(*drvdata), GFP_KERNEL);
 	if (!drvdata)
@@ -1448,6 +1443,12 @@ static int tpdm_probe(struct device *dev, struct resource *res)
 	desc.name = coresight_alloc_device_name("tpdm", dev);
 	if (!desc.name)
 		return -ENOMEM;
+
+	pdata = coresight_get_platform_data(dev);
+	if (IS_ERR(pdata))
+		return PTR_ERR(pdata);
+	dev->platform_data = pdata;
+
 	desc.type = CORESIGHT_DEV_TYPE_SOURCE;
 	desc.subtype.source_subtype = CORESIGHT_DEV_SUBTYPE_SOURCE_TPDM;
 	desc.ops = &tpdm_cs_ops;

base-commit: b7d7462c7f973b65de511db6bebb99fb29946ed8

