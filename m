Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D290D606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 08:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MN5Av++X;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m5Y+Kwpu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bhJlRDHM+PdSR3rULkBq5sjmkbjE+2zSm9dqHqYDrHQ=; b=MN5Av++XlfFq5GETkB//LNxMSo
	E/2zk3S8e2bkK11yV8ZDva67b+48U4nO1dhnXLNR8CtYplALJmV28ES5pj/HSgm5F3YQUF/A+FgIl
	307LjYQZ5V1V4ezVUu7dKxE1aqodu8Slloi6brnyUDLXihfcaTwlCSoFRbW4FZRNO8jA3YH3/UvKV
	VNZ1ZZjifeAWakr+03zGo9qDzgvYni7Veop7pD6TcY/jC0SzPC1Ut5+wi5y862wF8InaTxH3+SnkN
	JMp62aRjfDciEOdBH/z9xH8hjDwQi6hAGLp2rpPTlHt4LtmVMsq/p41dlnkuxhSdh/eCmAdWM3Z21
	4RdQUWZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTen-00000004s2c-0wgS;
	Mon, 07 Dec 2026 08:01:09 +0000
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTek-00000004s28-14Fb
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 08:01:07 +0000
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3b0e0e65adbso1384223a91.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 00:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796630465; x=1797235265; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bhJlRDHM+PdSR3rULkBq5sjmkbjE+2zSm9dqHqYDrHQ=;
        b=m5Y+KwpuZ0DeqItkFMxy2LLfhj868ris4hh+J5IbxrAJWUoDSXlRkyJwec/XlNrV+w
         sZ0u8ZiTKaic7PPi/0N6/ss/ol1EqOqHu0T/guZGCVpeMhKHxBXeWxgFkvlsw62JXzIH
         8yp+f6GYY1vrE9bd2u0S1mcjhyM9CXAnfr+1cxfRrR8d94SiaXG9SqenM0rntDdFR7Zd
         LYyTJaheDLBoBMLQ+0qN/XdTqiTHwfGs0KuN07nt2BgPafn0EK1laeMOb3vCs/YiaAIQ
         j2po0otOzqcB/VbOxJ7kwA9ddUoAGPJ8tBNpxLteQOmlW3UvUh0BCT6BZk2cgWvrTmwm
         Mo1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630465; x=1797235265;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bhJlRDHM+PdSR3rULkBq5sjmkbjE+2zSm9dqHqYDrHQ=;
        b=p2Ap+J7C+FST5Q2h6ScJPamF/sPDsVH1CJr+ut4J2OBGlpEyTfMTQxB39D43uhgppI
         +kGjKg4QUR/oUmtnwEX5iOvtjXxZMlD0UIZf0lmTIk8aB0PKwNlhJ+/UfzKke1cQXHMJ
         VmjVeDZNJOhpQUpMf2smMBfuH5PxS0iqJKmdJbouTfyqpDfapWjy7a9k/7JUR5wiDktD
         RvNYz84ZX+f31j8qucyGQk+rZ/HmaNr0qWrHSA33gFOC5IwAKXlRiKDoTGgnrXDKx3OD
         nL75D5LRvN9X+zvcZ5b0TFlhQfglnxys+DBS+uuqXRXzgA52ls/YY77KE1afOz9BED+0
         I50Q==
X-Forwarded-Encrypted: i=1; AL+hErHgjxVs7tcoCpQGvTVX8BxaRo54atJFiOwATdRwBsfoylJM+oevdyuDEz4cmm7H13AXUlkt7wOOI/z9RAsNc5rW@lists.infradead.org
X-Gm-Message-State: AB4q+uGOZ3VrwYZjxfpuLEjxvfw7HB+F807sfhgBZ7CGNPE5VJQpEcLa
	syfj9MCFIOC5EaXRmXb8d2O68YWW+UGEog644HDmrZfDldPCAu2SrNJM
X-Gm-Gg: AZFdTZcl8hfExqfOtjihF46vmU5ua55oOEWiV+/mFIJO4Aao37Jq/9sMv5jqu4ohHRB
	zgND51TxoN68fSZK/P6hSXVKw/yxwyVH67uhH4bAYc4ZmZn5NOHjlIswOuvjcuG8XOaJdh6nVj6
	peq+9suKJSEI/Ax/mDAKZlbGx6p+jF0bL85/7yvsEtSQ0N8Cgfor93IXe8Tm3sZJZtRNSgviCps
	H7NEurYYVuXoxNjYsj7O2MS6NstcO+08kxM4YpzuWlstVibpsrthf7XmIobrB44DbZw6XyiEway
	UQUndgfJPnS/0K+LNT7jk9FEjILZHs6bFSoiV0+7F505lDcrb0oFHh67IGRi3ZIqgroXUG+0JZ8
	xuxZwgD8gQcW0tISUVUcWoQ0FNs/K/HcnWZz5dRUL1t1RrKmWU8pfjoJDZTwsNTNf4BTotUbCRf
	WouuDKhcLjChFHGt+aHqPm2UUsjph7F8F3wkWDTiSPWOe1VZc0cGpaLVCPPfVxDvaSM3DwJkrJh
	+mbd3ArRD0XUiTFxKBw7qTt1mMliO76EsT7eYLyBiiV6YR3kihAQooJMGuB+c/zDhML4k8b5kD/
	c3NPidlT4dMYvz+Av6sCo+LdqAsQ
X-Received: by 2002:a17:90b:390a:b0:3b4:1bf1:9894 with SMTP id 98e67ed59e1d1-3b5e0639662mr8618229a91.33.1796630464744;
        Mon, 07 Dec 2026 00:01:04 -0800 (PST)
Received: from server227.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8dfb3cc7b48sm3101584b3a.46.2026.12.07.00.01.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:01:04 -0800 (PST)
From: Zxyan Zhu <zxyan0222@gmail.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Zxyan Zhu <zxyan0222@gmail.com>
Subject: [PATCH net-next] net: stmmac: enable the XGMAC CSR parity checker
Date: Mon,  7 Dec 2026 16:00:58 +0800
Message-Id: <20261207080058.1529334-1-zxyan0222@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_000106_320879_A398293A 
X-CRM114-Status: GOOD (  11.92  )
X-Spam-Score: -1.9 (-)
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

DWC_xgmac protects the safety-relevant control registers with parity:
parity is generated for each write to the protected CSRs and validated
on application reads and on a periodic safety read.  A mismatch is
reported through the CPI bit of MAC_DPP_FSM_Interrupt_Status, which
the driver already logs when it handles MAC safety interrupts.

The feature is selected by DWCXG_ASP_ALL, so it is present in every
ASP configuration that reaches this point (0x1/0x2/0x3); the EASP-only
configuration (ASP 0x4) has already returned above.

Enable the checker by setting CPEN of MAC_SCSR_Control.

Tested on XGMAC 3.10 and 3.40 cores.

Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h      | 2 ++
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c | 7 ++++++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
index 1fd501728b18..db6616222857 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
@@ -174,6 +174,8 @@
 #define XGMAC_TMOUTEN			BIT(0)
 #define XGMAC_MAC_FSM_ACT_TIMER_TMR		GENMASK(9, 0)
 #define XGMAC_MAC_FSM_ACT_TIMER_NTMRMD		GENMASK(19, 16)
+#define XGMAC_MAC_SCSR_CONTROL		0x00000164
+#define XGMAC_CPEN			BIT(0)
 #define XGMAC_MDIO_ADDR			0x00000200
 #define XGMAC_MDIO_DATA			0x00000204
 #define XGMAC_MDIO_C22P			0x00000220
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index d5bcbd6dfadf..3aa61e37a9f2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -889,7 +889,12 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 		writel(value, ioaddr + XGMAC_MAC_FSM_ACT_TIMER);
 	}
 
-	/* 5. Enable Data Path Parity Protection */
+	/* 5. Enable CSR Parity Protection */
+	value = readl(ioaddr + XGMAC_MAC_SCSR_CONTROL);
+	value |= XGMAC_CPEN; /* CSR Parity Feature */
+	writel(value, ioaddr + XGMAC_MAC_SCSR_CONTROL);
+
+	/* 6. Enable Data Path Parity Protection */
 	value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
 	/* already enabled by default, explicit enable it again */
 	value &= ~XGMAC_DPP_DISABLE;
-- 
2.34.1


