Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F6B606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 14:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qHJJsZZ0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vY92fgvC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZqpKFRajPk09/jOZfbmydyxd4jtVhA0Lha978jo6q0c=; b=qHJJsZZ0coJus4
	Q5T1FXMszh3HC5qsgXv2RS7+Yf0a6RnowKmSpm9USyqkgu8LOm+NIEOFVPPlPVETVgm+/Lu0L7/3R
	X+QYd3BQ95hixaaQTjn/ezw7QHpxr1Vt09zn8J8iHSMqVs5FKaTbwu7Y9cpVSgtYVCahO8ckly0Cq
	RVjgHDvNjJAVZXvyQaftZUWBYZSQGyPFfbDXDcYD1LtRXhTpNbcF8SrWk38ryW2yKt8L87f1fZ69B
	xh+YTnFhW1FQ3bnlfF/f7UhoQkze0ikzM38CsiBBhiYC1fAMeos5dVv8qBA0XUFvjIE9ukNyHwOg3
	586ivgXK3RmoL9DV7k3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfI4z-00000006LMa-396w;
	Sun, 20 Dec 2026 14:40:05 +0000
Received: from mail-ua1-x92b.google.com ([2607:f8b0:4864:20::92b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfI4q-00000006LI3-0BvE
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 14:40:04 +0000
Received: by mail-ua1-x92b.google.com with SMTP id a1e0cc1a2514c-9a36a4e133eso319393241.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 06:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777595; x=1798382395; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZqpKFRajPk09/jOZfbmydyxd4jtVhA0Lha978jo6q0c=;
        b=vY92fgvCsnzr2qJ75MMnwQXRsuk54PhSHOCI5mTQPAst/JpaI5q6DP4NZpy2arkzhQ
         7k3fK/sP2lnNuw4kU2aalHK1FfHTw8LJ6hwEDZMzJ+V9Ou10L4jfld87ggiiQl61OmTJ
         icZvypHAhbQVpE2tREMgcObazxGzHQmTVVdpr8zxMAZgKzQomjlWscFukCD6i32zpPjX
         adcf1r30CFvomiXTVUSRSHDE5o2NgVZh8PEwrVI9e06sALjA/3YhcJkgN0t9dSHhTExM
         AVeWTBnjW8JI868TdPRXcZl+PANulK5SRIFiJGe/wwGLhmXPyYUW/edVjFvvFKGcLvhK
         nipg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777595; x=1798382395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZqpKFRajPk09/jOZfbmydyxd4jtVhA0Lha978jo6q0c=;
        b=eGfykQWfyg3DEDU76REv+vUcXaCbF9FgRE7baHmEVKfd6TdpNT74CEy14WwCKupANZ
         fg6FceTR4hm54Vk9euBLaJIMz6fepCRaOaTWpQkxLV8wVUl9pD2Z0rOrTmXbMaHZoxup
         ZXE7wD9UvKuT9heuTrd8rwoAVpjmspAl8WbiMD1fui/ElvJ9Ses1kJQNE9bb6axreuAo
         E3uw/J+IQhyC6rUp3XqsaOITZesYUHvckOJ7BzZKn5XE2pl/uPBAEDabnsEngPuMOpne
         WN/fhhFUFt/mSSw5SU7NWe6N2qlOhVJnFUQlxRDQqElRgcSH1fd+MNROgVQi8nVpSlpa
         CZ/A==
X-Forwarded-Encrypted: i=1; AL+hErGAZzLktUnxtJPOuZytfG6ZPIgE+q1bHO552j99rPi1hLv5MLJrMfiAG75GWu0hzC/McKXvtayF8EWgdFsGofNP@lists.infradead.org
X-Gm-Message-State: AB4q+uEP5NdD66KganxU0gSIDfwoerGJ65s1orLNND4Si91iUHxewSrY
	cz+V4bHWG8j5JTqLDMRS68vYQTT2ce3fQ3/yylGJ9CdSh5vnT68jtDTV
X-Gm-Gg: AZFdTZeZM72IrrUaESKGdIjJkU5A7rRUw9+BwyPGGZAG0yQQHp6Pvb82wY8n21BDZJV
	0u8WpP8csZ0mNl0CFgGzbhs3k+ew/SLhsUgbRfW4EYjbCHTYAi/nC+sUnwTBGqirvc7U+R1aZ7K
	VdsEHEPPTLUUQbam3d1EgkYrmeeaUghUbynXRrrBWbCHcpLareWCp+633AI8UPB1DZCtYuVu0m6
	Vogt5DISH0ShF0a+i0zCEluWgdLxQUMYEX59qu6ffHwjlJiHCRqNtVlA5vUEJzqAWSUXPOHjKKz
	E4+Wa8K4K2aAq2r2qMWaI8f237/40Mgku5cF1gY1OuN9/keN7siHCyZ1BDmIfu/YzeMIzH7KLt1
	SxNgqkv7PULbeT1J+Yc1wKnWfSrpQgTtI6wzE0FdspYQQUls+i/ZsVpLZr3jUAGc7kz1/zyX/uq
	gQ11GFkJ+fDZKKuQpyPAPyU2ytU9IgHz6Fd3vkFWF654SYK4q38cF+YIHg8YpMf6v17OaZEq2Ym
	EVHmJLPOhQykr6TpBWtiQ9yrx1zRywKl9LtVCbTGAD1zP7Xt0a9WbdbdDKcqBjzKw9nQ1Z9+im7
	2WX9Uhhw+LKqXo0peCLvlN7v4GcfjYk4X51euWac8YSBwCEBtiVeFd1pJzGCBofRP/YxGr/pqyt
	5hvwB+4v26FtaNqBKHx2bXK9GLy6AZWjPOP+ShobH1dpqlBMhOxwUPQ2CQZDdHKuY4lnrnPLA2t
	7AAXnp48VGM+ks1vN6zTSx/ryhi3r25/F1pKNNVgtCJBE=
X-Received: by 2002:a05:6122:d0f:b0:5f0:5036:2fe3 with SMTP id 71dfb90a1353d-5f1d886d813mr1686858e0c.1.1797777594742;
        Sun, 20 Dec 2026 06:39:54 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50f86sm1095160e0c.1.2026.12.20.06.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:39:54 -0800 (PST)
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
Subject: [PATCH 3/6] ARM: imx: anatop: bail out if of_iomap() fails
Date: Sun, 20 Dec 2026 14:39:23 +0000
Message-ID: <20261220143926.15706-4-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220143926.15706-1-davemadmaxxx@gmail.com>
References: <20261220143926.15706-1-davemadmaxxx@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_063956_096617_02CA4C0A 
X-CRM114-Status: GOOD (  13.01  )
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

In imx_init_revision_from_anatop(), if either of_iomap() call for
anatop_base or src_base fails and returns NULL, WARN_ON() only logs a
warning and execution continues directly into readl_relaxed(), causing
a NULL pointer dereference.

Release the device node reference and return early if anatop_base fails
to map, and skip reading SRC_SBMR2 if src_base fails to map.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-imx/anatop.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/arch/arm/mach-imx/anatop.c b/arch/arm/mach-imx/anatop.c
index 7bb47eb3f..dc162f7e6 100644
--- a/arch/arm/mach-imx/anatop.c
+++ b/arch/arm/mach-imx/anatop.c
@@ -102,7 +102,10 @@ void __init imx_init_revision_from_anatop(void)
 
 	np = of_find_compatible_node(NULL, NULL, "fsl,imx6q-anatop");
 	anatop_base = of_iomap(np, 0);
-	WARN_ON(!anatop_base);
+	if (WARN_ON(!anatop_base)) {
+		of_node_put(np);
+		return;
+	}
 	if (of_device_is_compatible(np, "fsl,imx6sl-anatop"))
 		offset = ANADIG_DIGPROG_IMX6SL;
 	if (of_device_is_compatible(np, "fsl,imx7d-anatop"))
@@ -138,14 +141,15 @@ void __init imx_init_revision_from_anatop(void)
 						     "fsl,imx6ul-src");
 			src_base = of_iomap(src_np, 0);
 			of_node_put(src_np);
-			WARN_ON(!src_base);
-			sbmr2 = readl_relaxed(src_base + SRC_SBMR2);
-			iounmap(src_base);
-
-			/* src_sbmr2 bit 6 is to identify if it is i.MX6ULZ */
-			if (sbmr2 & (1 << 6)) {
-				digprog &= ~(0xff << 16);
-				digprog |= (MXC_CPU_IMX6ULZ << 16);
+			if (!WARN_ON(!src_base)) {
+				sbmr2 = readl_relaxed(src_base + SRC_SBMR2);
+				iounmap(src_base);
+
+				/* src_sbmr2 bit 6 is to identify if it is i.MX6ULZ */
+				if (sbmr2 & (1 << 6)) {
+					digprog &= ~(0xff << 16);
+					digprog |= (MXC_CPU_IMX6ULZ << 16);
+				}
 			}
 		}
 	}
-- 
2.43.0


