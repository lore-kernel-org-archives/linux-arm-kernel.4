Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E619606A331
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sVw/h6IK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iJNV1osd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=; b=sVw/h6IKjHaqj+
	cDp/34f5FHgF4sFN0XYFbVwiQBoMJj1wat2wYwvJACniE94swr/LQtGnJdES37+74e0JvwMDQDHhf
	6PTv0I7hkwPuVpJbkxjjagdNzW4QNOBmbTSJSUKHCF/KV/4ILVdU2YqLIRznfIGKr3O4v/VZftO+l
	E0GZI66zfRFlUbcQbbHK8boGoednWZoP6cngVf9mFbJm5NuAhRunI4jCw89mLoQr4ta7oKrOpEEqn
	Gk8Y83mmiRurKYfVQ/zbfQhFEwaHtr9rLqJhbKRkLe2JFQoR1HXF7A8p7V4Ep9bEkCD9BpPBZ257n
	JHIjYp64oPxQpIflOlxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdNR-0000000F1tO-20yh;
	Thu, 10 Dec 2026 12:36:01 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdMk-0000000F0pu-3nFg
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:35:23 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso15960065e9.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 04:35:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906117; x=1797510917; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
        b=iJNV1osd18swdaK2sSrLTg6S0pJmuwBT0SnDZi7C8FEjAD02xrV52PUqPn/Rkh61bv
         Qt1ggdaenfB4i2VqevCO3Qp9ArpHwHNX3KgTSJGjXl8eAblIiHTkr29Hy1yh97VvdyMg
         tRB/WHFJ6wloBjhPG4DBSUK6GTmWd4dzbupmUSn1ZZDk9ZpcBDwhZErS8JZW7+ukjEcE
         IGecvoftiA4Yb8bhltchfJwbyH6Kwl2uj9G/MpB2GiO5D9KgfRDvnVV8EPmUkrr/saUr
         ICTxmoBE3382dnpXVTLAPmrDcyJgdmO5+s+PWqWQRyMwdmb6X7bbNojARYfilX3GmdTr
         uE6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906117; x=1797510917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
        b=fGtl42V5Xqs7JSK2d0Y/XC0Y/jurN5sNsT3w426CPOxTKJ4sYPKMh34a+sPDaVWV/k
         kJUnGpdbvHRRPinMXKXiSuw9TCY83qCBOO6vqU3Yj19wNwj1H6pQ3PWWBV3qfmiQMY86
         786xxZgM/6jZKsdm7ANAUC7lXM3nyM9unpgdWAcrVrXqYlNAHLVBk9t9jnpMt4nhOL/a
         2YVIgb/GzbEt/D4Kgj1G0VzXYchgHUrNOLhAdE1VIONwJDzuCRmm4IgbEJgnN1Ox56BP
         NzQ3n3ZE3aEZtjImjATMZLpApzjavEajpho5xZhQnl6djdh8Sx5gxlJC68C9IIaG4Dnr
         r5Tw==
X-Forwarded-Encrypted: i=1; AL+hErFPRFeTagxSsTSMD8j9l7m6oilNaBCjtGBADxmhl/GYt/HHKNrj02HAYi8F6NKycndzdtkBI8jAwomw8WkgR4j8@lists.infradead.org
X-Gm-Message-State: APuU4Z9zixZa5GjU1rSe19cM60kdTF9o80dtSpTONY7Vyti7ZzpHCH+K
	WFT6LWnfOVVcrzZh21iMon/jekw+L7cYfWXzq6UwqHuQBz/1SMz8qqLI
X-Gm-Gg: AZFdTZfNjNQOizSPi5KQ/uVo6USCCF+UTNx+qqOy+Gq0ckTfh+PelvCtZR3NUlYJ2oU
	LtJFosoRaJz5FNAvuyx507tRZ6ZxaKrggjxJZMlwlf+E4AwnCcdqOTeRH9bR6V8sItBCcERripv
	5g0j3u7Q6E2ERMGa73A358hSKFrMNChnVHLT3g4y3BHAYJfHv2X+t3X1sIdC59JvnrCPnaVfRnX
	j9NRgT8q5JEda3Dai6jKuJ/HDGDYDem8FaEH5tVcM05fGxLud9J3SCYe6zpryqITQwOHca/sXnf
	Vz+tU0fHKVvSujytP6/3tgiNeeAtJFD15fsTfLG8W3Q0i0CFT8qBObL9+N4SwJuPlA/IvQi0Phm
	Fdpaqsoc8UKOuXvit6mWxK1olwuLY+riN4P4NFB1RlcJnwSz6EvxPkLGgCn014ThHtBKNeCVhcJ
	+IG109MtoX8aDoM1p/wzlIZW2AYenz8xdk4lVIr522j7mTCn/oq+pqlvIYoVNQEHMDi2ibAHw1T
	ZNhVYa/h6CDGOW2fhXN/4Yl/NSkUbdpoAOIbYxkpK29XmrIpa2cIghC+qQs2pBFbuz4XtNSjRc4
	deljV+aNYTQ4Ummtt5OwYfcXcpUMREyaXYv57NNEIySi1nBY69sYOwjm4ryZhmBX3dWsK9NbvSX
	dBXtdhXFfghEKg3dnDnXFayd/O3hArGx9Sg==
X-Received: by 2002:a05:600c:4eca:b0:4ba:761:c0c5 with SMTP id 5b1f17b1804b1-4bc0ed409d2mr103785085e9.5.1796906116974;
        Thu, 10 Dec 2026 04:35:16 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.35.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:35:16 -0800 (PST)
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
Subject: [PATCH RESEND net-next v25 12/15] net: phylink: add .pcs_link_down PCS OP
Date: Thu, 10 Dec 2026 13:34:39 +0100
Message-ID: <20261210123444.1105789-13-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210123444.1105789-1-ansuelsmth@gmail.com>
References: <20261210123444.1105789-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_043519_020437_BD254E09 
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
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


