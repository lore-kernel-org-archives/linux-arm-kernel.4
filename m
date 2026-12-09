Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67485606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 19:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3yJX3lcS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFmz0gQ4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=; b=3yJX3lcS0WT027
	sn8vOrUcqt/BCt0w7n0SngAjV8+ZISKLhnbQjiubQM1Z0TIP9RWDpM1stdEPyOSSFdvgDJU1UXfVQ
	BA5tuRs7vMsGobrp1nC5KAW9puZqZSAuqK9k+xJN2PkkByzjuAN4oz6OPgaCmGHvcMoaMXfFFlqi5
	9EbwMocL8uBnQjpWlxm5g1gGCrqxPaBb2rxKflUXPP7AMuwL10py+YfVe1O5n5OetcWALk8zAbmIW
	W4vpDpDzVMXPHf3immjtWh5cFdLW06gtwo6lCVjqIoxOXT+7t6DKzkjVfovSqaT8mt1Yf8aGofAWh
	KqxL9CnDzfSnqZ59GUPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNPF-0000000D9Wu-1eQ6;
	Wed, 09 Dec 2026 19:32:49 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNPD-0000000D9WO-3QSJ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 19:32:48 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1370700f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 11:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844766; x=1797449566; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
        b=KFmz0gQ4pOjmWlduTwFIqsHhPLUqEV7x1n6N6GkCMVlj/mFqk1R+7dYLBPGl0oWMsY
         lx7neES6cCOydHXAejE9BFwWcxsxwAZWyXX9QUucryDpFdlTU8QroeoqJKA/AfCD3/op
         3DUrgUjggx7HaqNFhatA/AV4Mu8EeKAooxWL+LKwIHHLz1bH8WgQ+TQJzyO1ykCw6o7V
         XfzkH9fLJlk14+68ZOcXHs63UsGvRparhsSdEsatq2y9RDkkkFn8h5Pf60UVQUwCmbUN
         tXCkNnwgr7URXE8mwMpgwWQ+VyDDISo5jjgcUiJ7LMksSBP0DRBvJiCfEl8mz6NTuLy9
         OsTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844766; x=1797449566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
        b=njTJmFrYLBbyNbEPlfO+0GHqo16HfxUkOrOgQ6KQ0AQEmZlotqMBxWatCpvPd88nxh
         GEufEYf+UnUKz2sWftxov9X7pRmdDGh3/8W93H31axD9MS3Qq+oapW8OgunmLO7Rspr3
         5JnLUwL7pJLBZvFZWmn+OXHM+OJ+d+RMnU04ICFD9he2a16DPOVmhRC7WQwbBaGNZ94I
         3lEGHqQ9PfNv0YJantlOBSSjzf45XwT+mczEhkqlHjPa6w++Cx0z4FYa4d2kKryRIKb4
         UT6E29c1GR0mP76SARkkmSStPi+vQGGUxm3ge9ugMIIfxFGWI3oZxRb40I3kLBwe5EPT
         UEwA==
X-Forwarded-Encrypted: i=1; AL+hErGYycTpmMoLlDXbCerwF+T5y55U5bG3CT2nlxXvw3fRZni5DEb5ShEktlpLNHU97Hli3A0PQ9ykIGzmKczMmcHW@lists.infradead.org
X-Gm-Message-State: AB4q+uHQJnPPgVkB9VJ4qqYmieXU+dBH1PbqHZipi2zUrcBqJ9AKA7U3
	LMgt81hX8tnGaQP7rmgg9w/tZJdEqsKExdJ4wzuFk8mSzOoveoEBjgjzYClQebaU
X-Gm-Gg: AZFdTZfBilVumQ9wrhr+3+CFW8p+ieJ6zT9SIDCqzAorAFp51TNT6U9dPXRJF5O1FKf
	t8HfPkh4w+kxvBPZY8mhd2DLrGmTX2kM0j72fWZwRxdzDV2dhTw0VwbGOLotIoGzpOCrfuJSSY6
	1O19dUgYd8zCPnMQHCHRU8mZzz1eQj1hUXVCsyM1w+iEPP6XPaQsNXgCofn6TxO3l73Tk+NaAyG
	t8aCej2eSuoyPRGcn9Z+jij0D3Z/M96JOPLm2S3ScpGnNFdrId1QrEX217P+yfOIf3xdtyNLczN
	fNnRxr7oAGkrQA46ZeHVIJJvCXyCXENEEiKygAI5Dsdx7MNHfRwQK5JdkDDUL3ksR4rKmdFjuA7
	w+vqXvZV82DtWCtyF6gr4clcCbeCZlRJc0k9jKaRh+JV5Nmab6Q6UFSsiD6b8YqJMoXgQKuDFsX
	vkngLZ02ogD2gb5LrzYXNcfV756iUpYlWHstsJJDdNcR1qIDg/qpwAE4Y270h0zhglFQF+UjzEV
	df8TN2oM5gyifS4C/5HrIqjatD185/rOnZFRqmS5tBTUSK2PncnjgAjRg/QPLssVcSJM9hEeLfF
	ohlXqhFPfzoaPeWEMVVpPMW3LCgd51ug6cG3WflUYe8IW5PYBGyvnN9zF4zrhuQe+WoaqhN7/aq
	730xE4gL+f9IsU24K0tLeMxe9+IAv8L+fzw==
X-Received: by 2002:a05:600c:a46:b0:4bb:e561:dda3 with SMTP id 5b1f17b1804b1-4bc0ed3d1e2mr71380555e9.23.1796844436753;
        Wed, 09 Dec 2026 11:27:16 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.27.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:27:16 -0800 (PST)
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
Subject: [PATCH net-next v25 12/15] net: phylink: add .pcs_link_down PCS OP
Date: Wed,  9 Dec 2026 20:26:36 +0100
Message-ID: <20261209192644.816952-13-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209192644.816952-1-ansuelsmth@gmail.com>
References: <20261209192644.816952-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_113247_881160_33386257 
X-CRM114-Status: GOOD (  15.41  )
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
index e5483d3d72b2..031a63e9054d 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -1396,6 +1396,12 @@ static void phylink_pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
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
@@ -2052,6 +2058,9 @@ static void phylink_link_down(struct phylink *pl)
 
 	pl->mac_ops->mac_link_down(pl->config, pl->act_link_an_mode,
 				   pl->cur_interface);
+
+	phylink_pcs_link_down(pl->pcs);
+
 	phylink_info(pl, "Link is Down\n");
 }
 
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index adc2ad06f6a6..f765e56b6ee7 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -535,6 +535,7 @@ struct phylink_pcs {
  * @pcs_an_restart: restart 802.3z BaseX autonegotiation.
  * @pcs_link_up: program the PCS for the resolved link configuration
  *               (where necessary).
+ * @pcs_link_down: tear down link between MAC and PCS.
  * @pcs_disable_eee: optional notification to PCS that EEE has been disabled
  *		     at the MAC.
  * @pcs_enable_eee: optional notification to PCS that EEE will be enabled at
@@ -562,6 +563,7 @@ struct phylink_pcs_ops {
 	void (*pcs_an_restart)(struct phylink_pcs *pcs);
 	void (*pcs_link_up)(struct phylink_pcs *pcs, unsigned int neg_mode,
 			    phy_interface_t interface, int speed, int duplex);
+	void (*pcs_link_down)(struct phylink_pcs *pcs);
 	void (*pcs_disable_eee)(struct phylink_pcs *pcs);
 	void (*pcs_enable_eee)(struct phylink_pcs *pcs);
 	int (*pcs_pre_init)(struct phylink_pcs *pcs);
@@ -697,6 +699,16 @@ void pcs_an_restart(struct phylink_pcs *pcs);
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


