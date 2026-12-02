Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18FA9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HP7jAGYa;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GSSu04bF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZCE6FzoZ5EUlaw6PaOIxwXQbL2SwAr/w5KRqreYS39U=; b=HP7jAGYaC31GFm
	QPrsSUDsbD0avdgmjrsvXj2VxW/sg9ZcYGOz1Bu2UJhWwvx1eUZhPmucmYaG/UuHpv5nexwuS1ewJ
	rAk8LMNkyguv8XUJ1OTkGW4V13mg//lfqZFOIFxfYw/ZTtdAgC3siJOCuLA0LD/XglPISKAolsT67
	eZG5L9xOiKUUBjqAZVe5Q+S6VDVZ4Ks9DGuGC4WRKNCmpeBydN84V+kX7jIKO7qfZa2MGN4rfCezI
	/s85byH5CiI/1c79pM+RDxtrDG/F7UrgmEKJ/XjMnfKrJGSVRZZilksoMDavWehh4g2IC7Bi435Yy
	dkV+z4ttY92+dlw37FCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhHM-0000000B3bW-32wi;
	Wed, 02 Dec 2026 10:09:36 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhHI-0000000B3WG-2Qnh
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:09:35 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-386c336eab8so10428289eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:09:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206172; x=1796810972; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCE6FzoZ5EUlaw6PaOIxwXQbL2SwAr/w5KRqreYS39U=;
        b=GSSu04bFpOEqsI40wEqDqjiO5HB11JTN4CU1GCiYLugxOjRZ8vmYpEI2UvFjmUSy/E
         MXFic4PuWDZ2id7QWJ5S9sKDD6wd8HnMLWogtWoyqRm3cJrQyXKbqojZHr2JZuue8j7b
         DXQJxCPiaCU6u7wK0jLqUukeONIGSFNoSF51OPxRWgpAsXAZaVR8NWRps84QRjXEmXBU
         ogSJpHmgN4g/pTmMucUpKAt9CEOcQ/AwB3eR2umtyPa3/WIgT0oHpqeK0kxaIdKg6XOt
         q3CUzE7eZrEbAZPVziy3AorqY6KmK3UP4pzPWpVAFoxR5EITb+QSSC7axlC0yXbqEjD8
         CIKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206172; x=1796810972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZCE6FzoZ5EUlaw6PaOIxwXQbL2SwAr/w5KRqreYS39U=;
        b=c68l+xLEsQSUXp8/v/Umy+iMVp/TJ/Tzmxb9IlMxtgpfOlMRjjWBshmgZQWYugc0Jz
         fyfc4S7RjzYzfemGp1iJUyhd9xOy5/60BYXvAKQsajVpqa+2tzGoIhTaqhnyQ+KFJyR1
         //32o4tUwVBHcoIAE8vxrmHRomG8D+IqKVJOZfelyi/3QHURJtI0hAIt4/WuiByG8GA3
         5dUOiTpEoDuRaZ0cKRkYFPRtB8gStfUutQNrBEhSAO9mtOfOOM0x4Ih7k6ZaoeHSCTEJ
         gBRB4IovKrQlrv6TTR8JrxtV6wb3dYRQIG3E1CURmH7GtYBCzBxHsa0UWZi2ArNl2rDt
         5vfg==
X-Forwarded-Encrypted: i=1; AL+hErHtgpH23DBDARPOP7Y/ZzPP87/+ZjnS5q2YDoeYrBIiq9YZjDfcW4RPe0oMLTL8AGGeydkN/2XTXSS8QALMKAaU@lists.infradead.org
X-Gm-Message-State: APuU4Z+y8yyryhyY4qLTd7WrAgixxY7BaViR4QjNLy+SyPjHBDprXmai
	LXoZeiJ1rcIfuy5OStuv3WPndxVcuj/z4Pa2oYhbH9lLmnUe2mWSVW0=
X-Gm-Gg: AZFdTZf4GBFABbaIIi0xpRnfUfdO6PDDUAjw1nT0h5yZWO/of+vwndB+OjEKIdqh3TR
	0vfvdkPOcfb5wS7ZUtbmVHSVzwsEZBFN3W5wEmS1U0z4hUm7FL3bsnaR9thsAzY4kYssu0Uvxpt
	p0aLRpAzjIOB9wUGiUuxv7QvYzbt+s8BA6GAvE/PK7oT51gSqnPmp2eq2s+Ub8BfOpjK2DgfGp1
	KFJl68ARJhaaLjvc+RNXdVnqTCzbWbGcdBU7L7Qm5fxseWLanRzRQFowPy8b7v3BSowLgxP+8Tq
	gLgjRw1d1yM4tMd1cSIsTE6msaoDF93mM3moi6PaXmocFbM04S1mtjkJ8NrUMxXI22O2AfAyg8P
	WD0/4LzJ28aDJvxLq1Wu8hpxLUwEgTCrvn2yZbCgPnir8alohk6NltYbTc3njjW8F99Vy4AzI8X
	22tgjBX+uPK2/b1M5gJ4DGWBiYwUnNKK53LYtXukjZb+s39jE6X0N6sbZ6U0EPmxSvdNoAYSw3j
	c1PkJWOP8fwWdei9S/1puO/Ow/WKmoqTJhxFQLUKSt1+KUMErH93p8zbXKIp9j+g+gHbzuFDJg/
	eQl46DDp2zDavGfahH/p8iC+KpHBeEUApiAsMAN4b84W0RfLeE3CoK9eBZdS6TOh6/mZ1TVVVh3
	qPrnZMFeQ0DVNZw==
X-Received: by 2002:a05:7301:7309:b0:382:2ae3:b1d0 with SMTP id 5a478bee46e88-384b3e788a3mr38980002eec.13.1796206171625;
        Wed, 02 Dec 2026 02:09:31 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:cd04:33e8:ca6f:ad5e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e99fdsm134764015eec.5.2026.12.02.02.09.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 02:09:31 -0800 (PST)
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
Subject: [PATCH v3 3/3] coresight: tpda: Fix fwnode reference leak on probe failure
Date: Wed,  2 Dec 2026 18:09:20 +0800
Message-ID: <20261202-coresight-fwnode-v3-3-0a96d911fa55@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202-coresight-fwnode-v3-0-0a96d911fa55@gmail.com>
References: <20261202-coresight-fwnode-v3-0-0a96d911fa55@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020933_353969_657A8896 
X-CRM114-Status: GOOD (  15.44  )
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

tpda_probe() gets the platform data before allocating driver data,
mapping the registers, reserving a trace ID and allocating a device
name. Failure at any of these steps leaves the destination fwnodes of
the output connections referenced because the core has yet to take
ownership of the platform data.

Allocate the name before reserving the trace ID, then get the platform
data immediately before registration. Return the ID if either the
platform data lookup or registration fails.

Fixes: 5b7916625c01 ("Coresight: Add TPDA link driver")
Suggested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
 drivers/hwtracing/coresight/coresight-tpda.c | 29 +++++++++++++-------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tpda.c b/drivers/hwtracing/coresight/coresight-tpda.c
index 63a97931246302f74c0d2fb5e70f43d31f0475b9..62e15fc9b6ec9ad7801257ff706778abd2487fa3 100644
--- a/drivers/hwtracing/coresight/coresight-tpda.c
+++ b/drivers/hwtracing/coresight/coresight-tpda.c
@@ -566,11 +566,6 @@ static int tpda_probe(struct amba_device *adev, const struct amba_id *id)
 	struct coresight_desc desc = { 0 };
 	void __iomem *base;
 
-	pdata = coresight_get_platform_data(dev);
-	if (IS_ERR(pdata))
-		return PTR_ERR(pdata);
-	adev->dev.platform_data = pdata;
-
 	drvdata = devm_kzalloc(dev, sizeof(*drvdata), GFP_KERNEL);
 	if (!drvdata)
 		return -ENOMEM;
@@ -585,13 +580,21 @@ static int tpda_probe(struct amba_device *adev, const struct amba_id *id)
 
 	spin_lock_init(&drvdata->spinlock);
 
+	desc.name = coresight_alloc_device_name("tpda", dev);
+	if (!desc.name)
+		return -ENOMEM;
+
 	ret = tpda_init_default_data(drvdata);
 	if (ret)
 		return ret;
 
-	desc.name = coresight_alloc_device_name("tpda", dev);
-	if (!desc.name)
-		return -ENOMEM;
+	pdata = coresight_get_platform_data(dev);
+	if (IS_ERR(pdata)) {
+		ret = PTR_ERR(pdata);
+		goto err_put_id;
+	}
+	adev->dev.platform_data = pdata;
+
 	desc.type = CORESIGHT_DEV_TYPE_LINK;
 	desc.subtype.link_subtype = CORESIGHT_DEV_SUBTYPE_LINK_MERG;
 	desc.ops = &tpda_cs_ops;
@@ -600,13 +603,19 @@ static int tpda_probe(struct amba_device *adev, const struct amba_id *id)
 	desc.groups = tpda_attr_grps;
 	desc.access = CSDEV_ACCESS_IOMEM(base);
 	drvdata->csdev = coresight_register(&desc);
-	if (IS_ERR(drvdata->csdev))
-		return PTR_ERR(drvdata->csdev);
+	if (IS_ERR(drvdata->csdev)) {
+		ret = PTR_ERR(drvdata->csdev);
+		goto err_put_id;
+	}
 
 	pm_runtime_put(&adev->dev);
 
 	dev_dbg(drvdata->dev, "TPDA initialized\n");
 	return 0;
+
+err_put_id:
+	coresight_trace_id_put_system_id(drvdata->atid);
+	return ret;
 }
 
 static void tpda_remove(struct amba_device *adev)

base-commit: b7d7462c7f973b65de511db6bebb99fb29946ed8

