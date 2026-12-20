Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1920A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 15:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xqg2ON2Q;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xYFthhT4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6InIbmVXusfaqpURccLznwhva09wOEGNNWrtW1Fi9gY=; b=Xqg2ON2Q5H+am+
	zokAbTNed1+HDIBKrzIsvE+Bw10y2jLFnRvE70IGLx1V24G9GC1cp7E9WAJjDIA7KmeFsZA2F8Skn
	oEAlq84jJtZCRb6Oun/cW56uHolVgIqNsow24LKI+429dus4vfU6D+YO8llRGyCfwfr8bBuX3trhr
	NO5Xy3rSU48vTVhh1NTkX1eb+eaEoBYdpLfHif6BQyKzJuA/YFkR/5QMn3edC4FdO094eniWbwRCr
	K0FFwx8mqr2QZbfR7M8VMZByildOMyBeeqmdMmJvp58rubBGAwSAt1bKNYohNyZ2PL8nyYGXQa+2n
	2mhutyFyGsDHmeEAehDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJ0H-00000006TEy-03sD;
	Sun, 20 Dec 2026 15:39:17 +0000
Received: from mail-vk1-xa2e.google.com ([2607:f8b0:4864:20::a2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJ0B-00000006TBQ-1Kj0
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 15:39:15 +0000
Received: by mail-vk1-xa2e.google.com with SMTP id 71dfb90a1353d-5f037541aefso1226610e0c.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 07:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781150; x=1798385950; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6InIbmVXusfaqpURccLznwhva09wOEGNNWrtW1Fi9gY=;
        b=xYFthhT4PmfEkeGGJVvVDLy2jM+XqwTg0O8BblMFH+na6gw2NSakLc+RMY65/+4nv0
         rbYEZgboSyUQZwfk60yrF8yP8G0HcXntJdAULgXMxpnDAtZL2eLaSYVWgFoRlgNjTVGn
         zrcil3LWocMQOh+y3+mp70PqGSSbtodd15/rZIPq0nvxH2Ra78g1qcAqr/kCFsoaDjUa
         3/ieOduab/kjV4LFjbe0C/XiiOY7uA1zwgajWGhgObUo44S7S7JB1WUQOvJAzaXjBkrp
         jaFWGq/5p8xiF+p3BQu+deS9YDpg7OWNTfz8jCHDqojG7Lu3Yhr493oTMVzdO+URJjTZ
         ERdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781150; x=1798385950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6InIbmVXusfaqpURccLznwhva09wOEGNNWrtW1Fi9gY=;
        b=Blmynt8KAdRHnMcJw0ZAA8XgwNj+J5+1YUrXN9AC7W3PKOspwPXkSmNd/EhuujMtDC
         /XfJkz2ML3vcLXlR1M8wAYc0rcBByIVq7wv4EDoqsKSui5NpNjeP9OvepBQAPYzZIcSj
         kUxn2rAoBE+74T7B/DM5c6S94rX6nGMzPOest0KDm9goV2zF0MkuYot6esllbqJeMbqz
         mSk+OijhF37+k4MntlGIsw7Ex/Q3geavrbWGjvATjI2nTCBAJK6FAv+X168ZI6yc8NvN
         ftD6gwGdZSvHoM5TPnnL3ktPquYrk9ZVsoOs/PwVbtnAgmG5SK7ZRcV9yVMsEBDuwyLT
         0Z5Q==
X-Forwarded-Encrypted: i=1; AL+hErH5+vgMWPmtgUs9xVT1lNd4ptS8JWdmfvEXp0C1n8j0/XzjfPmmLrZeedBDhgBStVP7i52M4V9g0dx61xpCsfH/@lists.infradead.org
X-Gm-Message-State: AB4q+uHo+xkmc0AJ2hecGWh5tlIfNVmLdH1iGhKiZhsdUvruXHU1tbjg
	NY+HD1DCaQQuMQQGce8a+Wla7T13ZHi/pLXzYUh8dHPSrlvWiEKGw8Qj
X-Gm-Gg: AZFdTZd0ff8vl52yulLw0JLXWOyfaF9A4QO5iaH1bbnOhZD1PuUgnhfiPrJjaA0lmQ/
	DQIIMfb68HE59RhLMNID6pd7s54Cq2TEilysDJjopZ/94U+KOETQCT9AAMXCZPlsTDVeuXp90dz
	GAIzm51tcVfvuj0wXfWiZ8AjxdmyS7OPngaLkOzvp/9DWDNOpfIYby+/PwOhj/wyHu2ye1QExm1
	syZ2fVVbitb1stCmnrp3yyxeuTljLFHJUAl2Oz77PADjH8qzckjDVjwyqxQDo4+SAkKVuxtqPwm
	c784VIbI6i6mkhQ54I7lYbaqRb5YEj2apSwURuI8IiB1xtArw2zwpgD0OhZHUstdsDUK0zVkwuN
	134W2J9a/Suq1z6ReGsMfPjFH0eO6oPs2rDK2r2TCgARLIeCxvez5pr/irX57pZuHMddJqCuT6h
	yqhXJGQNiAwwRqja/OSGitjsP9ZOLADNhnIGf6suY8rsK5Jpp791P8iZvUJPDWsfESfUVxo+LGS
	GdL/NI9ojhfu9rp4BOiW/3Zs51cu4vrkMjeFbrU94Ak1X/9CABfXID1jUi/TVy0oK+6FRBzxkYy
	lGod5/kdTjzZb7LLauo5NLw6cD9nDjpAt3W05P5q0uoMobBpfKlMzDQKl+6Yr/Jyp/IfgrXm46r
	Zzrt9TzLzOMeOWPdKytfmkkVo+LOqOfUY5aYACkDTNKQo6Qx+JjBuqkXUEP4VCQa0qJ4DKpX+ej
	OfxOKTAGcLh6FyBjCicQlXa1MOKUvMWfIgy5zzpZHNtL0=
X-Received: by 2002:a05:6122:3127:b0:5f1:ba8b:f4ec with SMTP id 71dfb90a1353d-5f1d89592e0mr1203614e0c.5.1797781149950;
        Sun, 20 Dec 2026 07:39:09 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9014eb3sm1179612e0c.6.2026.12.20.07.39.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:39:09 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Russell King <linux@armlinux.org.uk>
Cc: linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH 2/2] ARM: shmobile: sh73a0: check ioremap() return values in smp_prepare_cpus
Date: Sun, 20 Dec 2026 15:38:54 +0000
Message-ID: <20261220153856.26124-2-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220153856.26124-1-davemadmaxxx@gmail.com>
References: <20261220153856.26124-1-davemadmaxxx@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_073911_599481_1C3FB271 
X-CRM114-Status: GOOD (  11.02  )
X-Spam-Score: 1.2 (+)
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

In sh73a0_smp_prepare_cpus(), neither ioremap(AP_BASE, ...) nor
ioremap(SYSC_BASE, ...) is checked for NULL before writel() accesses
both mappings.

Check both return values, unmap ap if the second mapping fails, release
the requested boot memory region, and return early on failure.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-shmobile/smp-sh73a0.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm/mach-shmobile/smp-sh73a0.c b/arch/arm/mach-shmobile/smp-sh73a0.c
index 9196b37ea..ee479f1a2 100644
--- a/arch/arm/mach-shmobile/smp-sh73a0.c
+++ b/arch/arm/mach-shmobile/smp-sh73a0.c
@@ -53,7 +53,16 @@ static void __init sh73a0_smp_prepare_cpus(unsigned int max_cpus)
 
 	/* Map the reset vector (in headsmp.S) */
 	ap = ioremap(AP_BASE, PAGE_SIZE);
+	if (WARN_ON(!ap)) {
+		release_mem_region(0, SZ_4K);
+		return;
+	}
 	sysc = ioremap(SYSC_BASE, PAGE_SIZE);
+	if (WARN_ON(!sysc)) {
+		iounmap(ap);
+		release_mem_region(0, SZ_4K);
+		return;
+	}
 	writel(0, ap + APARMBAREA);      /* 4k */
 	writel(__pa(shmobile_boot_vector), sysc + SBAR);
 	iounmap(sysc);
-- 
2.43.0


