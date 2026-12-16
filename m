Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81393606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 17:10:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VgMwBgtW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBREDrJh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WY9aYcXOrZHZ4clX6RR9sICYnuwv8vwX/dN8KwASSDs=; b=VgMwBgtWPNl/YVoN0bVkmuJzBM
	XqCDtClwI0sMML+Ol3Kc7R408V8L4ThkYyq8qsMkjbQQ+9kuHVDe0aLOasp8utGliW8NnykrRO/Fn
	ihkwIHpVvhvo0ZphUA8byvkFeK1sMrgA6FSgWYWo8NSxrDcgyFDfkfe6zGKDIsjZZyjnvt+z4+fJV
	sK2wBv1D4BGLOOQg3b9CXj/UzdnDbcOdV8O3m/lT3BGzZMTjLhVsDSRxFeFlFAjAgGsEFsC96FDbl
	FdryHUCmnQ4GOO968BMRJtxM2rvyxG+c0waq1zLlbj2bg4eIJDsBSUCJHSrqMhGzzFjPP/LrMZxpo
	s+8iMtkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsWN-0000000EaW7-1xod;
	Wed, 16 Dec 2026 17:10:31 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsWK-0000000EaUT-3OSX
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 17:10:30 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-389abda70cbso3579021eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 09:10:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797441027; x=1798045827; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WY9aYcXOrZHZ4clX6RR9sICYnuwv8vwX/dN8KwASSDs=;
        b=nBREDrJhq0ZHE2LlhlKhPJjS5pRfCQUMhCiCpz31WrKS17+78kJ/r5qx0VLklcLw59
         ZyDHihVbUWgo+zuoCnCApoYKFjgXtp3EtT4tbbOeuFkQxUkA7Zft1kspng/XmLXg2eyY
         qSbV9n86XZkr8skiW6+iT+lMRtYgTHhh5pn15oxx0wPIWxw4APjeXO3l0+TT9lvahBhO
         lGQcQ5JL//TI7qd1f0V4CxpcN7T0TiOu8Sc5L7tEWxk/vH8vW2VYK5Va9MxxxTtt5B8V
         T84Bsqxe9Wd3IdCBhydeXANYFz7luGmi6QnW7wH4uRJs6X9s+ODil+cXb1J0I7vU0xdJ
         JO/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441027; x=1798045827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WY9aYcXOrZHZ4clX6RR9sICYnuwv8vwX/dN8KwASSDs=;
        b=mLgZkCN7mSEzKXeubKdXy/VIBJyefr0jcMF3cMZ2QK147BKmdP/T/4wGpMcuvDX1aJ
         byoAcwctuaI1epWmjF2yTUvOtn1PcoPTSUifOAAseF1JElKUt/eIzubGcuCflRa2up3t
         23IpQZygsJQr4sRDcWBhkO4kR1iEnXqCA6Org+5db6rDuReEiL+hMJMeB4R2pEqe2+33
         rYDE4DiPCtpLumOXLWu0RgPopiRjLKlwQ6BUgo0O0GnctbraiYt8BIzFbzAGTsHXudUR
         xBqWckF3d0tWDIVuJUmvDa8FbUtI5b7hVaJLUO0x+wCa2hg+ffhchTpk8BKpAknbh7uh
         iMtQ==
X-Forwarded-Encrypted: i=1; AL+hErHukfo4RcLDqe8ohXbrBS7HV8lWLHr3TEgs5V8hepykuQhZrOxCE5/61hdfXnWG+Ee8b4dNwo57ykomaA1/InBK@lists.infradead.org
X-Gm-Message-State: AB4q+uFNyT4gUAlCRFIwJtCBFuujw8f8Ju6iQpoBd27sJUL0PqOgxI3C
	elYXJRp4brMyryZfSeKt5RbgFv8gCeLqv8CMNc/LujMA0djATohEFZU=
X-Gm-Gg: AZFdTZd+grjOSPki6Yj/zW6j4gR9wrLqx8B/FKS/QtwOWznefSFDAZSGHGk6YVwIrCJ
	ORANprNiWmWQKDYJ0n1F5vx31+Fnjiuxi/1n02+PiLzezETEK7eidc90X95tJmaZThR0TQUznhS
	miGUXOMN1f7+qyiulTsSqQNumZUEaG+3G+7M99p8lAuO2sgD8UKDxiENmFQuckITMPpG8ELlY7p
	+etaaXcgTDJHygLjSvdWrmWQ07NE31Q6qK48SbSr4PT/wiQasYFsaBOFPuAXTHbDBapbQJWTxmh
	EaSEcY/U8JGpK7Q66Pk9p7CFFr62ONvnvmQgYq7yBEiU3pXLpJoJASamQCO2gRfZSnKeyFgo6I1
	Ri/0/PpkwyC8Y0tXvi+RMM+sfE4WH+fJS3CB3VY6szfVVVqfdiluW2urJHNrAWYvfz2CFDiSW85
	Pk4A8k04hLZQAOgk3O3ZlgeRZRLkcYlz2puC/VRtFDEOPBLNwlLLiTKvr0WcEq3MpP0aoYmU2nd
	VSMW3kBd3j+O7TJfHoEMoqScgwviLOj8m7WPWBCSLkrgfwLnPtParFmRqzh+SOWmeXQDFgluyCb
	Ey71kJBdY2rPozlJ1m1IQLWwM1xdKZBlPc6vkH+lpTgbbIi1il3DljKPy9LU8Hd87/kN/EEwH1s
	xLcPcUiQM8RNXLdkqq2GREa0b8o4eFvfiLII=
X-Received: by 2002:a05:7301:9c84:b0:387:2e08:8085 with SMTP id 5a478bee46e88-38a54356fccmr4323911eec.31.1797441027145;
        Wed, 16 Dec 2026 09:10:27 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a66bd1sm13703597eec.26.2026.12.16.09.10.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 09:10:26 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Nishanth Menon <nm@ti.com>,
	Santosh Shilimkar <ssantosh@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] soc: ti: pm33xx: Fix nvmem reference leak on every suspend
Date: Thu, 17 Dec 2026 01:10:20 +0800
Message-ID: <rc-300c-20261202-vc-291-a46a1ec08f4f@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_091028_944014_1823140F 
X-CRM114-Status: GOOD (  16.69  )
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

am33xx_pm_end() calls devm_nvmem_device_get() on the RTC class device
(&omap_rtc->dev) on every suspend attempt, am33xx_pm_begin() does the
same for suspend-to-RAM with off-mode enabled, and am33xx_pm_rtc_setup()
does it once per probe. Each call takes a reference on the nvmem device
and on the rtc-omap module and adds a devres entry to the RTC device,
which pm33xx does not own, and nothing in pm33xx puts them. They are
only dropped when the RTC device is deleted, so every system suspend,
which root or a user allowed to suspend can repeat, adds one more set
until rtc-omap is unbound.

Use nvmem_device_get() instead and put the nvmem device after the last
access to the scratch registers in each function. A failed lookup takes
no reference, so the error paths are unchanged.

Fixes: 5a99ae0092fe ("soc: ti: pm33xx: AM437X: Add rtc_only with ddr in self-refresh support")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm (omap2plus_defconfig), GCC 14.2, W=1, CONFIG_SOC_AM33XX=y CONFIG_AMX3_PM=m (object only, no new warnings).
Not runtime-tested.
Trigger: every system suspend (echo mem > /sys/power/state, rtcwake) on an AM335x/AM437x board where pm33xx has probed with the on-chip RTC; root, or a local user allowed to suspend through logind, controls it.
Found by our LLM-integrated static analysis tool under development.

 drivers/soc/ti/pm33xx.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/soc/ti/pm33xx.c b/drivers/soc/ti/pm33xx.c
index 82979122417d..fa5cf828a091 100644
--- a/drivers/soc/ti/pm33xx.c
+++ b/drivers/soc/ti/pm33xx.c
@@ -276,11 +276,12 @@ static int am33xx_pm_begin(suspend_state_t state)
 	struct nvmem_device *nvmem;
 
 	if (state == PM_SUSPEND_MEM && pm_ops->check_off_mode_enable()) {
-		nvmem = devm_nvmem_device_get(&omap_rtc->dev,
-					      "omap_rtc_scratch0");
-		if (!IS_ERR(nvmem))
+		nvmem = nvmem_device_get(&omap_rtc->dev, "omap_rtc_scratch0");
+		if (!IS_ERR(nvmem)) {
 			nvmem_device_write(nvmem, RTC_SCRATCH_MAGIC_REG * 4, 4,
 					   (void *)&rtc_magic_val);
+			nvmem_device_put(nvmem);
+		}
 		rtc_only_idle = 1;
 	} else {
 		rtc_only_idle = 0;
@@ -305,7 +306,7 @@ static void am33xx_pm_end(void)
 	u32 val = 0;
 	struct nvmem_device *nvmem;
 
-	nvmem = devm_nvmem_device_get(&omap_rtc->dev, "omap_rtc_scratch0");
+	nvmem = nvmem_device_get(&omap_rtc->dev, "omap_rtc_scratch0");
 	if (IS_ERR(nvmem))
 		return;
 
@@ -328,6 +329,7 @@ static void am33xx_pm_end(void)
 				   (void *)&val);
 	}
 
+	nvmem_device_put(nvmem);
 	rtc_only_idle = 0;
 
 	pm_ops->finish_suspend();
@@ -452,8 +454,7 @@ static int am33xx_pm_rtc_setup(void)
 			goto err_iounmap;
 		}
 
-		nvmem = devm_nvmem_device_get(&omap_rtc->dev,
-					      "omap_rtc_scratch0");
+		nvmem = nvmem_device_get(&omap_rtc->dev, "omap_rtc_scratch0");
 		if (!IS_ERR(nvmem)) {
 			nvmem_device_read(nvmem, RTC_SCRATCH_MAGIC_REG * 4,
 					  4, (void *)&rtc_magic_val);
@@ -465,6 +466,7 @@ static int am33xx_pm_rtc_setup(void)
 			val = pm_sram->resume_address;
 			nvmem_device_write(nvmem, RTC_SCRATCH_RESUME_REG * 4,
 					   4, (void *)&val);
+			nvmem_device_put(nvmem);
 		}
 	} else {
 		pr_warn("PM: no-rtc available, rtc-only mode disabled.\n");

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8

