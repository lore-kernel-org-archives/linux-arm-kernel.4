Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4950B606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 06:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L8SBWUZW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FljY1KwP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MyBLBGHONiN06l4Fp4IoYwQYv/hXboAZ0s1oha6VRrw=; b=L8SBWUZWtCTpBv
	aY7285G7oGuNTbDfpPZoaDi7pjpnYqXWapN83EiOzMyRsZpMbyincnokLUmCelUBggIlK7d9ytAPX
	d/+wfs8GVxQ0NqcrIqBY/HbV3C7DimGtOMhIMFwAHQCB/q95nxko1+7AlJ1X/Td2sn6mh+9i/M0k3
	rXAjHZIcZi9tfZrdbaPuFH4ERuPjDEYyaROCTmSmF8Ff+2PAG2MD156+OWlNihA/3V/YucVC2PnWn
	Sj/1HgoK6zPFGmHhl/6/n00me6G5JcPanx949zhMiL2PsMu2Y1LWUqC/0gWVKypC5CZS6yln492J6
	vZlI+HYmwMn1I6OP3+Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdiyI-0000000Cla8-0G3Y;
	Wed, 16 Dec 2026 06:58:42 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdiy5-0000000ClP4-3sJr
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 06:58:31 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so13969835e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 22:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404308; x=1798009108; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MyBLBGHONiN06l4Fp4IoYwQYv/hXboAZ0s1oha6VRrw=;
        b=FljY1KwPJu1M9LK284ilzHEdcMge//XRqdiNxQMSmyRpK++B5LIrzIx6vsZkQTw/YE
         p+KakR2yOjuTKLGrYNDfMtAliYRPGudOvxYT0rRWKe882VYuvDj50nHkboj+qiELj1AN
         qkmNQTUkut2GdBGKNQvUOYgCoYvp6qqUXkzc2soo/2ZYKwD9AOQLVgt81nMSqCnzHwZK
         wWBXWStZ1+AknZLtLb5hM2U7aZaLfCvkqMo3THLKyvFQO2FFcl/cImFsQqERby6nuGnp
         zekILYk6MGepKHZRVX5oxlIimtHsk+SRLSYc1LtrVmqY5b+3o5VDEL1DlBF6m8bUFXhf
         9GoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404308; x=1798009108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MyBLBGHONiN06l4Fp4IoYwQYv/hXboAZ0s1oha6VRrw=;
        b=DEueZTA4JuMSaIvKwQuX/hQSQO6DUxJ4vF2Plal8KALaKFT55C47YUQHpe0rlJxg3R
         H6TkiA7Va86fHebHiltxPTKene8ZWSa4TOE05VeBPkwgm+HMl9dJyLiYGrD/4sQh2X1L
         UJpFgmggvm+lerkpyfWAxBCyX9Z7TE0F9BjJLFjLSH2Ee6UZmCpx/qM+BkyHhgfgiHKd
         u+puYWeDL1X0tg3VpHdcOEvcdl14b+PNOas0haQJoyrmMYq4ZbtS2yhU9IiyBjW7k/qt
         Ghe0Kj/seJJaLwP3lqEXziaczdafWHbVct10eYm7t7ieSUp8HVpm6H5tjpk40SJ6BOiU
         LYRA==
X-Forwarded-Encrypted: i=1; AL+hErGhx7o1MwTvbsOkiJFhmhXrzw2ixf6CWkB2qhN1ttANdaZBbGPb39nEZ22UMhqPHDmwJbzPs0FrzAXw29Ma7X+T@lists.infradead.org
X-Gm-Message-State: AB4q+uF/1hzSxnwBY+qrqZvKVpbJpAiac4eV9UnJ+kf9+wtVIMjWRyW8
	hOsbas/An/ktv+Zt2QUixmloRf6uXXEPvu+Iop2FpraB4Reapt+5gFXT
X-Gm-Gg: AZFdTZfJAIjkCwyLLyKaJj+fLnAP00eDcj6+1pLTO2aS5zmO3YyRjlFWreN1c3ZlQT8
	yiEj0SV1PRBHlfJwwLKpjuL0LsW23A6HSE2iJn815u3joVWjiYncBbaGdLVbh0Azh/6hFp2sNjj
	9OyLCpg2lL2dv8C5xueWVc5TnhJUabe4ZH5uxQWrnMhnoVmBSJ1F7BnNsoZT3jc5lU+UYJQJ7Rx
	kyAsODs78KwaAgNWSUrodA0hYBwnCdhAaa1p+TkwDZyG5jPoJnzqwn6lOLOrVVmwjT4y3xSGNQ4
	bG19FZ1m2Zfs4hJyRjObnjySPNDAbBtCq7kvKBNUyjxDA6Sc765hL2hz/kPsyR2wTLv9F/DTwuT
	PscR/g0fAIKHHrZ2s8+iOFCCZ+JTYD85Py9Ay3byaDIygBAS5WMH1VG67laLHp6/LNrw+8NcUAL
	DWyBV9dmZFyqYQON2fKZRgTreHJBkyyounk90qlcNptJalrh65IN1t6vWyIHzQ+g+0CCTA8OLFh
	FXRwxna0DoxNSGZaOdQlifNRqh6vQTcODXOwX6Dze3KyWCsb4/jMhjA18ltMCzSNdHzlvOFCoOQ
	3fo0Pu/9fdv2uDR8+umDSNSyVGENGXqy9+16xaKvY+60rRXfyNLOEgNy1m7YjudYWeRB7cLcX2K
	PXA4Xu/ealSGHAeV6N34Yq/oXW/kEGCBe1mS95vzly0j6JPl4ek33xt8=
X-Received: by 2002:a05:600c:5250:b0:4bc:3509:a3b8 with SMTP id 5b1f17b1804b1-4bd936bde90mr22997005e9.22.1797404308209;
        Tue, 15 Dec 2026 22:58:28 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm177643475e9.15.2026.12.15.22.58.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:58:27 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	Ahmed Naseef <naseefkm@gmail.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v8 3/7] net: phy: add additional helper for PHY package
Date: Wed, 16 Dec 2026 07:58:07 +0100
Message-ID: <20261216065812.1788737-4-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216065812.1788737-1-ansuelsmth@gmail.com>
References: <20261216065812.1788737-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_225830_002645_D3C7E776 
X-CRM114-Status: GOOD (  24.48  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add additional MMD helper for modify/set/clear and poll register in
addition of read and write. These additional helper follow the same exact
implementation of the normal PHY helper.

Also add a helper to derive the offset of the passed phydev in the PHY
package from the PHY package base address.

These additional helper limit complex code in the PHY driver that requires
additional operation on the PHY package like specific PHY calibration that
needs to operate on a specific PHY address of the package.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phy_package.c | 61 ++++++++++++++++++++++++++
 drivers/net/phy/phylib.h      | 82 +++++++++++++++++++++++++++++++++++
 2 files changed, 143 insertions(+)

diff --git a/drivers/net/phy/phy_package.c b/drivers/net/phy/phy_package.c
index 735806c5bea8..d97e636ee85f 100644
--- a/drivers/net/phy/phy_package.c
+++ b/drivers/net/phy/phy_package.c
@@ -75,6 +75,21 @@ void phy_package_unlock(struct phy_device *phydev)
 }
 EXPORT_SYMBOL_GPL(phy_package_unlock);
 
+/**
+ * phy_package_offset - get the PHY offset relative to PHY package base addr
+ * @phydev: PHY device that has joined the package
+ *
+ * Return: PHY offset relative to the PHY package base address.
+ */
+u8 phy_package_offset(struct phy_device *phydev)
+{
+	struct phy_package_shared *shared = phydev->shared;
+	u8 base_addr = shared->base_addr;
+
+	return phydev->mdio.addr - base_addr;
+}
+EXPORT_SYMBOL_GPL(phy_package_offset);
+
 static int phy_package_address(struct phy_device *phydev,
 			       unsigned int addr_offset)
 {
@@ -179,6 +194,52 @@ int __phy_package_write_mmd(struct phy_device *phydev,
 }
 EXPORT_SYMBOL(__phy_package_write_mmd);
 
+/**
+ * __phy_package_modify_mmd - modify MMD reg relative to PHY package base addr
+ * @phydev: The phy_device struct
+ * @addr_offset: The offset to be added to PHY package base_addr
+ * @devad: The MMD to write to
+ * @regnum: The register on the MMD to write
+ * @mask: bit mask of bits to clear
+ * @set: new value of bits set in mask to write to @regnum
+ *
+ * Convenience helper for modifying a register of an MMD on a given PHY
+ * using the PHY package base address. The base address is added to
+ * the addr_offset value.
+ *
+ * Same calling rules as for __phy_modify_mmd();
+ *
+ * NOTE: It's assumed that the entire PHY package is either C22 or C45.
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int __phy_package_modify_mmd(struct phy_device *phydev,
+			     unsigned int addr_offset, int devad,
+			     u32 regnum, u16 mask, u16 set)
+{
+	int addr = phy_package_address(phydev, addr_offset);
+	int new, ret;
+
+	if (addr < 0)
+		return addr;
+
+	if (regnum > (u16)~0 || devad > 32)
+		return -EINVAL;
+
+	ret = __phy_package_read_mmd(phydev, addr_offset, devad, regnum);
+	if (ret < 0)
+		return ret;
+
+	new = (ret & ~mask) | set;
+	if (new == ret)
+		return 0;
+
+	ret = __phy_package_write_mmd(phydev, addr_offset, devad, regnum, new);
+
+	return ret < 0 ? ret : 0;
+}
+EXPORT_SYMBOL(__phy_package_modify_mmd);
+
 static bool __phy_package_set_once(struct phy_device *phydev, unsigned int b)
 {
 	struct phy_package_shared *shared = phydev->shared;
diff --git a/drivers/net/phy/phylib.h b/drivers/net/phy/phylib.h
index c6e26ac6b28f..73c28183003f 100644
--- a/drivers/net/phy/phylib.h
+++ b/drivers/net/phy/phylib.h
@@ -12,8 +12,10 @@ struct mii_bus;
 
 struct device_node *phy_package_get_node(struct phy_device *phydev);
 void *phy_package_get_priv(struct phy_device *phydev);
+
 void phy_package_lock(struct phy_device *phydev);
 void phy_package_unlock(struct phy_device *phydev);
+u8 phy_package_offset(struct phy_device *phydev);
 int __phy_package_read(struct phy_device *phydev, unsigned int addr_offset,
 		       u32 regnum);
 int __phy_package_write(struct phy_device *phydev, unsigned int addr_offset,
@@ -24,6 +26,86 @@ int __phy_package_read_mmd(struct phy_device *phydev,
 int __phy_package_write_mmd(struct phy_device *phydev,
 			    unsigned int addr_offset, int devad,
 			    u32 regnum, u16 val);
+int __phy_package_modify_mmd(struct phy_device *phydev,
+			     unsigned int addr_offset, int devad,
+			     u32 regnum, u16 mask, u16 set);
+
+/**
+ * __phy_package_set_bits_mmd - Convenience function for setting bits in a register
+ * on MMD relative to PHY package base addr
+ * @phydev: the phy_device struct
+ * @addr_offset: the offset to be added to PHY package base_addr
+ * @devad: the MMD containing register to modify
+ * @regnum: register number to modify
+ * @val: bits to set
+ *
+ * Same calling rules as for __phy_package_modify_mmd();
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+static inline int __phy_package_set_bits_mmd(struct phy_device *phydev,
+					     unsigned int addr_offset, int devad,
+					     u32 regnum, u16 val)
+{
+	return __phy_package_modify_mmd(phydev, addr_offset, devad, regnum, 0, val);
+}
+
+/**
+ * __phy_package_clear_bits_mmd - Convenience function for clearing bits in a register
+ * on MMD relative to PHY package base addr
+ * @phydev: the phy_device struct
+ * @addr_offset: the offset to be added to PHY package base_addr
+ * @devad: the MMD containing register to modify
+ * @regnum: register number to modify
+ * @val: bits to clear
+ *
+ * Same calling rules as for __phy_package_modify_mmd();
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+static inline int __phy_package_clear_bits_mmd(struct phy_device *phydev,
+					       unsigned int addr_offset, int devad,
+					       u32 regnum, u16 val)
+{
+	return __phy_package_modify_mmd(phydev, addr_offset, devad, regnum, val, 0);
+}
+
+/**
+ * __phy_package_read_mmd_poll_timeout - Periodically poll a PHY register relative
+ *                                       to PHY package until a condition is met
+ *                                       or a timeout occurs
+ *
+ * @phydev: The phy_device struct
+ * @addr_offset: The offset to be added to PHY package base_addr
+ * @devaddr: The MMD to read from
+ * @regnum: The register on the MMD to read
+ * @val: Variable to read the register into
+ * @cond: Break condition (usually involving @val)
+ * @sleep_us: Maximum time to sleep between reads in us (0 tight-loops). Please
+ *            read usleep_range() function description for details and
+ *            limitations.
+ * @timeout_us: Timeout in us, 0 means never timeout
+ * @sleep_before_read: if it is true, sleep @sleep_us before read.
+ *
+ * Returns: 0 on success and -ETIMEDOUT upon a timeout. In either
+ * case, the last read value at @args is stored in @val. Must not
+ * be called from atomic context if sleep_us or timeout_us are used.
+ */
+#define __phy_package_read_mmd_poll_timeout(phydev, addr_offset, devaddr, regnum, val, \
+					    cond, sleep_us, timeout_us, sleep_before_read) \
+({ \
+	int __ret, __val; \
+	__ret = read_poll_timeout(__val = __phy_package_read_mmd, val, \
+				  __val < 0 || (cond), \
+				  sleep_us, timeout_us, sleep_before_read, \
+				  phydev, addr_offset, devaddr, regnum); \
+	if (__val < 0) \
+		__ret = __val; \
+	if (__ret) \
+		phydev_err(phydev, "%s failed: %d\n", __func__, __ret); \
+	__ret; \
+})
+
 bool phy_package_init_once(struct phy_device *phydev);
 bool phy_package_probe_once(struct phy_device *phydev);
 int phy_package_join(struct phy_device *phydev, int base_addr, size_t priv_size);
-- 
2.55.0


