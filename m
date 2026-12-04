Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDE06606A337
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 01:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=itlHYXtz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yukkyJLr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Tjs4UQc28aQdd/3nDX6PAOVjHjKG632N6rYcbrVC+X4=; b=itlHYXtzunXMfA
	UMvjMlW1dKuhUnOv7yW0+fxQcsyYxxz5eweyCfy+Gtl/0rKdsMNHOc/+ZKr0c14l6qBkx3vWqPDX3
	w6hDDG4tl3vW1atwLyNZ9tYu7t3MgMVvHERht7qZxHjmnLxFbfdAujiPxhPjrGWSFUHwW9g1O+5Ou
	G/WiznlvfHsEMCTi4CmXCj0m0AECP08Qkuz/66cQlNADQGMYDn4pR/uka2+XMeAuzHywVRfqn+pYA
	iS0b00XEj1QLQeWKRwDpEzKfXR/HiW+4J9uQel1QrwDatKw1pDC7po4Scte+j0RV+gyqg3qVVzMji
	4lrcV/1KAb7rk8uCLp5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHeg-0000000GIKZ-48AD;
	Fri, 04 Dec 2026 01:00:06 +0000
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHee-0000000GIIR-1R49
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 01:00:05 +0000
Received: by mail-pg1-x531.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so231422a12.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 17:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346003; x=1796950803; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tjs4UQc28aQdd/3nDX6PAOVjHjKG632N6rYcbrVC+X4=;
        b=yukkyJLrBnNseYfHxqYL1mFJMeqsKDGrYJmwrz+iHhnoBuRHr+5U/BLOMtGC7pgTGn
         5ncl7tZqHmeOPkRJFsY3ivn0obPIUGDh1v8KWHMJXmeyNzQYRezm9Z+axAWohocr2eg/
         fGF5QyoELlM1viuLJe7OhjXWzq7z4ZbVr5ulpxcXRGSbDLVfPEUbLf5V/t+9CGB41iCe
         Y0ysUF4fF37goln1oGRd8bUDIHlXUILodYFIPHVOQlQ5SoZfUeHX0J9YfSFaONF+VRkP
         Ud3+IoHCc3x1eOlCCSwh8UuXXMuG08YVoB7HlIcq0+rkO/nhoFybwbiWzaKgFdYnY/ra
         z8ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346003; x=1796950803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tjs4UQc28aQdd/3nDX6PAOVjHjKG632N6rYcbrVC+X4=;
        b=vQFCPxYXhri+xHn17bLnfmfeYbfUiRGnmRCIxeGt5Da/Nviw/wzLQSTY0GiaQ7ZqWk
         6JHjh8PU+MGZycg+9gUY+64PkJktnMVTFgN+35tCjbHf4TprnxHPlsOH8TuwErPkV5xT
         JcOoEv/9My3RFiqv6tSXAYQXRm4LQZSXR1khCWgHr5b0roYjuZSQkCf/CoMjn5kgqPkH
         oPmwgYmvTIXSKVkf7Sya/rBmpYTCPcnubiFeRH8UMwCArEor4DIdEoX1KaMooBuYjvnX
         FqxIpAru9rqixof1TeD5ITvyvh0KqVZoMgrZ49loUeWawq/MS8djRtroSV/6iDynNU0t
         WJsA==
X-Forwarded-Encrypted: i=1; AL+hErGYtyNUVa3rReqilVRtB5jsgNP7wtoiTIHm1CwbzPOBY8Ji2aedmFzzPnfXmEX4maUnjevosw31qpWxt2EEok4Q@lists.infradead.org
X-Gm-Message-State: APuU4Z+SdtH8g4GFRektKlJRSs7Zx9TNGsDZOD8JaZR0289HumP1Q5Ol
	g9AjBwPM+Jn1oKB0mI90HhMTwyONI/79whnKuIrTC02X7QD8CNw+TwC8
X-Gm-Gg: AZFdTZeH1n+xhzMrqznlucMmECLgMNihAO/NkKhPI7w0K6Qj868umEc2swpz+sNbzea
	4623XgE/lNAvW9CVI+8VwlAR8ERwsRahpN+egA6XblDYM0zWrCHsjKN/z7+0mYQ6JPg668lQ7/Y
	eZ2XbV3V6thxh3NO5Ky+TAT2qkvLQNnlEeFn8hIuOzjn8AxDSmFtgEI0X2CTZh+ItmxHmamsiO+
	ztksSKQ39W1nJKyqvHnJV0cQwD5CRl67iZiE0tDP6/Dac1d6fvoGbn/nfcxJ7qwtgWBOlcO+5w8
	QigV98YnzLawhmrMoRQ9L5Zd6KWWrBn3BRYUUcdUtj1F2UAUCFQAU67m8liupBMXjdlR8gOqs6D
	/zrI5O4CG+j1ZO9P0Q91KwdiuI/d1fJQZMaljc+CBJm9z+MpJT8/wlsn/VQPbhb0Sx/x6blWcjF
	HwbkorWbnSOjCxT6m7vVzPela2qQztwZmCr0WDp9NubgBudOQS11lbFGniAigfJF5Z6HXrVRhap
	iVzK2eR4rB8o36bsnwoghlM9N0KTIsScWJhKKvIIUMtLbrB6ReqZ1Xal0NZ49BC/jZso+3RdnKU
	btHddz3xiBon1cWYBvlwkOIkUjpbf9uatJqWkg==
X-Received: by 2002:a17:902:f549:b0:2e8:9820:80cf with SMTP id d9443c01a7336-2f1ba22372bmr2668695ad.58.1796346003399;
        Thu, 03 Dec 2026 17:00:03 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:00:03 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v3 6/9] perf: arm_pmuv3: add Phytium FTC310 and FTC664 PMU support
Date: Fri,  4 Dec 2026 08:59:02 +0800
Message-ID: <20261204005905.29740-7-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_170004_388918_D9265F63 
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add PMUv3 device table entries and simple PMU init helpers for the
Phytium FTC310 and FTC664 ARMv8 cores.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 drivers/perf/arm_pmuv3.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 03359e0783..b19dccb1a9 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -1559,6 +1559,9 @@ PMUV3_INIT_SIMPLE(armv8_rainier)
 PMUV3_INIT_SIMPLE(armv8_nvidia_carmel)
 PMUV3_INIT_SIMPLE(armv8_nvidia_denver)
 
+PMUV3_INIT_SIMPLE(armv8_phytium_ftc310)
+PMUV3_INIT_SIMPLE(armv8_phytium_ftc664)
+
 PMUV3_INIT_SIMPLE(armv8_samsung_mongoose)
 
 PMUV3_INIT_MAP_EVENT(armv8_cortex_a35, armv8_a53_map_event)
@@ -1614,6 +1617,8 @@ static const struct of_device_id armv8_pmu_of_device_ids[] = {
 	{.compatible = "brcm,vulcan-pmu",	.data = armv8_brcm_vulcan_pmu_init},
 	{.compatible = "nvidia,carmel-pmu",	.data = armv8_nvidia_carmel_pmu_init},
 	{.compatible = "nvidia,denver-pmu",	.data = armv8_nvidia_denver_pmu_init},
+	{.compatible = "phytium,ftc310-pmu",	.data = armv8_phytium_ftc310_pmu_init},
+	{.compatible = "phytium,ftc664-pmu",	.data = armv8_phytium_ftc664_pmu_init},
 	{.compatible = "samsung,mongoose-pmu",	.data = armv8_samsung_mongoose_pmu_init},
 	{},
 };
-- 
2.47.3


