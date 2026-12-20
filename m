Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C643606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 15:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vTds+TFm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0cbuXIx5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X6hdAUaoz+nBId2ziYjR3R+FOinRby6RYysZrHAlr9w=; b=vTds+TFmfln40E
	p99dwfji35gwddUAFnMcpxdip64V3h+mg3SADCqEOMHTCpfdYdNmowJMWnxX3tJnfKxYPiKAgS3Gn
	z8zCmOt8xT1X9H8QCB/qBXkAvdTlqZq10jJybfEu/DfOZuBt1aw+sg67lnigDb3SRknceu0mLPBvX
	RUVPnfnRvye+PknWq5dQyEaKF3huETpabtwClxOCeesWpzNRneR1FrHxrWvsAgi3YrRUS5b9GdA0y
	PLUEbgr6XZb5EVq5Z8o1XA7/u7KwXWnp4OlWqtu6fGk7AVzKSrlhMFH1YcLyguk14SYmERHA0ySCi
	EWU61skY3Ii3PpUkgazA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJFB-00000006VDt-2cLm;
	Sun, 20 Dec 2026 15:54:41 +0000
Received: from mail-vk1-xa31.google.com ([2607:f8b0:4864:20::a31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJFA-00000006VDZ-0HiW
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 15:54:41 +0000
Received: by mail-vk1-xa31.google.com with SMTP id 71dfb90a1353d-5f19b562441so2099772e0c.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 07:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797782079; x=1798386879; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X6hdAUaoz+nBId2ziYjR3R+FOinRby6RYysZrHAlr9w=;
        b=0cbuXIx5RUwKosI09btrlPDf89XgIuT4h3iQw+xW+va5ebgBdO1M8yYuRO2GX6JZCH
         tiPsKwktWKYmq59OWk2/QJ/CNtNPTRljuWSmJBoUax6jc5EhTQWtxKhQE50Y4f3LtIFw
         q0gWPK1zqKiGW4/3IKV80U/WaiLMH3N+VGXf+81Co4T8t43DNakptG68PArdzXvT6Sp+
         bwF6Mpfx4v2BneEBNOBr2VUb9rJI1tkzvCRoVsy5GE9EC1nqHddDmGyFHSaZSfx3Tob7
         ytwFP6rivx9NHvD1fasE3u4q4NNnteioqHJ8CMz/qm3pIxlsKOsYpIpTylfJ49+SvGBL
         7wiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782079; x=1798386879;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X6hdAUaoz+nBId2ziYjR3R+FOinRby6RYysZrHAlr9w=;
        b=ewyv0fLdEXgKDcyOANW/vvvEw6GxJvNSiAgzCjMHkyyo0O7ax8T/hbjJ/LdTPTtFR5
         lC6ELelxLsIOUEZ/dkxCsFlzN4Z//6sxtfoRGcK2mGcjiKP1ikRUfoJUzDHIErICDQba
         JNMsulUjNMtVFuE7BAX1QLPvX0oz12P96G5HRLNh4kMSoJWC8KF1nRdsP7pFrQEFqwus
         Dzgpk0/UHpyqfzQak0YYiA7us4xZVytygO/RrKgO+mQlbL0Gc6j3NvcEhCPeGqowaFNI
         8AgTZbuqBgag/1YXclMhd6tCCmLSHb10ClM1/FtN0nQIkpFWg/PHY19o+bUwjBlQNYhZ
         3Jlw==
X-Forwarded-Encrypted: i=1; AL+hErED8MfJMXGXc2kGyY9GASUIZi9GURHudEmqgAefEt1j+VpU0JSZzuKgiIJ65chKNY4dp+3JPBI7lVU5mQXrIfWI@lists.infradead.org
X-Gm-Message-State: AB4q+uHSA91xfwHkNrJWeqJv2oeDM94s1ghNRM1//6j1DXdo4geuYYt/
	7+4Nzbk0Tr9up8pgqqTLSeuNOC6ttMLcUDbkksTjLB1SdjDX4djx7JAm
X-Gm-Gg: AZFdTZeoS4UwqEgftNrei2t6aOA334NaQ7Yxn8GFw6B9wbUv8ZgLh0wKLeAVswuRtVz
	KUdojj/d5R7h4Fn22LBskCs7oqjwdegQTj4BGcAOTy5KzT1EDoJq7qEQYR2b1gVNwiyCtIQvIqt
	JpusNskwJtaRyJwvEObIxjKjGlgrgIDxeO6EeCZW547CLu7HBH+yN40CuL1jvTariqc8cmPhwZ1
	CyDnFdzJCt0zBNJcVZ+Vpny1hX/3TtisTqfjITm9MM7SXUlDnnabb6XSlqZ3kxrSjVgyyBwnr9Z
	0Lb4XtXtJlf2kOK2b46PFyKDouEaHeugPM4zL0J6cDP/7Qbe12HdFSsyzZj1MHeEnOM1Ari7Y5Z
	HqWZ9GEFNZN+oUI5G5kCWZujWSuXo1gr/RCzFQCNMgfDcY59BVA1bhrTBO6KV5sf+U9J81rZ4oJ
	wF2A9feX9UUV+zksm7/5aTODWDY8Veohb5opuxYLUqn3A3a/wMB0zMqY325/c55Fxba3J08xxHO
	riDaVa7z3iYvQOcw+UJfzZEE32ME+gZsALwvaZS4PFNTjwfQ0B9b005uGkWUddX/YmirQfEVEQw
	esNl1OZwIkmFGRlPkXScmgTwl6j7YGXgMbP5mojiGbU45U89YTnPSjfgKz0oKNYmflqv08XEPqT
	3yYeOqt1K70lAMkmIgq/s9UK21XRonvaRT/TuES4LBUM4kVKUy9EnXiud8RbiY++Fbbc4puU3+k
	N7NeKE48gY6X9aiBpD1HJKqRHPKT5uYpyf2BXHDzgEwho=
X-Received: by 2002:a05:6122:4895:b0:5f0:38eb:654d with SMTP id 71dfb90a1353d-5f1d8998df8mr1448176e0c.18.1797782078674;
        Sun, 20 Dec 2026 07:54:38 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9029133sm1217240e0c.9.2026.12.20.07.54.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:54:38 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: linux@armlinux.org.uk,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com
Cc: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2] ARM: mxs: bail out if of_iomap() fails in mxs_get_soc_id()
Date: Sun, 20 Dec 2026 15:54:20 +0000
Message-ID: <20261220155420.26811-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220153842.26081-1-davemadmaxxx@gmail.com>
References: <20261220153842.26081-1-davemadmaxxx@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_075440_130345_026398E8 
X-CRM114-Status: GOOD (  11.60  )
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

Fixes: 2046338dcbc6 ("ARM: mxs: Use soc bus infrastructure")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
v2:
- Add Fixes: tag.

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

