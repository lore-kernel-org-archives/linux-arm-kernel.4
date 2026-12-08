Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A36B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 13:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fy2aF8bY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sej1TikL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Vta4r85+J1pa20RCwZc/GQvuoyca/903272l2BcRjfY=; b=fy2aF8bYfE2JHr
	QLQ/Zpt1RatXqiU3HqnSK3B+4LZIN/wIQWtaEZAb/73qEfAD3MAOR+X3TT4cKSNf5YFIFOjx/GZi/
	3PYv/T9e5az3I2Q9XXTk5+XwZTMh7NFV8NqmnDL6siGt4pkcDTS4qH8W4wF1//4d2C9t906A/VMix
	F3gzxYSaa4J0HgMdwIPtqrsqWtl2TpYB95SjanahBfF0HR+l97x4fJNilSOOJG7C1paCjYO4zRBmN
	K02CAnkhG61Glqw5zZWc8cvrKYpxsXeu9FERGVHLVu4+fLsTr9+G5zwqv9pgblM5CQZc5FoAQ3fGr
	3LXioHny58rT4pmI+vcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavbt-000000098JQ-0Orm;
	Tue, 08 Dec 2026 13:52:01 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavZs-000000097Ti-1dUz
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 13:49:59 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so3038178f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 05:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737794; x=1797342594; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Vta4r85+J1pa20RCwZc/GQvuoyca/903272l2BcRjfY=;
        b=sej1TikLu3QTW3G4iUw6whABMtKeX7Md0MmJzwhBE11TaI1V7p3TmYW+XHWYc/q/kw
         8Gc30biPUpe01QWZV2/1X5bgISNSF2O6od7kgGsmMYoDh0bcRyMbXw5VItmB0KyLORn7
         bfFtUj6SUBbT5i/wCjN6wz8h/RMhfknHkLiniOEmFFFRoXBSS98naeKsM/P8MHWu5No7
         tUPm4pPn0hHSKkKqgntIJu2J6zOW5OoGcXH7uenpUxW5j/ikLAkJiV/jdIppmt8xwpcg
         DEFbADZyrNy/zHA1FpVlbAEZcjvjZZ9UNAfhBPQUQ1Jw51tCqon9k5BLaEBXPwvq5gmg
         bYsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737794; x=1797342594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Vta4r85+J1pa20RCwZc/GQvuoyca/903272l2BcRjfY=;
        b=Ix2vD6fMG1QMksRVprrjMEdS2YeBK1i1MlkNDNntdmTbhy9hlDcYtroFpUR250btL5
         Xp0cr7SNjE0qVhQ7qdo1kk63Km/x3eVIEVnJGpR0iGZ5KnygceLowBaOP22gLJ4cQpFP
         252EhbvGLstfF/23mBx3C7pd5LdbSTNGKr0VrHbANMMyhuyxQdR0U2xFt/Do9J/eLEtn
         27RlJyiLt0Kbo0Ubl9UcDSmf5flDXkBlokyeFLvamXecvlz+p5DWRu/ooLuJg6+WlESh
         qlSvFAW02+imuOAJOxiv9KSx7hgGBXdcY9jd/8aSM14ggtXQokWrYOYNBdu0ibvlhi8C
         DpDQ==
X-Forwarded-Encrypted: i=1; AL+hErGgypt9GCR+5OWQNrgAvO0dBBVGUipmPvWIKghtYwMofZVKAdPN55Ea0CXJ4EwgfH+GfS6fLDS+wNIrQBEJwPiV@lists.infradead.org
X-Gm-Message-State: APuU4Z/YNXgCyY3JYCYzuINyZKlKXnQv6mM/frVOM+dL2sDo1hNJwxHK
	qpLLKtQzYZUPsHb8nXr80CohKJ0nARtzkuZBMl2Rwdpjo4l67YySVRVq
X-Gm-Gg: AZFdTZclrsCtWIhX914AUhDH+ylK4OgoHhQWFoS53uyRyerrMTt0Ztb6z1bqQYceKaI
	wOTuhpgEFo6HqevXpF8U4rrwkIdrj03seKGhe9ciLJMRzRLCcxA+KR1zY7QcNCytal/nGryZp+z
	IbnaajbqEb7N3FCXLVxCesncoPEzlYOt+XvRCw7lAkU47VdH5vSanB+k5dPz5w5SKcvC/CeULH3
	NtBZvJ1eFFG8zgkjVsipNrjOMaUeVAeJ5RnmsBt5fZ5s+dC0E7tUxIq/DCDQ20b2pWRP1xXmlVB
	T5snhP+nW333iytXJ/+h2U+soYkqxiKaqvig+XGKZYgDMn/9qKOiipSffZDZGxTh9r+rC8Q77dI
	M082hShqaz89VIqMT9M9WKZF1NHolKLXk7fstSASwE07S4AZYnHj8H60+oIkmenNI0NwT5x6KEC
	glJGL5kjgyXQhT2oNZFNk/slpqD9FrhARekrJkVnhwk3L/mhybSJZc87aZsYMAwZvNVh8RgBnW9
	reIQCMkiLQ80w0ccYe8+ECcs3v4eUFTton4G9XCP7vk2WW0bBFyJw4frsDZZaxmQhKWzwt5Wjm+
	JWByElfJP/74HrWGQGpWTys4v3eCBRmqaNInvX4++ot/zaVO6AEvbRL2zBuQdVkaqi+XELthsX+
	iy6rrVelFE9u0tYujb5Q=
X-Received: by 2002:a05:600c:848d:b0:4bb:7007:4a5a with SMTP id 5b1f17b1804b1-4bbeb8d50f9mr278124595e9.23.1796737794315;
        Tue, 08 Dec 2026 05:49:54 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:53 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	llvm@lists.linux.dev
Subject: [PATCH net-next v24 12/15] net: phylink: add .pcs_link_down PCS OP
Date: Tue,  8 Dec 2026 14:49:06 +0100
Message-ID: <20261208134922.236684-13-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208134922.236684-1-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_054956_521364_78FFC7C8 
X-CRM114-Status: GOOD (  15.44  )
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

Permit for PCS driver to define specific operation to tear down the link
between the MAC and the PCS.

This might be needed for some PCS that reset counter or require special
reset to correctly work if the link needs to be restored later.

On phylink_link_down() call, the additional phylink_pcs_link_down() will
be called after .mac_link_down to tear down the link.

PCS driver will need to define .pcs_link_down to make use of this.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/phy/phylink.c |  9 +++++++++
 include/linux/phylink.h   | 12 ++++++++++++
 2 files changed, 21 insertions(+)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 1a0fa33c4368..a1bca2b1d087 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -1382,6 +1382,12 @@ static void phylink_pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
 		pcs->ops->pcs_link_up(pcs, neg_mode, interface, speed, duplex);
 }
 
+static void phylink_pcs_link_down(struct phylink_pcs *pcs)
+{
+	if (pcs && pcs->ops->pcs_link_down)
+		pcs->ops->pcs_link_down(pcs);
+}
+
 static void phylink_pcs_disable_eee(struct phylink_pcs *pcs)
 {
 	if (pcs && pcs->ops->pcs_disable_eee)
@@ -2025,6 +2031,9 @@ static void phylink_link_down(struct phylink *pl)
 
 	pl->mac_ops->mac_link_down(pl->config, pl->act_link_an_mode,
 				   pl->cur_interface);
+
+	phylink_pcs_link_down(pl->pcs);
+
 	phylink_info(pl, "Link is Down\n");
 }
 
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index 9ce66b034437..d53319e67f77 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -531,6 +531,7 @@ struct phylink_pcs {
  * @pcs_an_restart: restart 802.3z BaseX autonegotiation.
  * @pcs_link_up: program the PCS for the resolved link configuration
  *               (where necessary).
+ * @pcs_link_down: tear down link between MAC and PCS.
  * @pcs_disable_eee: optional notification to PCS that EEE has been disabled
  *		     at the MAC.
  * @pcs_enable_eee: optional notification to PCS that EEE will be enabled at
@@ -558,6 +559,7 @@ struct phylink_pcs_ops {
 	void (*pcs_an_restart)(struct phylink_pcs *pcs);
 	void (*pcs_link_up)(struct phylink_pcs *pcs, unsigned int neg_mode,
 			    phy_interface_t interface, int speed, int duplex);
+	void (*pcs_link_down)(struct phylink_pcs *pcs);
 	void (*pcs_disable_eee)(struct phylink_pcs *pcs);
 	void (*pcs_enable_eee)(struct phylink_pcs *pcs);
 	int (*pcs_pre_init)(struct phylink_pcs *pcs);
@@ -693,6 +695,16 @@ void pcs_an_restart(struct phylink_pcs *pcs);
 void pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
 		 phy_interface_t interface, int speed, int duplex);
 
+/**
+ * pcs_link_down() - tear down link between MAC and PCS
+ * @pcs: a pointer to a &struct phylink_pcs.
+ *
+ * This call will be made just after mac_link_down() to inform the PCS the
+ * link has gone down. PCS should be configured to stop processing packets
+ * for transmission and reception.
+ */
+void pcs_link_down(struct phylink_pcs *pcs);
+
 /**
  * pcs_disable_eee() - Disable EEE at the PCS
  * @pcs: a pointer to a &struct phylink_pcs
-- 
2.55.0


