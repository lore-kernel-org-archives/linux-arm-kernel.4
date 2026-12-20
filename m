Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029B1606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 15:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ub9COPCx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C/9doL5N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=eKWlZAqHRJKc/il8L/i3I4ljwZLNlnXk7thKUJZZRHs=; b=Ub9COPCxj1wveQapbpiBZi3ygq
	oKPDnvUWiHaUPW5KEQe+VfAwa1i9LVhNcKg2pxn+dSxAqaKZf3/1odBiKlkWy56fQiNqFyrtqpr/6
	HUmF99PBZlcrOObYeJsYp2KuwxeRCeltVYzorZ4WO89fr21pxJ4lIujAVAnT+rkty0RumTOSiRnLt
	axgp+/1C10elEnkM0Jjsdno7aubs14eVL6mWt2UeSJC06rlSwLXCwxlPTNoM8cxfIWlt/g+dcv/r8
	iKDJZATjew065lJCIs7Gq5ghgaHWypKHWoEvY2v1qW7rm35gTM9bCYvmJV3y8wftLSrYUNjhiGSIY
	TKtpezGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJ08-00000006TAX-3obQ;
	Sun, 20 Dec 2026 15:39:08 +0000
Received: from mail-vk1-xa2c.google.com ([2607:f8b0:4864:20::a2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJ07-00000006T9f-0r8d
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 15:39:08 +0000
Received: by mail-vk1-xa2c.google.com with SMTP id 71dfb90a1353d-5f17c2d9918so2012946e0c.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 07:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781146; x=1798385946; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eKWlZAqHRJKc/il8L/i3I4ljwZLNlnXk7thKUJZZRHs=;
        b=C/9doL5NFv4CvnQ9U33fd9z94plXp7qsCGytfTJW/CUCHNLfU1GMCmcM8RIpWaJJj8
         zKl1GTsbw5Dw/h018EIgFxhUaN/6wBWGhuZefdP2L64Vzsl8D16bvW1RSEKyY+C76qAg
         l/2IIYF21mhKQmywNMKxdKe+LfkiZJE0dQcNA9DDlIcIO5+nmICX0niteLqCQAtuqwC2
         lZ9jz7JP9re5GYS1dk/gk+DZnoxdRyq07Ej4EmAMEzVV+j3wp4+LljlvxaEhxlASrPql
         PA2LWJKyT28PVta+O/g8oRMBfk2VMLBKSdorYGTiPR8XolkRkgzXCorYvVEHPO1ES113
         3EvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781146; x=1798385946;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eKWlZAqHRJKc/il8L/i3I4ljwZLNlnXk7thKUJZZRHs=;
        b=MAae7NTV6VBH7lz++YMsJjLLxsB0iw3KHr2sS4Ep4ExvTANTMujV4yONCjGR07Szty
         2A805vJvXTgZ3R1p/gvZB6k7O5SMiGh7v+v2UxHnceTYbSidGgV+gTz0OBib8C+1Jwu0
         eXphlpIr7e+Z7W84IoAxTLNDhMa2qasxe3GytiQHTWC7dIclSsuTl6MRNoTKAfAy+XkD
         4hoFnGj8K57qxISRHtKVyGj2eZl5boGgThIijoo2Vfu7thh3dPzIQXnt3mDht0VX1qyZ
         zVrV5MvdTWTQuCh7wAypZfFQoHY6NfsOw0sokWCOTVaEOi9ZEpLApqQAQ605SVjoil0t
         zHlQ==
X-Forwarded-Encrypted: i=1; AL+hErHWoUCQ1e9FryCeUfn4HIQPYZHwT/ohOxnBl1OkIraVa++F3PPAdawUIpFl50Wtikk9O4U35a9C6Zf7qj2x8ho2@lists.infradead.org
X-Gm-Message-State: AB4q+uExW/6u3fFEToEoyGzwBqZnk3+jOU/y61AXHCaWgo3rZpnrIJwU
	YXIcMJPkP0kjGjGvNEcxghru2RKbEIwAo2SQGMCyfiyoqoFCJTc++3rT
X-Gm-Gg: AZFdTZfVk/AKoTNGHxpZ4rnjmiigsBFaYR5TTR1Hmg9liKIC9+FvqDPdEJ+lF7eypuq
	GePitko+ICQNtLc8lnAHJtAD+ewHIMKY1ays6WFo5JzfW/vUON4aTJ8v8QmU2SLtdkFdIpdTOlY
	JBXT9fv8KNRLsPBdQiawpn5tnJ9NV0xjl79PdEDEBFqvCL2Hr0NHcNtOzxo2OY/s4+lPrnASp5N
	++7A+AGs0IFRHd7VBM2KLO1Q2Q4R++13y8TjvQx/4dM2EgjAmqJckSgQrg4QzeNATdXrRQ/kVyf
	/romGj+c9Z0NFJ+RNhhFdP0Amp6vJ/ijU9HhoInwaAeR6vHlB96fUU/8jFuJKeZVdx1YWSG4z2Y
	eftWMLudwnNwX1koteqey8E09PSOZKdwagiOVfNzFUziYN8or3x7bPwR+lZNjV7k5DFS0iKL82D
	Av+RBOYDqPsrmw6B3ECPRaV//L8iWYT3/1HCKcSVcaZ8tfrqqNDjS7f4Fuc1SXrtY11bfYcBKTB
	ASu8YQJUVt6AYhN48nGC3zMKbnRRFTkyKO24QpnXMtqbpZh/SQHXQI6AG17Ekx16UlPKmO+goil
	g3PVu+77iHpg6XHaP6G3Lu7lSl/5QWdEGP3cLA2DmwNFUom9OAO/3dg66m1VQRtaXgxGb/D+qUC
	gVGvrIKtCsRSBfdCkRd+auFHsxQxKcgn17Q2E0WdMG+RrllByMGZhh0Ty1Yb6htpiKY1w6Ye/rE
	BrFf6xN9BfNDfvE9IhxRyIcBg=
X-Received: by 2002:ac5:ccdb:0:b0:5f0:4284:c9f2 with SMTP id 71dfb90a1353d-5f1d4bdf310mr911946e0c.20.1797781145956;
        Sun, 20 Dec 2026 07:39:05 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9014eb3sm1179612e0c.6.2026.12.20.07.39.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:39:05 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH 1/2] ARM: shmobile: rcar-gen2: check ioremap() return value for RST
Date: Sun, 20 Dec 2026 15:38:53 +0000
Message-ID: <20261220153856.26124-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_073907_246500_15301438 
X-CRM114-Status: GOOD (  11.16  )
X-Spam-Score: 2.2 (++)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In rcar_gen2_pm_init(), the first ioremap() for smp-sram is checked for
NULL, but the second ioremap(RST, 0x63) is not checked before
writel_relaxed() dereferences it.

Return early if ioremap() fails, matching the earlier mapping check.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-shmobile/pm-rcar-gen2.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm/mach-shmobile/pm-rcar-gen2.c b/arch/arm/mach-shmobile/pm-rcar-gen2.c
index 46654d196..616cd3ca8 100644
--- a/arch/arm/mach-shmobile/pm-rcar-gen2.c
+++ b/arch/arm/mach-shmobile/pm-rcar-gen2.c
@@ -105,6 +105,8 @@ void __init rcar_gen2_pm_init(void)
 
 	/* setup reset vectors */
 	p = ioremap(RST, 0x63);
+	if (!p)
+		return;
 	bar = phys_to_sbar(res.start);
 	if (has_a15) {
 		writel_relaxed(bar, p + CA15BAR);
-- 
2.43.0


