Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7A5606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 19:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2DRjbU1U;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=qXDwUPsm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p437nV9H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=; b=2DRjbU1UHc47+5
	9MGxOOTdE7kbeZBFPD9fIkoqckmDyJZNP2Af0DeTLHR+UZpdxQh5iMOS8Ea1OpeSlad4MBzX9c2gH
	PguoAoMxnnh1GrVJFE8sD55SGmkvefMEKjsE/ktJrzPpRzKadkWdwQnm5at3cDcPTHH7Rsx1z3AG8
	ikag+1u0Hbwx+Oy1SNpc2uZBBQr64rriao8SOjyg+NxXpunJkMyNFiHCLL2ZJMiYhH1kN4LUorilF
	EJMAcp9F2qwRSwl7kxzefWEcTattvJjLdQREBkrxHcCt1QpobnYSjuvZ/GaR6Qbh9y9G9In8wugya
	toFwmP5qKm5zVrEbwTSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNJm-0000000D6y0-2eKA;
	Wed, 09 Dec 2026 19:27:10 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNJh-0000000D6rZ-2D4t
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 09 Dec 2026 19:27:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:
	Content-Type:Content-ID:Content-Description;
	bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=; b=qXDwUPsm0MJNwmqN4FCRc2FQhu
	QwF03Bt0lqtu5ugDX6M6GU9qnc+ePe1KazwQ7VYtOvZtT9OMl84P2RSyc+tcfm2ixABFlEaQgfbzs
	qYKwTz7PKvV3zhqoDRutqx1WTyS6bijhp3FnosOVUPDDLm4rKV5OhK37G7HJ6P/y0ObNZfgrTkp1B
	f8VEWkGgWB+98xvLzwHXunof2AINntqIpuLmsQc4ZWBIi5KUoY/0PKPmf8v/Bv3bxH+baeOXt2Gm4
	bBy76FNys5r4C0r/ppIsIeDBnYS9mp8Z5zstu9BuAfEk61cwYhZGhT5gHnGFi6Sa4eY2V39kd53MU
	BuMbeVjw==;
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNJd-0000000126k-0uoE
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 19:27:03 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4a358881793so892084f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 11:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844419; x=1797449219; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=;
        b=p437nV9H7DxNx9dPBupSZhxOibsBJGO9Rf/vdbc9QJUT20eWXOxLMBZX7Y9uT0kJkR
         fQ12j8XPg/vZuujtNjPa+dnTEj2KNq2KU7aMIumuBMCdhXi7eKw/WyEnkAiDtKEMLPYT
         18L7Wek8/r2XDVRQYe5U2PMQBnrDckAFTrSwatdg88eprMzBh4jTFBNJ/gOW4KQzoYGI
         xHKQ9Llo+RGfeLKk3BnbTOqqQ56opavzbOF1mrrE90ahATQyFL+G62EfGD7089CM8tdl
         9tWlFbd2cXT+50a6ngs9DFcPjYpuVy5bYdKanwMh2se9w2UhbgNS3vU+acEeft+ENvmU
         4J7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844419; x=1797449219;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=;
        b=OAV7AtY6SxQQkurHFFjV0FtzIR5Y6cwYPY7WssRla2Mj1RzbpKBdG8VIUhYjNWQG6A
         75pn/eRruAArygNStHA8KAMozOAyvFgqL/ctf9EKQkAigyejY9sTve3pKzGKNhZzv3ww
         IJDep91BSO1ahQwSGynXpPvePdVw1Gsx3a1rb/UMSwDyJV7qoDJA/XreKsCzJ7I8BSx8
         wRi9RutWi8DqP6Ee+T1UQ3NS8ev1iTnzlOohBR65Aeq1ieViloMX/5rfSdrziiBN2N6P
         82xFsChR7ArLqk/9zvNIy2gRK/G628utWHNZNSR8pFd0A5mROtsMHm4PABDnS1aCdx+W
         Lr6A==
X-Forwarded-Encrypted: i=1; AL+hErHF6ncl7dx1fSs/MusDpaApBOuKhSJOXe2tlGOE0x0buzj6pfC8rbcLElKwuMjtx+qDgSuBnLBp6I6CdWZ9oA6O@lists.infradead.org
X-Gm-Message-State: AB4q+uE6e4ecpSMV2TBK+CJ6ZDT/FsYezi6d9FHK41Vcvr91RZvgQzBb
	K4I/XE6K8RtOTe63ETq98htbo6bOTnCzspTrkP4vJcKxj6xkvEXiIod4
X-Gm-Gg: AZFdTZdGkdvplUnjJpzEPTR5V2vpeXOam2Sdqxbj7Lz9mZGfkeTvAP+lc3/QvIqahqu
	qFc1WR9QADVPQVZ5rek/i/AnjjI8KiB2eJsShQPnrhmFUuqBJZ9VTdo+wbm5EkVouC2gcY/9IJX
	M29cGOXpqpFQ1w51rrl6wfQrhNBhh9TAXnLMTg1uj8sy/tEiXr1fpJgNnEnNKSkliWzUjUV/PN3
	cYzeY3T1+Pepttg5+3r7oJ4DliYleGa5VLZR5lHMOx7qFBaDVSm42oO+qDX901UHYsy06G9zbEh
	B9jFsWaexy6Dh3GVwl01fvKYbJpw6ePT+QwDuBgtEZxMo19Wl+wQUT4UDDgtA/JqVrAuf5rEFY8
	QJX7Sn2wFson8u51/FV0gkTi9gPL4FteJCt1ObWfStpA0Jr6pbl6Zr9XLmXXDI7NmoOQJu1VZDk
	RPKlLLgGmOALey8C5IYJ11CrNOLTSy0dYsqFoo08/+KEi/WfJKZNPvbVBo5GCtNstkYtNyqDFZN
	FUuCDTRDWZVtGy6FtK9CKEbZukWMqIzh17/BhulWEQ7NYcpl38okbmoSHsPXgWpKH/GsE4/ql3C
	XND5jzWq+abOH2QG7nVd0d38OD5A9NZN9/G2WSWbINu1egDWpoZtPbRAuCdX0pInd8hXdHZMgPT
	D7P9M9bIDqH/fKw090DqTdkkdQQaLKMbJhv4BPSZxtFs7wGBe5Lc/7JU=
X-Received: by 2002:a05:6000:238a:b0:4d4:24e9:68de with SMTP id ffacd0b85a97d-4e04dec2f72mr6896406f8f.57.1796844419189;
        Wed, 09 Dec 2026 11:26:59 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:58 -0800 (PST)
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
Subject: [PATCH net-next v25 02/15] net: phylink: keep and use MAC supported_interfaces in phylink struct
Date: Wed,  9 Dec 2026 20:26:26 +0100
Message-ID: <20261209192644.816952-3-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209192644.816952-1-ansuelsmth@gmail.com>
References: <20261209192644.816952-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_192701_405254_F264F2A2 
X-CRM114-Status: GOOD (  19.55  )
X-Spam-Score: -0.2 (/)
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

Add in phylink struct a copy of supported_interfaces from phylink_config
and make use of that instead of relying on phylink_config value.

This in preparation for support of PCS handling internally to phylink
where a PCS can be removed or added after the phylink is created and we
need both a reference of the supported_interfaces value from
phylink_config and an internal value that can be updated with the new
PCS info.

Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 479ae87d2daa..d45fad53dc19 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -66,6 +66,12 @@ struct phylink {
 	/* The link configuration settings */
 	struct phylink_link_state link_config;
 
+	/*
+	 * What interface are supported by the current link.
+	 * Can change on removal or addition of new PCS.
+	 */
+	DECLARE_PHY_INTERFACE_MASK(supported_interfaces);
+
 	/* The current settings */
 	phy_interface_t cur_interface;
 
@@ -636,7 +642,7 @@ static int phylink_validate_mask(struct phylink *pl, struct phy_device *phy,
 static int phylink_validate(struct phylink *pl, unsigned long *supported,
 			    struct phylink_link_state *state)
 {
-	const unsigned long *interfaces = pl->config->supported_interfaces;
+	const unsigned long *interfaces = pl->supported_interfaces;
 
 	if (state->interface == PHY_INTERFACE_MODE_NA)
 		return phylink_validate_mask(pl, NULL, supported, state,
@@ -1818,7 +1824,7 @@ static int phylink_create_sfp_cage_port(struct phylink *pl)
 	port->is_mii = true;
 	port->active = true;
 
-	phy_interface_and(port->interfaces, pl->config->supported_interfaces,
+	phy_interface_and(port->interfaces, pl->supported_interfaces,
 			  phylink_sfp_interfaces);
 	phy_port_update_supported(port);
 
@@ -2122,6 +2128,9 @@ struct phylink *phylink_create(struct phylink_config *config,
 	__set_bit(PHYLINK_DISABLE_STOPPED, &pl->phylink_disable_state);
 	timer_setup(&pl->link_poll, phylink_fixed_poll, 0);
 
+	phy_interface_copy(pl->supported_interfaces,
+			   pl->config->supported_interfaces);
+
 	linkmode_fill(pl->supported);
 	linkmode_copy(pl->link_config.advertising, pl->supported);
 	phylink_validate(pl, pl->supported, &pl->link_config);
@@ -2253,7 +2262,7 @@ static int phylink_validate_phy(struct phylink *pl, struct phy_device *phy,
 		 * those which the host supports.
 		 */
 		phy_interface_and(interfaces, phy->possible_interfaces,
-				  pl->config->supported_interfaces);
+				  pl->supported_interfaces);
 
 		if (phy_interface_empty(interfaces)) {
 			phylink_err(pl, "PHY has no common interfaces\n");
@@ -3077,12 +3086,12 @@ static phy_interface_t phylink_sfp_select_interface(struct phylink *pl,
 		return interface;
 	}
 
-	if (!test_bit(interface, pl->config->supported_interfaces)) {
+	if (!test_bit(interface, pl->supported_interfaces)) {
 		phylink_err(pl,
 			    "selection of interface failed, SFP selected %s (%u) but MAC supports %*pbl\n",
 			    phy_modes(interface), interface,
 			    (int)PHY_INTERFACE_MODE_MAX,
-			    pl->config->supported_interfaces);
+			    pl->supported_interfaces);
 		return PHY_INTERFACE_MODE_NA;
 	}
 
@@ -3961,14 +3970,14 @@ static int phylink_sfp_config_optical(struct phylink *pl)
 
 	phylink_dbg(pl, "optical SFP: interfaces=[mac=%*pbl, sfp=%*pbl]\n",
 		    (int)PHY_INTERFACE_MODE_MAX,
-		    pl->config->supported_interfaces,
+		    pl->supported_interfaces,
 		    (int)PHY_INTERFACE_MODE_MAX,
 		    pl->sfp_interfaces);
 
 	/* Find the union of the supported interfaces by the PCS/MAC and
 	 * the SFP module.
 	 */
-	phy_interface_and(pl->sfp_interfaces, pl->config->supported_interfaces,
+	phy_interface_and(pl->sfp_interfaces, pl->supported_interfaces,
 			  pl->sfp_interfaces);
 	if (phy_interface_empty(pl->sfp_interfaces)) {
 		phylink_err(pl, "unsupported SFP module: no common interface modes\n");
@@ -4206,7 +4215,7 @@ static int phylink_sfp_connect_phy(void *upstream, struct phy_device *phy)
 
 	/* Set the PHY's host supported interfaces */
 	phy_interface_and(phy->host_interfaces, phylink_sfp_interfaces,
-			  pl->config->supported_interfaces);
+			  pl->supported_interfaces);
 
 	phy_set_upstream_port(phy, pl->sfp_cage_port);
 
-- 
2.55.0


