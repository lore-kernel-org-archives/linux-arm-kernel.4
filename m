Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DACCD606A6B4
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ac6crGJl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QOpugBdk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+wLEegnbTDbWIWudqnbi1oJtb3bKzBQULaOv2nBJ3cM=; b=ac6crGJlAUUsq/
	jn2O0LnAIxL+HeVq5IGZWc7dWjwsq9rnRG7UH5K43kQ+3v+5IHaK5JXRxDcDDrIPGlPMS5pPAjxds
	U2dmfg/N1bHaAb3Hg8llybXStg0XLVSfK3LmIzKlWRCjEf/wsy/f/OooqZMF5uFdoQ+7m6RrtS+Lg
	VTpKjeXWnBEISgUm/L5pci+QAB1umrBfEU+Pyv7F5TWRR9P+MPSZ3qnhJPKxHii6wQWtVFJOmWp4T
	D+vbu50/EofeN821ljAbqvj1mJiB7ymlynNCsVXHLZfPe4rbovyG+wi0P/szO3E40juBG7cNW3M0J
	2vHGgXLXRQObvTWEq22w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbelQ-0000000FNvo-1gN3;
	Thu, 10 Dec 2026 14:04:52 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbelH-0000000FNkh-1oIM
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:04:44 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so13641625e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:04:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911481; x=1797516281; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+wLEegnbTDbWIWudqnbi1oJtb3bKzBQULaOv2nBJ3cM=;
        b=QOpugBdk14E0pLrSIlAr1TKR2PTbD2uJIrHp/28IlVlYV0TtgL3JgoCmN7mwWxeDJU
         Pu7IeKoZL+9K113nlWeDeVO58pEGkjwSwmuwKPI02mMYvonLcNes6UaZvU+looxVJNUo
         khZwkFolldIKljZg3e5vWD+upQhQF26hcunPC7f8fqsR8gfDwGj9VKnLOVkPVDQMMXKI
         GuRQj9GkpOGhoXe9ideqMMJjSMPvpjSXCl6C/k4t+2+eNV8VlVa61cXG1Vg0Kk7zd8gt
         eZRWRsz3FoFEzltyMRcX/rzWJ7NL0PVweCAIvJM/IbwsCqME5MRe2FK5flqy31eoHi0K
         8B3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911481; x=1797516281;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+wLEegnbTDbWIWudqnbi1oJtb3bKzBQULaOv2nBJ3cM=;
        b=Ov7H8AqiKYPMfr0bpVkTGw/JKQAF9ryOc457FxnxTe+zmoySlFK4pqrxB5OST2JimY
         AEXoYs4f+q2hl8HHlV8w6BKqhTM84J8eVDQ5ADSxsOuFSpKIhXF59gCy1M9qH5unT2gD
         r4EygScvfhIprJT3sscWCKM31ucqnGBCfcUgQhBJmrMAbAJ7JU7DnvkkFo6Lj3ggZtc6
         icxvhnyzhL7MjGrML8TDTRdZJNzT4qshr8UbZkqPMpApcLGb2Kd15K7EYp++JEp6LCgZ
         Q909cVJ2rALARoL+43HlVU9MVN1wlo7VEzNBKUXQNnywEJj/R7Q2GobschipkmjGmT73
         Qojw==
X-Forwarded-Encrypted: i=1; AL+hErGmCK+NSv7QAQlr0WR6fKl7Ysln8m6kKpvdqjekm++Tcb/ZZ/iVTKsyFDFkOIc9beQHu4F+XS8C6a26UTZkZsdr@lists.infradead.org
X-Gm-Message-State: APuU4Z8Nx3Y2KyQRizFBr9AvbAw63nlD1CsNln73x9a1wJXce5YiR50z
	FxMZWRu7EsLTJUIrH5SRN+tRTJh6Of/PTyfbg32XnrwsxNZsmDS7iOl1
X-Gm-Gg: AZFdTZfQcUzUDUvR5XbVeCJyjehlwGt2vhkOd905KzfFcaU6prbFOzrjeyNv/soRYiS
	NsjWtiUh/Cwf9jfIGcyFpPSDjRvNroCF2ZpDNmcmCRHknhX+E7GgL789gqr+vI9oX+Hg7cFaNZ7
	A1HASYvMQzOFQPYspNqNYjHZ/bLO77S61Uzh6TBtSwHP2QePwA/wNE5/HFfr2c7JKSZZAoKkUEw
	w/xZ+0PKwkXNVhGDnRJ7PdoC3gPJStTVuCoXoxr3zwBgvYtYKlOHduo9wIOAADEpO1WW21DmCar
	EKW4iElu9uOPfBBHShwQ/7ihdTWZ5/KVIJ04Hojmq65fuhbMtxjsN1Og8WGhsIz/h5jDyl4pjDS
	W/Fw2aUARWcnXD8djX+HjEIg1Kfrv2BdzgpK3pLKFbAjDM4lvYhF7FOmwAkT6DmW7ETiJmzQKcr
	yGWhwordfBlzi22Yf4+MqFkec1ky0xwCKA+mktUCEfRmoKhUoxEivbEDuqaNuYy8HD6u2uvX+rh
	XwX/oLakkmFy3yHW1XxxbWGL31J3iMtyfBxXdfz+e3faaZH90DLhe1j8Kx9apohzMb7ZJHHzMQ3
	fpx8i4tuaVRt4wnoOnUniqdnt2BtbkmcD3gJseqVXD9Jklz5uTcKc/MRWiyLEdywWOg3vVcLPuC
	qGzftpdkC4a0ODrIiTTw9fzjXs2hL+MsNUw==
X-Received: by 2002:a05:600c:506:b0:4a1:fae5:f2e2 with SMTP id 5b1f17b1804b1-4bc0ecc49a4mr72952125e9.4.1796911481409;
        Thu, 10 Dec 2026 06:04:41 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm54045965e9.3.2026.12.10.06.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:04:40 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Thu, 10 Dec 2026 15:04:19 +0100
Subject: [PATCH net-next v26 02/15] net: phylink: keep and use MAC
 supported_interfaces in phylink struct
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-phylink-generic-pcs-v26-2-5d6de3c16e33@gmail.com>
References: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
In-Reply-To: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
To: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Christian Marangi <ansuelsmth@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4584; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=Yxl0+Ae8EqqsJLfoutzVvEYQc3zTbGLx8bAXEv1rrAU=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrFvD+O/Ge9uBvI9SENL+52tysSio1LP8zq0d
 4gTX+h3cB2JATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxqxbwAKCRCsAB0Jrb/q
 1yIfCACnukwEWUzpoOHWe0QdTea0apyLQvvkajyNR0vj0Nj9GTIUxzkzYlkWvdkHmz3RcryS9Rj
 yEHlk8FHaPXF8d++R4BZUFJiKTtZsREEdiZX+x+7PEOAu/2T2b6XriRzk9NPJbC97WASi4BAAWk
 QzcFRuSY5LdzmUfjhpO6E6CRdX0I9xj1HlqOfpt58r2MH/cootjY4IFe1EUJqjFZRyQX+RRqXAh
 jekpPVha1bQr7Wrcbsuz8AHP99nf2En/xytoJAWvfzsgY4RoFMVXiS979L5nvDVeGsGa8wQBn2U
 FQE6QiiGfdlvJyY+mj64G9RYjrNhoqaZbruqH2xbiqnW1l9B
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_060443_512625_23A5DC40 
X-CRM114-Status: GOOD (  18.55  )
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
index d53b60ef4b1f..a4368925f434 100644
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
@@ -3078,12 +3087,12 @@ static phy_interface_t phylink_sfp_select_interface(struct phylink *pl,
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
 
@@ -3962,14 +3971,14 @@ static int phylink_sfp_config_optical(struct phylink *pl)
 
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
@@ -4207,7 +4216,7 @@ static int phylink_sfp_connect_phy(void *upstream, struct phy_device *phy)
 
 	/* Set the PHY's host supported interfaces */
 	phy_interface_and(phy->host_interfaces, phylink_sfp_interfaces,
-			  pl->config->supported_interfaces);
+			  pl->supported_interfaces);
 
 	phy_set_upstream_port(phy, pl->sfp_cage_port);
 

-- 
2.55.0


