Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B92D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iRV7HqIu;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EW+J4Hbu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aLFEs54rY8aS9Q09l4f+zyuSHQ8G8NxIxq114sTNVS8=; b=iRV7HqIu/N8z5G
	k8oZwJPPWA9JZYwUy12hwmkcNPIHAis9EURP9qhv6NsdfFt9RWbXjbWZIbO/yzl1nPXoQt7MPV67c
	7Z7QKFuZFzdU1m/CIe0eWP1cZZIU8iudxvxfQjDYvQ0wzzjQWwKSySZbjWefMFynPm0WoduxSBSfB
	PJ5crDCXEIehTwDZbvxIxPSCzFk772ttlh5ZhOlE8EygX9jjHZFqPFmlnS1q1UuLA5ZOWxRXFQ0l6
	PaI/Hoxn7hYTFHyfW/V666bhezHUhd1UBxXy3fmN5Bi/j5JSEZLNB+5yY+6WsrNGpRNs2OOsNTXEK
	9315RR9h7n4+DBhb8DMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir9s-00000005RDz-2PMF;
	Wed, 30 Dec 2026 10:43:52 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir9P-00000005Qq4-49D0
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 10:43:25 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c598e30a5a8so1003912666b.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 02:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627402; x=1799232202; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aLFEs54rY8aS9Q09l4f+zyuSHQ8G8NxIxq114sTNVS8=;
        b=EW+J4HbusIxO9uvY07dYHdU8AXwnNIpwNrK0aVL4Zkbg+sjWTETlEr9eyy7E0eL8Jm
         stFn4BA/4eQzDudYEAwRQsS7gktrD+Uz82jJtFPT54CNRAcRQZCpQXvXzO5/aOKwKiLq
         ZVxCNQY1Yc63I827fvRg0qxwKAhK5C5GIwvtEAq5uYlMlI20C80pktgeO9F+uhsvuC4F
         sVYSzAPSONz4+K1WGJCVAbY8yFy9MnOMI3YHpJNePvuFIzq3tp0jPud28fxI/y7Lo7Lp
         fvViKJHTRIVZmRHTP+Ghf1CYsUrQd10UbIN1y6SzqHQybTrLc/YiBmo1ulYQ8kkC4izK
         rUOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627402; x=1799232202;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aLFEs54rY8aS9Q09l4f+zyuSHQ8G8NxIxq114sTNVS8=;
        b=y+aiapVbiGWLOandj+elDh+tM1zJ0XP5L8EDZY+IMxwuCws4XuY/9wX/+gnfSG86KC
         DjPL/EhvRBtdjkoje/jlgUCwqb8Yw6pS6qwelm0Jgj655BwKEcUAi/FV9tEx9TdpqLee
         XUsD1OxukBeD4lokI2gCfjMEFMfetYfRfQAOF/T5F7oWszfXoBWB3sDU+oCdI7QI+q39
         tVfd9bYbnY3lTxd29W3I/DwGztA0FV6vYllvAuWc3rUUQOmSZc9lQ1pxzREqOhWRX+7M
         PUFSGgJsXMOCGZX5j5UAhDSK4ywpt5kHYAYMDpZplMy3z3bbqiOFPTQdv11dcOLGmdy2
         ydFA==
X-Forwarded-Encrypted: i=1; AL+hErFlnpc1xUQDzUMeWdXVWPDdmw0Nt/WXkS/ux+o3SbN1vDdz1XjTLprkEKz4Q8zvyXc+v2TIY/GBdbfulIdRN7Rl@lists.infradead.org
X-Gm-Message-State: AB4q+uEhLntaAZFyE4DER6SCtL0tCDnsX2pW5Ka4/LMAH7x/qgEo8AbR
	c7FvK1sPaJUnPqDpIQfJ8hQ6NHDl5MigIP2Yt+WLxuTS1swdWTySNCPaBovNTPsCPqA=
X-Gm-Gg: AZFdTZcI7PFfh8f6lLrFAh0p48ImLkOIUBi586JL2c0yAb1PTxyhLSVdhUSr9s57N5r
	PVq6GHwytgwJ3xNHG21WwdnVDorHBDuWJHnelhJwYIJWSnxsv5MMyITzK++eOPzLWL6m9IJZFxH
	eVeJH/ScESFxn6b1te8T91Z0BPq3hRqQCc3Rwr/4w5iZtrjKMnCn7bTYBGrsW3d6MR+26vMDZ66
	i7r3N0qCLSsqXkN8awPExwZJ5kM/nW0C6prrk2Qy2y5965FkkHgK50R6LklTjffdqJx9p6TOXpP
	Z/khFhEwn4F5oC/9y9RHTW8KEAQhk6ONA403Sgmr7daXGr2ohAZvP7SuUoA+XxmLJ7jk9s9YZYZ
	/PA5/u52CmQnA+Ky0f35kEzzQCUvJ6eKcp2iOaSB97lYxTogMv7quJC3T3jh7WE1r2RbLy+BolS
	G7wjk4n8fY50nts+SVAA0tyLEjZLXeY/ysOCkgF7tR8sG+1MlwigiRTPttaV8dGp3rbKfOuJrCq
	dA+Oz+VJ2C8JfMYY/ZIEZOrUDrBsQC5RcT3etneIRDfcla5dXbotX0gb2p7tk+qsqlWklylWWiv
	iL4dGEItWZa6m3Hf0DnvHME/ISHu8Fe7nmVMbbRhi3s4B4ZANckY4j0c7+kPP0cH9/sCe6uzf1o
	KADnH8ylb6fzI2pb/0+O0cKmz913a00X6f2MxS0s=
X-Received: by 2002:a17:906:c10b:b0:c55:ce7f:e2f7 with SMTP id a640c23a62f3a-c59ea7ef541mr1582266966b.13.1798627402204;
        Wed, 30 Dec 2026 02:43:22 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:21 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:20 +0000
Subject: [PATCH v2 15/15] scsi: ufs: dwc-google: enable AH8 controller
 power gating
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-blazer-ufs-v2-15-e7a333deffb9@linaro.org>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
In-Reply-To: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_024324_184221_E1DD46C8 
X-CRM114-Status: GOOD (  11.03  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable host controller power gating during Auto-Hibern8 on Tensor G5 by
setting LP_AH8_POWER_GATING_EN in REG_BUSTHRTL.

Because controller power gating in Hibern8 loses submission queue
runtime state, Auto-Hibern8 must stay disabled while stopping a
submission queue to abort a command. UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT
is already set.

Keep LP_POWER_GATING_EN cleared, as controller power gating during
software-initiated Hibern8 can cause controller register reads to time
out on the interconnect.

Keep M-PHY power gating (MPHY_CBULPH8) cleared as well. M-PHY power
gating discards bootloader CDR gain settings and this driver does not
redo M-PHY initialization yet, so enabling it can stall subsequent power
mode changes on host reset or error recovery.

Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/host/ufs-dwc-google.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc-google.c
index bba31304ff62..c91279a1b07f 100644
--- a/drivers/ufs/host/ufs-dwc-google.c
+++ b/drivers/ufs/host/ufs-dwc-google.c
@@ -432,8 +432,14 @@ static int ufs_dwc_google_link_startup_post(struct ufs_hba *hba)
 	if (ret)
 		return ret;
 
+	/*
+	 * Power gate the controller in Auto-Hibern8 only. Power gating during
+	 * software-initiated Hibern8 can cause controller register reads to
+	 * time out on the interconnect.
+	 */
 	val = ufshcd_readl(hba, REG_BUSTHRTL);
-	val &= ~(LP_AH8_POWER_GATING_EN | LP_POWER_GATING_EN);
+	val |= LP_AH8_POWER_GATING_EN;
+	val &= ~LP_POWER_GATING_EN;
 	ufshcd_writel(hba, val, REG_BUSTHRTL);
 
 	/*

-- 
2.98.0.rc2.307.g244b56dba8-goog


