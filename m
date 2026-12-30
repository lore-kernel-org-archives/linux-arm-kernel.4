Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87EEE606A683
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 05:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X6ymWcYJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IG0O3pCm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AvQw+WJZbfYGK6iJPpIoLzqOHEq/bsJ/etH0GMFDxiY=; b=X6ymWcYJ1T4iNI
	l1C+DmNtK86LmKjzcM6G5fINDXFw3xgLeTgyypVwI5H6Tq07q59mkCpeasH3DroXtMsLi7bRodTEf
	DhYjZZwLuAnfvyNSpXKSnBX8nTqc+psYwIcq/KG3d0T3IhqOVBBVwRokpTVSqcBEy6G1VGbSWgn8e
	QLmiYgWi3T9bAM+/jQQ0FFH7b26q2+O03Ix3g+L4tJUhctcEbRcBewME1RVzLSGd493BOAjIgXR++
	louo5o9zF9OPshDM0Y925O3w7cH+kfUIH0CVJJqGOl7/B/NeFVXckST+vzfWfSt6SNFT0aTOdr85h
	7pxDpjSPrlJ7o1PtMyuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xim9X-000000054EF-1W6m;
	Wed, 30 Dec 2026 05:23:11 +0000
Received: from mail-oo1-xc35.google.com ([2607:f8b0:4864:20::c35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xim9R-000000054CW-0Kj4
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 05:23:06 +0000
Received: by mail-oo1-xc35.google.com with SMTP id 006d021491bc7-7215fde316dso3727060eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 21:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608184; x=1799212984; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AvQw+WJZbfYGK6iJPpIoLzqOHEq/bsJ/etH0GMFDxiY=;
        b=IG0O3pCmmpMw5uaHjo2TG4xh2RhOfUzLlFnY0S2vWtjYfl4udjXj2/i51f5sUfIxCn
         BxcjLgkR6H4iB4JTUFXX6TCBzLoQBnNAQZ3seatELTpJFTTBDgiihTqR0CKvwoucEdtn
         NX9PxD0erGnac+m/UFV9Ipy9FGLRS7dEgWbGBoT0ekiz01usC5R39wlhJdbpQGuoi0cm
         x1bR/yzbufQEcsSb29n1F0Lhjo51LPnn84ejoqz6Ok2/HdFRuqp6nGJIMDYukFtO/Ji1
         dvCqqxeM/CXOwc/rXeW8pHGc8kDi+pCHA5lLrmFFQAG6z7D+Ceop/leYHSUGh23PGSNV
         LLJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608184; x=1799212984;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AvQw+WJZbfYGK6iJPpIoLzqOHEq/bsJ/etH0GMFDxiY=;
        b=vRIYJY6LxQoogqtklctZZ0RR3cVFgEHLoSrqRv8XMigYZ+Wat1eqt4rB4tUtHJvijC
         cQfPO9I9dHE54lbF777tWoCeylCOXg1Zbkt4J0XW/Xwv12rEy+ZL3Pjd+cQi0o7jC/YS
         jBFJ32tqQ3VxpO2VKs5fgKrxKUOhfS8JozyjEIRrAF6QK4zFrLEJPVk0xXnfgyBqFpI6
         IJcCVU+usHdxcR3ky85nJAG5W5xnNinyN5xEa08VfmRpeCKXyEe8kneWTSqGWqOJkynS
         UbosqijLMjnRT48LLpqR0sFw5pNGL75qPE8jzA47CZLLs5tz5b/jtHRR7QwTsTyeceoY
         ssow==
X-Forwarded-Encrypted: i=1; AL+hErHVkaFqQZOJxW22z4zI2EwmsEDosvn6lR4UdnacEfoykSP8U7E/6g3VYFHW8+PymzCDpJE9DM2bS+eBbk/kkNxY@lists.infradead.org
X-Gm-Message-State: AB4q+uEcr/LWgQ6mTZjpZTaRSi24j1LaPaKfdtjv7zwos4ADUL1Irx2U
	9R5GIS6DSb5TKFW7Drn3Hu8TGzkjZJwoUHrktOoBxHBs75eYAuaYbcd/Z2xgDg==
X-Gm-Gg: AZFdTZep0jFrHCmiVh3XniFczKczcUqK0/SRg0P2l8F2vVGY3VxnvC8feeTRPP27qDZ
	wspYi+Kzk6Xv/CxNmnaOdBoeMqigS1vrIFErdKm5EaPVLh6MOvEKKMdb1S4+mSVL5i12XuRDz9f
	gPsHrKNXPQVxrTW3OHQXE3nAWs0iZQKJmMI7LJ7OChOOI0orhiDwFEbXQaqSlBQF615WjWyT8fr
	6jx9kZc/cfQUrm8IR+uyLFS9C+khjhGE3p9RZFirYs74vt7ErHpX2f8DirrrXz0EfuKo5q02rZS
	JKKr6dpJSV5Z0lIKwCa56LeA/iOEJRfxVn74fW8EUFIlNdSzMWnuis3RVDtj56KmT14S0hqb//U
	eW6rQ4BrszQBmvCiYb41l/HZH3/+o9qO6jC/GOr8IdqT23P41a5mMrYFKLvgSAylKERXzUtF067
	ps0c742bNlIbYmnum2ZFi0PoYjK5GKMy1jkyAt1h4gqZt6Yu+0wSbsC02PfWCp90OcWoudS+7In
	GcyFiy2dVMdtO/KsyMkXkQ4IjE6lNEJaiGbVJAMRWb1MV6d69709U3X09RHs2t9ep+1NnOuxGZX
	ZZeGlrH1myKwDxsFVuA4VMwGKaHHRQ7W46fhiJA3lIH2mluPHsxv0/MJ0ioxpw55DicDxEv59cm
	qwEKqKckLZiln/N2ZfVKot8fzaJ2/RGk/OuVz7TH78A/fDqV298rDg+VWJ+X0GE/Akwo59jKqz+
	V9jGMcvBCOAXwW
X-Received: by 2002:a05:6820:a182:b0:72d:4107:ca7d with SMTP id 006d021491bc7-73ac696146cmr18712112eaf.53.1798608184044;
        Tue, 29 Dec 2026 21:23:04 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866540e8e91sm31176686a34.23.2026.12.29.21.23.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:23:03 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Alain Volmat <alain.volmat@foss.st.com>,
	"Lad, Prabhakar" <prabhakar.csengg@gmail.com>,
	Sean Young <sean@mess.org>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-media@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 4/4] media: gpio-ir-recv: Disable runtime PM when the IRQ request fails
Date: Wed, 30 Dec 2026 05:22:47 +0000
Message-ID: <20261230052254.667640-10-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230052254.667640-6-oss.patchbox@gmail.com>
References: <20261230052254.667640-6-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_212305_123428_582E0D8D 
X-CRM114-Status: GOOD (  12.75  )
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

With "linux,autosuspend-period" set, gpio_ir_recv_probe() enables runtime
PM and then requests the interrupt. When this fails, it returns with
runtime PM enabled, and the next probe prints "Unbalanced
pm_runtime_enable!".

Disable it on this path.

Fixes: ff1c9223b7b8 ("media: rc: gpio-ir-recv: add QoS support for cpuidle system")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested as described in the cover letter.

 drivers/media/rc/gpio-ir-recv.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/media/rc/gpio-ir-recv.c b/drivers/media/rc/gpio-ir-recv.c
index eaa117304563..2a87fca4562e 100644
--- a/drivers/media/rc/gpio-ir-recv.c
+++ b/drivers/media/rc/gpio-ir-recv.c
@@ -120,9 +120,13 @@ static int gpio_ir_recv_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, gpio_dev);
 
-	return devm_request_irq(dev, gpio_dev->irq, gpio_ir_recv_irq,
-				IRQF_TRIGGER_FALLING | IRQF_TRIGGER_RISING,
-				"gpio-ir-recv-irq", gpio_dev);
+	rc = devm_request_irq(dev, gpio_dev->irq, gpio_ir_recv_irq,
+			      IRQF_TRIGGER_FALLING | IRQF_TRIGGER_RISING,
+			      "gpio-ir-recv-irq", gpio_dev);
+	if (rc && period)
+		pm_runtime_disable(dev);
+
+	return rc;
 }
 
 static void gpio_ir_recv_remove(struct platform_device *pdev)
-- 
2.56.1


