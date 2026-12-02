Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0058D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HzirIvjB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C75Wcs02
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hdb7J5XpANZI3Hf577QxYOADMzrX38iyArlFvJgFF60=; b=HzirIvjBEIErW1
	Wy2nXlEK8mwCheh+WPh0cxY8R2rf04UDmhL4MVME75BchEN8bx37959O86PADxxgk3te0ERCqEu7U
	xfL7fPzCxjufcMx3NPPAfAD56Rg58UUcb1Pzmknex6jVePX4lv2q54BOPT4EmGru7A/3ZTFwa4Pwk
	Dk64um/6XC/UcM2qX8fH+wfYfV6R3DoAi0c2IdzcktUCFlP2HsMrvJu1lxNPFvALVOgVmC6sfni04
	+0lEQru+p7CaibdZnLQJ2CQQYWG5TDPyow2Sf9RaShXudiTZc6axxICe+Y9iAx/7UPJc4uPvCM9GU
	MOg29NRojnPs4VqjbZ5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhNr-0000000B7hz-1R1v;
	Wed, 02 Dec 2026 10:16:19 +0000
Received: from mail-oa1-x35.google.com ([2001:4860:4864:20::35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhNo-0000000B7hc-3TZ2
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:16:18 +0000
Received: by mail-oa1-x35.google.com with SMTP id 586e51a60fabf-4a76f0cce5fso5837205fac.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206576; x=1796811376; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hdb7J5XpANZI3Hf577QxYOADMzrX38iyArlFvJgFF60=;
        b=C75Wcs02M19C8FWkYHUqzj42PCH38Q2MIdTAK3pcGu2b2hATwNgKNIpAPPoVf/5o0i
         wrSaVFagq4/RUmSF7qTOTW9s52sMXZBFsjqEuPt31fBCrS62VrSxLjsXA7eetNsh3Jvp
         jmizqSNmX7Q2Qfqe+P5CBC2IoCkQtOg7MzF730iGaMOZ4zm4RAgGaVNdk/QvuHTeuzUA
         lu4x8/UlrgPEYI1hcYOwHVg9SOiRWkMV0VqF7Rem4Cb/7lkiSa0d4gRUdEM5X/oWGW6a
         ZMc1Ly1wCIbLpGq1sbHQhFwrSAFE+ojX4vYJKXi0l5qLtE0H3ckwkX+RdtZQWYUKSmZK
         F+5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206576; x=1796811376;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hdb7J5XpANZI3Hf577QxYOADMzrX38iyArlFvJgFF60=;
        b=12+BK2siycdEdz85lZm/l0DAW0xdv/34/OBL2oyGhZhbYxy0gqlBf+5IfTXn/gIfw/
         22LgrLw0zUVnKjbsK/qEBastjLdPkB8S3bAlM4JnxIllAdZMJNWB9+4yqi9dxQ+1avAY
         o6IX8LgdFW20s94ohxQ6MwWpbCuzlhXHs0zGuCpcLpl8NCYQMEuD4sI3zaDI5UuxC0aG
         SF0WrEHUrM2y0ziZGZpg3Amx22wqeQiGWkU6z73DurDFAsgqbaazWhkoZwqFfyBpLpsS
         lF+Ry4ZdrsbHc4Nx4NnE71qk0xcQ5C9nRcfnYNUj8GXhv2AVc2zZ5O7FzS5PT1beLZBN
         Nahg==
X-Forwarded-Encrypted: i=1; AL+hErEuWdJ1EEBPom6FuEVV3RdE+dMFye63CbQ1Ccm6eHnpHWk0/I0RcC27l2HTsXX/Xae+k8VpwBmrVApahk7OvlE8@lists.infradead.org
X-Gm-Message-State: APuU4Z+vMxWzDV6uN4YRA3KFlL2ft7vf+FgEwsmzuG3cOyVrpOtB5WuH
	1B6B5TceZXg0rdH2aRkH/iFdc8K6RI9DnYxAV2us70CRtpKG4ximEicxLIDv
X-Gm-Gg: AZFdTZdZblatjs+bkrfbA8ZomsryO1hOE4qXaBmCMPJExD0B7yv8Z0y+OOkW7Mb7+kW
	Yx+2z7og7EbEP4lhggNtHCuXXXBqpudd2Mq2Tom6fs7zKGdlkIe3JokNKrdRfHoNWgEfGrQ9GOL
	uMsZLVmYXpY2MokKreqgcCTBhVmbfzf9WBwC1+3GCLFBRb8Ssdns0CIgAuU3YGr0MJF+rNOKeA0
	rUgc5gbqrWdmhnOtsqUqXFGXOBd0wRCDikIRe+oUiT/NoruYJIkAZ79Xj2VhnNAPO0udjScSUIW
	S9zboiUQSmF/t9j5+gu+xighy52d8zAvPepG9GgyfNgewtJxPqlcEm7A6803CIk1kg64vagQSzd
	y0IwpHBlnPDiQTBEPvdlst5zpGf/xyd896pzFR9XfWy8X9nRUeeex3efAyULxlmu61uWkqLKBI2
	iyv0uGUEwUliHCo1blNoga2KxEWbR6JXS4Rf80HVICSSZUH11T1xoEfoNMpsf9UzajqD7vP4wP/
	WsFnbuNL18+b+8lYbFkRLxqbsRtVFw9VVpXR8cnIhq84pcA0VeqF3Wyjwj1OmSIc+hsN0uN2Jo8
	dlIqyKJsW2FELwfx4orwJcCPzqoRAA1cZczz74v6nVKdNrApi+puC3Vxx9AeSoqmeFMNWtNAcjT
	5GBIvFT+wstzbAg==
X-Received: by 2002:a05:7300:1899:b0:386:b6e2:9fa1 with SMTP id 5a478bee46e88-386b6e2a02fmr42510463eec.34.1796206168621;
        Wed, 02 Dec 2026 02:09:28 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:cd04:33e8:ca6f:ad5e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e99fdsm134764015eec.5.2026.12.02.02.09.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 02:09:28 -0800 (PST)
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
Subject: [PATCH v3 2/3] coresight: tnoc: Fix fwnode reference leak on probe failure
Date: Wed,  2 Dec 2026 18:09:19 +0800
Message-ID: <20261202-coresight-fwnode-v3-2-0a96d911fa55@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202-coresight-fwnode-v3-0-0a96d911fa55@gmail.com>
References: <20261202-coresight-fwnode-v3-0-0a96d911fa55@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_021616_877789_E4DCCAC1 
X-CRM114-Status: GOOD (  15.58  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

_tnoc_probe() parses the output connections before allocating driver
data, enabling clocks, mapping registers and setting up the trace ID.
If any of these steps fails, probe returns before coresight_register()
can take ownership of the destination fwnode references.

Get the platform data after trace ID setup. On either lookup or
registration failure, return the ID if the AMBA device acquired one.
The platform-device variant does not allocate a trace ID.

Fixes: e54a52a28a36 ("coresight: add coresight Trace Network On Chip driver")
Suggested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
 drivers/hwtracing/coresight/coresight-tnoc.c | 22 +++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tnoc.c b/drivers/hwtracing/coresight/coresight-tnoc.c
index ec28b439d73d083ffa0de52ef454a9cd54b88175..2f3e2044676358925233c59ff3977fa36555c2c3 100644
--- a/drivers/hwtracing/coresight/coresight-tnoc.c
+++ b/drivers/hwtracing/coresight/coresight-tnoc.c
@@ -191,11 +191,6 @@ static int _tnoc_probe(struct device *dev, struct resource *res)
 	if (!desc.name)
 		return -ENOMEM;
 
-	pdata = coresight_get_platform_data(dev);
-	if (IS_ERR(pdata))
-		return PTR_ERR(pdata);
-	dev->platform_data = pdata;
-
 	drvdata = devm_kzalloc(dev, sizeof(*drvdata), GFP_KERNEL);
 	if (!drvdata)
 		return -ENOMEM;
@@ -217,6 +212,13 @@ static int _tnoc_probe(struct device *dev, struct resource *res)
 	if (ret)
 		return ret;
 
+	pdata = coresight_get_platform_data(dev);
+	if (IS_ERR(pdata)) {
+		ret = PTR_ERR(pdata);
+		goto err_put_id;
+	}
+	dev->platform_data = pdata;
+
 	desc.ops = &trace_noc_cs_ops;
 	desc.type = CORESIGHT_DEV_TYPE_LINK;
 	desc.subtype.link_subtype = CORESIGHT_DEV_SUBTYPE_LINK_MERG;
@@ -226,12 +228,16 @@ static int _tnoc_probe(struct device *dev, struct resource *res)
 	desc.groups = coresight_tnoc_groups;
 	drvdata->csdev = coresight_register(&desc);
 	if (IS_ERR(drvdata->csdev)) {
-		if (drvdata->atid > 0)
-			coresight_trace_id_put_system_id(drvdata->atid);
-		return PTR_ERR(drvdata->csdev);
+		ret = PTR_ERR(drvdata->csdev);
+		goto err_put_id;
 	}
 
 	return 0;
+
+err_put_id:
+	if (drvdata->atid > 0)
+		coresight_trace_id_put_system_id(drvdata->atid);
+	return ret;
 }
 
 static int trace_noc_probe(struct amba_device *adev, const struct amba_id *id)

base-commit: b7d7462c7f973b65de511db6bebb99fb29946ed8

