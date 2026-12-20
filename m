Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9500606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 15:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a2bHeCBQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h01vZ9WV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=H0kQHEXiEX+/dS2Wa/B11DHSc6DlwSvvDF7nmE71hko=; b=a2bHeCBQYssqeSHQ7qpomRulcG
	IWvJJL3AlBwNLtuoa/C3umAINaaz9OHO7aSiRpd9E1Ku7D0yenRTfEEooPoz70280F264a1KYEOMj
	pJuuw4oJi86UUb6EDZs1doK1y/SVDKRW9KsLWLlSv0/Fi8izGx85u3PiAgCBq8iP2qoVssNpsTeAI
	WW9DTwNyNqe3jrx/QClPVSONClPuwZp/+9IVllOPFxqKVSYOJZ1Kn/DRdMLzw9yGlBVSZc72GIBK+
	AuKCpr3qzxGh62SlcS0fqM/MUJudqrlmz3wn4Wfvn3w6bq5NGdTXjfZPp+Qf9qbpq5Wab23Q8LtPM
	qeuH/ujg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIzx-00000006T5p-3GEu;
	Sun, 20 Dec 2026 15:38:57 +0000
Received: from mail-ua1-x92c.google.com ([2607:f8b0:4864:20::92c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIzv-00000006T41-0qCF
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 15:38:56 +0000
Received: by mail-ua1-x92c.google.com with SMTP id a1e0cc1a2514c-9a36f27140dso18550241.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 07:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781134; x=1798385934; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H0kQHEXiEX+/dS2Wa/B11DHSc6DlwSvvDF7nmE71hko=;
        b=h01vZ9WVURff/ebizeQ5kDJWqLwJdsUzTKmZcHcfL5SoRANB8AbWMzLCfZTNJzHeDk
         Aeqlb9U827C686YsIC2iYSu86SFVW60b/RZAJanpfxhJNKVEWlvqNQcCRvHfwcW100Yd
         85+p9DFFd3RJe4y0mZWrlvFHDaI5T1b6ZqJ1FlltGgSkOb0quI8XpqQBedJq60n0Rgy0
         J0cA4Wy+AHFu29Z2a4cXsEV7S/4xwb5yFMiFa+EMCV/LYJ9oxif+YyAkQTCi0EYkQKHQ
         Zn8X8QKb82tFGYOKZs2ZcmGpfoWP0FwvE2t64EQFsEXhJqJ9U7Kq9jbZ0IwE3mH7r7eQ
         p8wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781134; x=1798385934;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H0kQHEXiEX+/dS2Wa/B11DHSc6DlwSvvDF7nmE71hko=;
        b=bupYvBzN2xoXBi998HQe5GSThA0mpAdtl5qPYi2CvfOMJ6xb4tyhtIrzGDu+elHEnL
         M+WnRejkadjOSYVK0jsFyFtdFmHfbEaOgOJQlA1nkSzJc218FmGEJRAksLxAnYLene31
         oy6krB4VEaRr3ybiPcCzVEVsFcNyCEAjYNQJR50MWfDW6jpDCtcYSRpEVtGM1hIKQgCk
         qooePHz8mJTza50VI6gH3xp/sJDKxKbEpkfbx2B9uHOI/oIhmp5M1rZ1y16LhbTcrcvA
         LsczTpCNdsYnMvmj247hY+mX4IiRk+bzIxZcJK6MEHk8R5wXevgGi6QJEfO3zu4lTAbr
         eZkg==
X-Forwarded-Encrypted: i=1; AL+hErFZiNXK/gJgQc8pCeLmsweSsiLRIYd8uc4IejmHBBEF1U3mq1B2hH4y5oxBXWEIijBU4eNkFGSmmV64UQTcUPTI@lists.infradead.org
X-Gm-Message-State: AB4q+uGnK9usYDAJ8iBLTuJiCzvDqmLJhwgwAAHUydJAUsYJTX2ydHIN
	z7BzCHx71z9jUa7LsUradYkaaMJ9l86GdrhOre2BnWu3OEwhXA8SyOBa
X-Gm-Gg: AZFdTZd4R47w3k7A8yhEgYwmVupUVUHym4A/0RfEia6026ReNVozLoqjB5wau+Q6va2
	9OkodgLOj2VEExmWrACtt7aNbE431Zu+DQOu1ikTeLuFzOwPJtaO5BwCT/ajGJBB8DeEVnYEFbU
	2nnasFGQ3Kj7HvcqpxzdtwiqqklUkpIok25nq0PxIGhSwPsTuXAh602f73Bi94vUI3OVrYHNTW/
	0B6ABe+y6MfozSBZJ7GdIv/ypDVcM7kF6PXCAOGE+VfXLSr7HTrfe1spMIhTGMkAMrRKlvNqYGv
	vGWBZTJOAaDZ1Z3HtxtZi7q/P2duDGj52txdcMoBjkFJSfF3UsotV8WhugjSxaCIlW67LwqRYRj
	ZixCj+isblLkUZ/fui+oe4cxowpJOXrK/MC7rCqGmALDKAihbqvRee6vLbV7d5pvP+ElieCoHWk
	gluAuMG+Iil29VFKlRDPXoydcACA8PK1IH5GlLHbGI0J+S5FQCGNPTXJ08YHacg40EAYZCWvB2p
	wBk0urAFlHtNNS1SH0n4AKqHqF3M2zIeA5cdc7T8sqHUyimvd2yVkg7WzW+PI8gQ+JKe/k+CtoM
	2IKpuPdO+fvlcJmbsEkkfaRov+8lhNT57fmqXQVZlKVtng2jsatE/EdX5gP671+nhhGd9yH5B71
	29P/6ZFKnw/r/QHJuqj0M5QDIcUvkrGg/Hc5HWrZwmd321/3wPaiEEh8AOjyaDODHz7JL/9fZAw
	pwLal1z9AzgVhIE1qD6y+iAQ==
X-Received: by 2002:a05:6102:418b:b0:7db:6b:d0e5 with SMTP id ada2fe7eead31-7dd908ec9bemr1192838137.31.1797781133827;
        Sun, 20 Dec 2026 07:38:53 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908f8bd3sm1373459137.9.2026.12.20.07.38.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:38:53 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev
Subject: [PATCH] ARM: mxs: bail out if of_iomap() fails in mxs_get_soc_id()
Date: Sun, 20 Dec 2026 15:38:38 +0000
Message-ID: <20261220153842.26081-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_073855_241827_B856EBF0 
X-CRM114-Status: GOOD (  11.66  )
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

In mxs_get_soc_id(), if of_iomap() fails and returns NULL,
WARN_ON(!digctl_base) only logs a warning and execution continues
directly into readl(digctl_base + HW_DIGCTL_CHIPID), causing a NULL
pointer dereference.

Release the device node reference and return "Unknown" when of_iomap()
fails.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-mxs/mach-mxs.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-mxs/mach-mxs.c b/arch/arm/mach-mxs/mach-mxs.c
index c8231a480..69373d78b 100644
--- a/arch/arm/mach-mxs/mach-mxs.c
+++ b/arch/arm/mach-mxs/mach-mxs.c
@@ -286,7 +286,10 @@ static const char __init *mxs_get_soc_id(void)
 
 	np = of_find_compatible_node(NULL, NULL, "fsl,imx23-digctl");
 	digctl_base = of_iomap(np, 0);
-	WARN_ON(!digctl_base);
+	if (WARN_ON(!digctl_base)) {
+		of_node_put(np);
+		return "Unknown";
+	}
 
 	chipid = readl(digctl_base + HW_DIGCTL_CHIPID);
 	socid = chipid & HW_DIGCTL_CHIPID_MASK;
-- 
2.43.0


