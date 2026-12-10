Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90077606A338
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y+NzFMfx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIYRmUmD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=; b=y+NzFMfxqBK161
	wyA1EWE6F20NrHlzQqC0klLkXK/uKaGGWziqSdFrCUqjCZGHh+MFYe3Cl5k+9E9jAH7kdKIebTB3O
	YGIx6fLS2MfgzTrxhK6RuEY9sWBt2cG5tuac88x4Ruo711b5N3GGA20L+EHGlxDwbIcWGZEUOAwm2
	/xXOWx+1YuZ5n97Ed0iuXPHuhDwz1ihpEgP8/qODz8gdZbvmawI2theeIljqVYiqaNvLIpzU7KQf9
	zrnp/Vr2A2bVqx+YVfrncbfE877UqHNOOBqbWs8wNj+hvSzITJIJq5cds7+l1dCAIP/aRZwSqbXX2
	u4YRNxLAZivhPLR6cqFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdMX-0000000F0UX-0iGF;
	Thu, 10 Dec 2026 12:35:05 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdMQ-0000000F0Nr-2MNr
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:35:01 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so534831f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 04:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906097; x=1797510897; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=;
        b=lIYRmUmDQG2UErMTPbhaRdtPzDWRLD67EDwJ0wFWlDTQ+Evd9xZjgvJz25JbbYz7rz
         Lf2WclkMm1e9T1Z0WDblQuO3Jv6xpBQQdUWQKzdEeomQWSrO/DShTcFa3AUEihdxtBiF
         3DcPtDq+uP6v5wI6N+XwdK7u2ucfxGt/dqHsSIg/DlxrKLKCWrIEsDWpm1HryGHT04Os
         0V1gIkigZJo3/rumi+35rfWAU7ZbXpsss03nPRzXxq0z0laR3FJwR6k2SNAa3hj8FR1o
         7UJL5UeofUU7CE86e7Q0/W4Qph2FBYnJ98tBWUUiBZF2MnJKFfNeAXJ6l1j2ll1vTHBW
         yrYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906097; x=1797510897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=;
        b=gaomIe7MxljDrPdSRZZ75u8yfuOhtq3t4fArv7SaPiUveJp37+58MQVUljbbNTLZae
         l8tZXWrHl8sswhZU9kNJaAjuP/cqPOLIuo32P2v/uiAne6nEZ8zUa2utCLpLqu5EYZJm
         eStw1eouU5kW6FjckQJUQMPzn2+QqixaHyzkxJxpMlCBx2RpuiizQ5eCknXNSQBRPEx4
         /kY+DgxrknGodWBrPgblUSRIM1UzaqOFBvQiY4T0VBlTEBEc4uMxywMbGW8aLhu1FHs+
         rqhfm+1bHX3WO9NnKfkVZssOTmY+5LJczD9WHuEFeBVALYozpztzoMWSFDxJaf9ShWqS
         Wrsw==
X-Forwarded-Encrypted: i=1; AL+hErHVdiNQKZt8wfsaUETN7sVkpy6biKKsVt1E6mfsyabhXXcL9LFBDI5tOtPDmzwHozpWcnCgDFS293FfBAncRI2D@lists.infradead.org
X-Gm-Message-State: AB4q+uGR9nbMtGXtidX4/v8HeZA94HqLh9PUAtNpfzgM0C0JrefRYwgO
	KDGG3lEwsjDH+8JpBo6lIHrkF0kLTOPOsCyplwNsaEshzv4g15PKtgwH
X-Gm-Gg: AZFdTZdi10KpaFQVzOZrk8NGh9nvxbP72UqT+U6lomxYakVBdiy2aJ1YA6PpscpBCgZ
	wQkj0xqBTXjbOTDN5K/Q2/aAxHnydxYSyYT18/M/ELLWrCVii9aGxWS8E5f7ZsE9YlvmoYN/Vvc
	6hNyAQpvIEDMQSkcZsAq/nzqEWpZJ8q01FQGAx9cFi/2spCM0+a8GpH/dduCVs0ZHfj38hWr8QT
	npMAMq6Hz0FPghyZF20/AQ8hhuM6Phe988470aGBxANaDurNe00BDASbHG+KQjfibKO/MIqLhSh
	ff5nz3w91sKxh9Z7yLL5U+8x0Tha4OxWswl/ctd1xEZSgu538+JOaxjg0CvBOBWbYXdNF/gB7zh
	pHbh2eeGE7JSN/WlY3wfKHOZQOAKHtakIVQDQsZAAVq9aPzkmjKKb+L//xWwGtzlUpGu3rnZn5H
	sudH6Pmnr7438VmQJPT4NsQJGP9wNsO2gsqHPkhvXqRm8Lw87zz/GbCP+OXjmE4Y9EEiVkhOAtA
	gUZtMSU2urzByKhRhuLTIkEFSvlBXOgX7Ls7zq3XDmRBI4SvsYw/XV9ZYkX9fRnhPPL0DQKuYkX
	VCAxqxwGqdataoZ4oe4OaJ/KIZKhv8xr2nHidj3YvyrllJI7nurSAEGyimc3EYhHMYdejnt0zfc
	zlAs0N6LZdppYOhTy+M7yjykq0+UskRjisg==
X-Received: by 2002:a05:6000:1849:b0:4ce:4963:cbdc with SMTP id ffacd0b85a97d-4e04737d854mr10512510f8f.17.1796906096649;
        Thu, 10 Dec 2026 04:34:56 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.34.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:34:56 -0800 (PST)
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
Subject: [PATCH RESEND net-next v25 02/15] net: phylink: keep and use MAC supported_interfaces in phylink struct
Date: Thu, 10 Dec 2026 13:34:29 +0100
Message-ID: <20261210123444.1105789-3-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210123444.1105789-1-ansuelsmth@gmail.com>
References: <20261210123444.1105789-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_043458_652675_551BEFEF 
X-CRM114-Status: GOOD (  18.69  )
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


