Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5563606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 14:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PRY2UVyG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cRy407xa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=i3YbjqpOi5mL7VzKiouQvy/0YrXNuOMN1wZii/buccQ=; b=PRY2UVyGgy26Ce
	hLQyvcRZyZKvPTEzQdJlGguOp5q31tI+yyOJAXQ7Bz09YBKq9zHfnk1XJ6StUDaiTpoaDwcq386SM
	01XIr7RCnkeqq+z1vGBPnTk+DZhvknTOre+9a+IHXkbWz9UvP/IXJSRRTQoIBB90lJejklDfxv6hU
	VUyV/GBpL1Rs2WIzCw6YZJZIiaV7SX6Eh0uZ9bihnVJZjlLF/RpuylV3dHoJ2rnuaRYjVeCijDEW8
	n4rzGkPn9m7jmnxYdSGjCXcvDH02XBsVROFvUEvOE/O7qv19A/HU+PVVtxiN8e8Vb0STBVgMXFHZN
	AdSDhh7xs/7BRywFR/hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfI4z-00000006LMA-29LF;
	Sun, 20 Dec 2026 14:40:05 +0000
Received: from mail-vk1-xa29.google.com ([2607:f8b0:4864:20::a29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfI4k-00000006LG7-16FS
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 14:40:04 +0000
Received: by mail-vk1-xa29.google.com with SMTP id 71dfb90a1353d-5f1ccf9eb00so603655e0c.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 06:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777589; x=1798382389; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i3YbjqpOi5mL7VzKiouQvy/0YrXNuOMN1wZii/buccQ=;
        b=cRy407xanuAeCq5+E2jIUx3YhCQeEtUl5se2L8Ra3IxHwNWoYg7bv8IditM+IJfsxT
         9DHUvWD9XTqaEuvDwe+kYr1d/vqRFw9JxmB0lvZe1VqTtVBdVwb3ODmofDwVrtK/pI/X
         nIg7UgbFv4ppzP54G/TnobSET4lfAoUh0tVhlOkE5jP5nTnct7bjGV3dWvGNToQntfMj
         rDJvzQN7tYtoAY7a5IM0Jc7KfP2V3UuO/iQhOZQ8+11p/r12BDTGURpCM/Ww2T4NrML0
         5L/KswMcvk5WImuOsj4qa4IDsTelrPBqZLbdfTQVwoQUmxmKjDGR5qpgcmNdTXpyPpaD
         fgiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777589; x=1798382389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i3YbjqpOi5mL7VzKiouQvy/0YrXNuOMN1wZii/buccQ=;
        b=n4bBLJDN61D9JADO8JNkPUM7UjBb5cZei5jZ6aVMXyjT8KdboSXfjLp477idoGTwTF
         XMzY6SRqjVwN/xRtenjUvQKdwvzKUGZ9RmhQ+cELaRPMr5081U8Tscda8affsMGMnx5z
         e+RpiUGvFDLhJMdvrTGBcwTTJe4vIFwNhOTudVyXlBVDiKFJqMJ2IOvAa3BF5PPP/uzW
         P28VA0VRLFNbRqJiKwNiKMFtEAd0GXP4NMx9CLLtOoD9QkI4rC2pV4AFUo08ycfaWxuP
         mDMBsMnYRN9IoGDwDXZ3dXNtx4U5TSYGMAAOLJDYsP6KgEYeTTiyTqpotOh2AXx6KRVC
         /ZrA==
X-Forwarded-Encrypted: i=1; AL+hErE8s6isY4JB3zwjAcuL/do4e9A0Q5bpKJuxZRopm4ILehM0WkPHJRxpl0WLlnt5OtcJ1NaLPZRc/NWlExe59kTg@lists.infradead.org
X-Gm-Message-State: AB4q+uHQteIChT7s/SeFzNoJQvjrJK0yrXI1Ea+GPHLETKla3E1/3ji8
	KrztkAsLYlpcJ1QYn40fh86It9s7PIXVbN5mzj28EKrFzTONTw++2eev
X-Gm-Gg: AZFdTZd7/4IoIRgkHOIUfwI3JeacTo/kdNGLLds7eVAg08Ud1nqiWJKL3TTT0lTXTst
	08cG7zRvwfcLWPIn+DZlZahNj2fyDrBD1kzLCgagJUcObRU+Yi9l8kYgRbmmFwkrAHZhSOXORoF
	pyFZZ7l3zo2uqXIKhYZPeD9fPsn42jafldclkVAx7Afme45+1oRxJn6W4+JbID+SlsohGO+l9SQ
	Wltk3l3rroRrbVEqMGZ+JHE+7op6+3iXPiwzPy0Xz0P/36Vvi7oZv1GCA/5kaNj2IRJweFcr/MT
	nhO3IGHOA2AhrGCQSOOKtPFmbeEfBbSKpPlksOGq7hokNtPoKRov9jQ3vLFDgZTsv1zkCs17Ova
	m1ipTmo0uP3e3vwx4azMrtRQYPQ3j21/XQWpjadP05o7xux+8tRVl2zjvADfDSGs1AcMOAc+vze
	u1cwbzk2bqAl3+90vq9hAMbyemldEfM3HQT9JLYaohPDRpd0D5yb8ttRP3hMFJJMfwzcPOV9NbL
	H3CZ4JyksVBmqNIRr1+F5lzCcClHOJ+0PTnTj+rh2QXEOIiF0hCIsTUn2WETrBo78WUu8RkRNAg
	PKcutwpgLi05I2dRuOF1xYjA/OZgf+MKLrKAPjQJL2oSfF6hVHjgLzEgA/H4+7ifXYN4bl/TJr7
	T5I0pGggNvuZZhzrS69XTBP1Ye1jixCXA1qhSUthhmhIG8Xo+Z4VfAVgNVWQGuOlvCM0SCtpWeA
	rgvGqwaiiirZuLhhjQfzOWlw==
X-Received: by 2002:a05:6122:614a:b0:5f1:c7c3:2081 with SMTP id 71dfb90a1353d-5f1d879920emr1171121e0c.0.1797777588849;
        Sun, 20 Dec 2026 06:39:48 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50f86sm1095160e0c.1.2026.12.20.06.39.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:39:48 -0800 (PST)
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
Subject: [PATCH 1/6] ARM: imx: pm-imx6: check __arm_ioremap_exec() return value
Date: Sun, 20 Dec 2026 14:39:21 +0000
Message-ID: <20261220143926.15706-2-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220143926.15706-1-davemadmaxxx@gmail.com>
References: <20261220143926.15706-1-davemadmaxxx@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_063950_311337_2E7995FA 
X-CRM114-Status: GOOD (  11.35  )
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

In imx6q_suspend_init(), __arm_ioremap_exec() can fail and return NULL,
but its return value is not checked before memset(suspend_ocram_base, ...)
is called, leading to a NULL pointer dereference.

Check for a NULL return value, free the allocated OCRAM pool buffer,
set ret to -ENOMEM, and jump to put_device to release the device and
device-tree node references.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-imx/pm-imx6.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm/mach-imx/pm-imx6.c b/arch/arm/mach-imx/pm-imx6.c
index 3c73e2cdb..affb8469a 100644
--- a/arch/arm/mach-imx/pm-imx6.c
+++ b/arch/arm/mach-imx/pm-imx6.c
@@ -523,6 +523,12 @@ static int __init imx6q_suspend_init(const struct imx6_pm_socdata *socdata)
 
 	suspend_ocram_base = __arm_ioremap_exec(ocram_pbase,
 		MX6Q_SUSPEND_OCRAM_SIZE, false);
+	if (!suspend_ocram_base) {
+		pr_warn("%s: __arm_ioremap_exec failed!\n", __func__);
+		gen_pool_free(ocram_pool, ocram_base, MX6Q_SUSPEND_OCRAM_SIZE);
+		ret = -ENOMEM;
+		goto put_device;
+	}
 
 	memset(suspend_ocram_base, 0, sizeof(*pm_info));
 	pm_info = suspend_ocram_base;
-- 
2.43.0


