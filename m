Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67CA5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 14:40:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bYtHRAqt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HtlTdcRs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dwxFcKlXysn8qmVFi8ZKMeIn0r8adpdctuAeO8aKdjM=; b=bYtHRAqtZHmuLD
	lqK4GNRM4QEHIU4TnswBrnjWBfsXnlJaKN+yNX8kbPnoZyV1QdM0GKLBIKccGRNz/oT0lkIXmJNlh
	W6HvMNm4U7zx2ioxzFuf3D18kGFWglwXRY39v6Lfh/aty9ZIluSawButMqolO4UjK2pEEHZvibotz
	cr4HhyywXT4oSuCtaFQyTYqhTDMSyx/rIcU9LhEE0R08fRdmqdFgpKGq+7UbWMPkPgFn6nDjINDUm
	8s0YWrJtDB8PY3eZzkxxdWjMa8eTxQMVp2GCSdTz2nKf0O+BCswcji8SPt+RwVrfpSRnvwkaH44bU
	Nfiur+sbmXU6MJFKZBMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfI5K-00000006LXe-0Gwu;
	Sun, 20 Dec 2026 14:40:26 +0000
Received: from mail-vk1-xa32.google.com ([2607:f8b0:4864:20::a32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfI4y-00000006LL4-3qs6
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 14:40:06 +0000
Received: by mail-vk1-xa32.google.com with SMTP id 71dfb90a1353d-5ea969fafeeso1109799e0c.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 06:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777603; x=1798382403; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dwxFcKlXysn8qmVFi8ZKMeIn0r8adpdctuAeO8aKdjM=;
        b=HtlTdcRsRwFE1bZSU0O683mKK3PHtAHUUQJShkqj4jeBHBjQM17CiddG2vUcl2J78V
         fYp71N2tVZlQgMm18MgdJMnevC85RO+1dUiHTyH1OtAbc6KBHeqjfdukRj3daU2hm8Qs
         AMR6Z8+rNmNcSSkwsL/1wVdE0KxByavcH7hXIILkfDEWoT4M8wjgm5GtXYtm91Qe8Jr2
         qff/dw3iKDOcMA3E0IAi3pF0eHKrAPpgWbg/lEz6vbdU2IGYgkN/5iIeIhaLLTBRlwuM
         lUFA/On6OQUUqtEJD5/jm+Ps0zqNPahD8syynp2mvm704gBHrdgn5RKzkm6x5QzFuEq1
         hPvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777603; x=1798382403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dwxFcKlXysn8qmVFi8ZKMeIn0r8adpdctuAeO8aKdjM=;
        b=QGwsNz6tX6JOTzMkoGReEvjidN/PJENKkr7OJE1ZPpIP+0s6xBoi2FAG8umxwpSSZa
         JFZBAmu21PV9Yhm9puiDNzWfN9ATZnMMbCx79ClRmO7Gl3Cj2CnWQyca4A26QoX0uaEZ
         Heas2GmR8m7c6DMYUXz8W0pbY8V2OdUAdzG/auJfFnIA1cj9/qsOaKenHP67NYdyfjQC
         l5Rb9RzSRxv2+zCA46FgSv5bZRqur1WU7XAYmnc+p+R9PH51/hxrusfQdtjaX2W02QPT
         eFb0l+EhlbWEz01Km1RGH9ybpZ1lEWOaSpg5Ad7Rn7loesAfOe6NJLb+4pkiqcRSyE/I
         VpdQ==
X-Forwarded-Encrypted: i=1; AL+hErGSzSkBLMFRZoO9kiNqeKQyMhhNUdkAOjn/VTyMu00Pby6Owfv0UfcsDytBsKqOBWmkgP2+9cOj4IRa8Ioj+SE/@lists.infradead.org
X-Gm-Message-State: AB4q+uEk/wR5xSTUTKgeb/UpiotthE0mo+au3B+yiZTbh9fHfqanq/0O
	s4pyM6245XvNFjdFmzSu5E9bPQWH3Q8R/pVzgXMldCQkRd0HSMT3v5KT
X-Gm-Gg: AZFdTZdaxRb7RCDwDL2SBwwCrB8O26XQ1x1V3XO7uqMn9oLDkEV+lo6GwdHqQGJX4XV
	MEJhgf/cCyzyGVjK6anM48dpNVuGjHDobU7lGcjd+H51NBnP9ChWVMof+L3nVb8qEiiHuHlYEhD
	oEiUPMkXqRMXPzWnMVmK+Tp7hHyzbvFZeDYevyi1UXE+IJfTB7k6R2B1z2qY0l9shnpFd1YRqtx
	1Y0jwYnbXTWRsNP/u7yKx+LGRjUhWHuyQJcz1Cld5yX731ZtwaKA7js408cI3wZmJfrj8MAnEp7
	DXaMDKaJWXLhPfoi4BICiEypaAvHYrBZmAwXzTztViwFiDBjte3v4K8sl+KAqDZQoakvps06MuX
	hM+DsGa4pARKIZ8WOZkiJKK+EksxcresRmO0IHFMMVEzci/HG9EVOqwBhv4XbK5Ik6mjPvQpFea
	ZcyG9A11hdndjpMuC51bX4O6TUgeD4dOA8LH3KNkkmsJbwS2bLEKrUMH6sXGpaMnRxzF57W/ae2
	fAytnpthLwP5xzi6VrgZ4uXGv3/7m/eaGM0EpBOcWW3aQdF3KRGIi+nMqdEgp1SuIGaOr42fysn
	y8YiMourHe2B1brUU70q4p/yj3JEEaHyRTue7UhHyZkZd+HNXS+xuP0SlhKzhT9K/UjIF4mUhBq
	adTrWgwRr1/39f53TL7bdTrEL9JSidr2IJoWdPbbZIUIv8cBKJlaMhoT4P8sROatIDu+J2XGpfA
	VBBL1lWyRaJAhM3OrrLyRY/w==
X-Received: by 2002:a05:6122:1d9f:b0:5f1:cff0:7f94 with SMTP id 71dfb90a1353d-5f1d8943d04mr1126601e0c.10.1797777603496;
        Sun, 20 Dec 2026 06:40:03 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50f86sm1095160e0c.1.2026.12.20.06.40.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:40:03 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Russell King <linux@armlinux.org.uk>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH 6/6] ARM: imx: tzic: return -ENOMEM if of_iomap() fails
Date: Sun, 20 Dec 2026 14:39:26 +0000
Message-ID: <20261220143926.15706-7-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220143926.15706-1-davemadmaxxx@gmail.com>
References: <20261220143926.15706-1-davemadmaxxx@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_064004_970260_D7AD6928 
X-CRM114-Status: GOOD (  11.54  )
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

In tzic_init_dt(), if of_iomap() fails and returns NULL,
WARN_ON(!tzic_base) only logs a warning and execution continues directly
into imx_readl(tzic_base + TZIC_INTCNTL), causing a NULL pointer
dereference.

Return -ENOMEM if of_iomap() fails.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-imx/tzic.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-imx/tzic.c b/arch/arm/mach-imx/tzic.c
index 50a5668e6..36516c3dc 100644
--- a/arch/arm/mach-imx/tzic.c
+++ b/arch/arm/mach-imx/tzic.c
@@ -152,7 +152,8 @@ static int __init tzic_init_dt(struct device_node *np, struct device_node *p)
 	int i;
 
 	tzic_base = of_iomap(np, 0);
-	WARN_ON(!tzic_base);
+	if (WARN_ON(!tzic_base))
+		return -ENOMEM;
 
 	/* put the TZIC into the reset value with
 	 * all interrupts disabled
-- 
2.43.0


