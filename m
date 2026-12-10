Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5838606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:28:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S9C8tso6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IuyhfULu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ERz+7d39QrWBXSIHaDb+h/HkiaxDRemKHbEpai5Bmg8=; b=S9C8tso6DFPsJC
	H8Wu3wJIagEq9WcyeCLQ7v/2P+qw/va2+C8SkoJa0osOaMN2Kw6kOK5DXF3IvtROlwu6zI3+L0ikC
	J8qT73GaoqpAYb/IOP8AhWpa+377Hxs+/Bi1AnqlOsmM1AOy3jn4vnm9+SdUVXylSZ/VV5q0/DsPn
	mNGqSib4NlGCoEyb7lv8ThYk+7ImKtBeP3iaGA128v5inRoWazL9mI3g5DzQ2DJzYQ+7EBl+jzFLV
	tQ3Pbub+wORVBuRK2kh2M7ZYBjKEZF9qH6r+jaTR3Z7Z5MkawL8FvFLm/m73st4bwXN/s8aTZThdL
	QzBKTicPb1kJqnKaWe+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg4M-0000000FjQT-2hgY;
	Thu, 10 Dec 2026 15:28:30 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg4F-0000000FjLW-2OiS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:28:28 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f037bc348dso19228955ad.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 07:28:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916502; x=1797521302; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ERz+7d39QrWBXSIHaDb+h/HkiaxDRemKHbEpai5Bmg8=;
        b=IuyhfULudKELmtmr+7TC6IFwO7vZHvxupRtThBKS7lCtOt9cUFbPx3Rstbo9dou+43
         7IeQA63cvXQGQRqPeNChcriI5+F4/B91AiNG+WAG++ci+e0qr98HPA9QTvYVPjWDV5LS
         aERA994FuYG/y1NdaMoPLqjdUbmk2MP+BHrHY9ADj+KoNc7djEK7wfg6WdmmUcZZeo53
         S+Qp8mj7Fg7j5yvUp38flLZzlp5oQ6/QHsIZZ8qf+JTLxFYTh3cG1bG47fafnUJY17XR
         n4vtdbKL2aJsWbn/Aki/dg3Bc7lqrxwSjRCstKNQrqj2V8f/BS2cRIIMcr5CcBiGmU3Z
         ZcXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916502; x=1797521302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ERz+7d39QrWBXSIHaDb+h/HkiaxDRemKHbEpai5Bmg8=;
        b=mi57H3LltjZsmR9TzqvdPY5bfJKIR3tm3j1XWuGeCtEborota5/2BjCKipL9EctRnD
         2vn3Gfg6pUyiOH5Ey3DimAGarhCh8NAh1oQ0XePizCeDmRABtxk2w0u63Y5N5u3gI7lb
         dpP/vZmj7GrHVG8SVZfME80SSEWvnV9DVUeGmeE8RM52M27oCof7HWrawRltoxQfAJNJ
         RoM1qV5Jhh76thCzozySAKSBXGselrufe0QMBYDpU9TSgQQxWQs91sFSxH5dWa/BKsG6
         YH9zkID+p2Jbb2HmCQrVZFxHquiCQJGi2iDuYQUODOz7oYIOWt+8GR0xnqrNqKh6iq5L
         DtyQ==
X-Forwarded-Encrypted: i=1; AL+hErH98KcTIXn8uXP8KZGvvuvy4PQ5FT2QFvUrM3JVCRIScbsZco3iUNBdwuGNDlrlpe8Ad0QXIr8gWpHTG8YfWceY@lists.infradead.org
X-Gm-Message-State: AB4q+uFbxzAvTsjk6OGxB8Qjt7almnGvl8eyGJ3uDVSe7W2JmbKFtMmV
	oHTpOq9GvSO34IQwqxmzFRStkvTzoE28kmtDSoADZ99ZCE4JcjUie5Si
X-Gm-Gg: AZFdTZfYA/o33H1NrSTsofQuaLnUNyanBWpfTV6TbW+8caP+ieOK4+RXEUBnf1dobGZ
	EAmADp9Oa0KRhPeGHNBZ/YqQYMRWYx/ja1jw7VIyxMeuIJvs7FPZqkur8AD0wRb69npPoE99cus
	2gxtv4Y6nZde8Pt4t8hehlVS7cEkh7kxaANiF7jBEXzW4fbtRzdDWKlX1hWVYcT7mNsUDCSOMSS
	1YpWMw2qrH8a0Wzao+cX2DUU3Qx6eFWZsbA1Chf/QhyMTwN9NrXOd/Wz0baCTT3eCnOiuUlEWUi
	ZGxNoHRC3+RziKc2qyA4vgd4Y3kkBKfO9EQH7WCrM4YsECt+NZiuKBDr8stukSUQkyawINj8spe
	ug0ubtztoCNF/WX1TEIN0A/HkC4ebb7GXp0U7Xl94VeNkG5czvYDo6Ck4uJCB83nA4aVdpGp3qX
	B9x7hN3zV/VHHNPT7yURPmD+o9UizfGDyG4Tzb3M/kXULWO2MW5pieGjlgJLDp6Bz0+ScHr5aXw
	wZwPSwPsZHGm4ZiDnSZD3oibhzBKe0iK/Sfmq7s0I9X0TDVNG/E6x8lZiCQMjsKRk1JNJ1dfS8e
	SCGtAMUN7mXCdYMJ+OXq+i0=
X-Received: by 2002:a17:903:124f:b0:2ef:da10:bea3 with SMTP id d9443c01a7336-2f42c42f497mr74539105ad.11.1796916502253;
        Thu, 10 Dec 2026 07:28:22 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:21 -0800 (PST)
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
Subject: [PATCH v4 6/9] perf: arm_pmuv3: add Phytium FTC310 and FTC664 PMU support
Date: Thu, 10 Dec 2026 23:27:28 +0800
Message-ID: <20261210152731.95070-7-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_072823_608911_9E3BE5A8 
X-CRM114-Status: GOOD (  10.20  )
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

Add PMUv3 device table entries and simple PMU init helpers for the
Phytium FTC310 and FTC664 ARMv8 cores.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 drivers/perf/arm_pmuv3.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 03359e078301f..b19dccb1a9198 100644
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


