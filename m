Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39232606A336
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 15:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MUqODssn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WodlhgFA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=j9FDw6L9onqRgVoAGwAYkPrWknYEw5n34E4h3jhT08c=; b=MUqODssndLfROP
	w/wa+salngduk4jl0/jBxVOpp1Bpl16gau3O3iWIO6Lz7g/Fu7VvruS6Wmr8YKOzLN/vRKXLmpQ12
	hwEr83dL8j8fadIZn5UdIeOSAhk1dmc92Qn2L+6M17FMQmxJP4uFIr8qJfAGsxLnN3ETlOZCq+aBD
	5Ov2PRXw4cZ6pZISgjjgFKLuqNo8arxLukkgltq0IcF/9dX5Qa9RNr951z63lN5e64bnat9MfzAB+
	P+G/TTezXEW+5VnIXmVNKSwrNl0KK0HHZRs7qDZ108s0UlzGq+cS74gPng24Y6U1FH1ykFMlymsxR
	fgxaWBJfOKV91kd++PLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIRU-00000006PKA-0a9i;
	Sun, 20 Dec 2026 15:03:20 +0000
Received: from mail-vk1-xa36.google.com ([2607:f8b0:4864:20::a36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIRN-00000006PH9-0rUC
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 15:03:14 +0000
Received: by mail-vk1-xa36.google.com with SMTP id 71dfb90a1353d-5f0390b0faeso2122953e0c.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 07:03:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778992; x=1798383792; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j9FDw6L9onqRgVoAGwAYkPrWknYEw5n34E4h3jhT08c=;
        b=WodlhgFAVpE94n/eRKWroEdUSmz/H3a8V0CSVeHXoo7ehA9dNlqNiFmjtb++oHAD+m
         bDFANKqveLcJCz3pT9zQNnRV9enFySJP0eO1XTS8gDigGFY27QdqnZZibBTCm5O2ICJK
         jpFqmSqL8qQaTuAnF5G52UI2Go31N+XdR+NHofhsrmdwh1iXEuWe56TyPLlMQOhuVJpJ
         Rp2PlSWiilCQob2ax0t7pLE1qvdaYL2xEuFgkamUuWkF9aY467nHx37RIqCfJFzyzu7T
         ILOy+DiFr8acZRkDHZYpzjI/r5RaZZbmp4kJ6DtvGIocgIp842NfbH7gHEpvo2AHtMju
         djCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778992; x=1798383792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j9FDw6L9onqRgVoAGwAYkPrWknYEw5n34E4h3jhT08c=;
        b=bSg9JABJ4KKMSaLvr6TR4kdrpvQLDd6C93QME/YAwoQpHSepT29RQP3TBxDtL3vOi7
         F8tPMQpZWi4dX/buC67fnxaHDe/UskhtzOKfoqBolIIX9aAhkHv+xqzbUjy3CSjk2spU
         thLrLo/5MTcsiMh4E5GmQhD7QBnumYIh6Y8SvSOIm9pPVLvgtu0i+0Y3hOwBL3zoaLMJ
         uL79Zly6xwlgkeUKa/KK5Jed3bs+SmTHG7/rontUUg+bm8TsjuS4MBYqe5skp8AAiv9W
         cBYt37mNlNisgQ6+Ix8vMesLeL/arLDS32h96e+y0wvwT9YpcY3yvWjEAT8PFX16LWMf
         dlaA==
X-Forwarded-Encrypted: i=1; AL+hErGy2h5508q+YEotH9uYrgwJ0R1JVB5zkKZdASn43Qhk99Lx6XJN3OeMdcc2VZ1j31O670Uv7nxjPaLjesIXHaQr@lists.infradead.org
X-Gm-Message-State: AB4q+uHKlBU6fF6tJiACrXM6KjNhPJZRnBDO3u2CiRn4LSnTtmdmWA0K
	574GW8ke9nYlWJaiCj4+zxkHDutGN1vW9ORoE9lsEBzqml0BcBGN07/1
X-Gm-Gg: AZFdTZePo6rM9M4Y7DEY0XDVQpfzL2LD64PJKKeDtviF20mG2URNRBY4M5itveMyQvX
	Bpvk/Yo1KKH9fHchSG1jfc18CIRfySAWpwAEeZadmWUtVSpz0PTGWVXl4DTkgciMls1S0392o36
	1P5fNkp3s9vwjGEWsMIU82kVvu3mnN4JgNsFpZFOmL8jlnpRT7d++gow3UQfiuHZCBP+5sJpRIZ
	4dW74VWkBGz0ICBdUR+T5TnG7JHO35OW5qx8mVDiMBN9l71/m1h2aylDBeh3R2YvX1SRF1clQV6
	t/ROinKi/I0rH/KrdCte2mEvm2eA3Hpfuqs3j/P5M6Ib5dqjS4qt6AVXh+JA2ALYpLIZBoz3XrR
	2AXSPGcMqJgBwqcwkZ3F7Y6n+w5WypF2C6REI+AgMgCfcCje54vxeFUmTr7iJ3AMu3HkzEIG88+
	GePM+SoXJk/g3FAzAj+YGfEPBbKVuEVhtMc9oLdR9CBp5z54Sx7DsYO2G2oqDKFS7eyMvhGBqpt
	adSG6LftVB8Jd9Y+CxPgQOpzqJxw+s2+ZjmP8v00V79v1jCq2SSi73DvWN3U4aTFQt0igInfz5M
	olEd+NMXVONDW4QsFC6zU+tIqJ7Y031JSaPBVVkg6CVX3CRTrZT6IK/vAiu2rIGsvGinUjV8qD3
	hsMCyalqRVJ15WwPnrVjWfTzZDYW3SkQG8Keb91+bqWjGbizWHO6boblZA4jl0glybbcXMMiygR
	SfYTikhruoTxSe8e3Ix6w7cg==
X-Received: by 2002:a05:6122:e250:b0:5f0:4697:f503 with SMTP id 71dfb90a1353d-5f1d8991160mr1444757e0c.19.1797778991872;
        Sun, 20 Dec 2026 07:03:11 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a36b2a17c2sm455766241.1.2026.12.20.07.03.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:03:11 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de
Cc: linux@armlinux.org.uk,
	kernel@pengutronix.de,
	festevam@gmail.com,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2 3/6] ARM: imx: anatop: bail out if of_iomap() fails
Date: Sun, 20 Dec 2026 15:01:07 +0000
Message-ID: <20261220150110.17055-4-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220150110.17055-1-davemadmaxxx@gmail.com>
References: <20261220150110.17055-1-davemadmaxxx@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_070313_392241_F9767813 
X-CRM114-Status: GOOD (  12.59  )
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

Fixes: 7006ba24c263 ("ARM: imx: do not use regmap_read for ANADIG_DIGPROG")
Fixes: c90dec00cc84 ("ARM: imx: add i.mx6ulz msl support")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
v2:
- Add Fixes: tags.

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

