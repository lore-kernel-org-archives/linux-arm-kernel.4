Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83B5606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 16:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xn1n3M4J;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XkJzJ4Rh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JP7cdiYl4NvOkD5NK2aI9PeZq+A5wFvRJxPk7H7IPq0=; b=Xn1n3M4Jxf38k5
	a8hAS0/qbOUxiZ5bLk1UyWE2BHWeTteIP+xwwyOsz+XzDNIIKM+qKQDxZ5D0k9/ZCyyTNLYZgv03s
	qOWsizwTMAgf3BG031mvLrkhFhLYAeeGgaGgFlKT+SYuornztfKJNiPvxDuvjEbMQYde5ubcRcAzG
	WJFJp12F5ngUkqS4ac4xkPuWLXp8DG+wftz1GF9seIT2aA3S3A5QbwgjkDrD4fvPEWcmgZx5yuGlt
	Sh4UI2WGgNjr53oC+JAErVO9+5t5CnT97+SrD3MVeo9UZrU8kVS71/DMohH6hqIlQ96kjGM59xFMZ
	800Y48Mo8CectD4DRcxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2ai-0000000B2vx-1Xfw;
	Tue, 22 Dec 2026 16:19:56 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2a0-0000000B2Ew-0HGp
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 16:19:16 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so7565165e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 08:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956350; x=1798561150; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JP7cdiYl4NvOkD5NK2aI9PeZq+A5wFvRJxPk7H7IPq0=;
        b=XkJzJ4RhxrIMV98seoXrGWioDrxhbimnsH825Z7Lg+lFIsZ1pCgydmUfHJ79iGeN7Z
         KvUZEI15Droe9F8TmGOYQTiFaCK9y3fd6qWp7jeYerboIEavYjCgc8wwPosfpi9nodv1
         mQttGD/wPtpaOflfYMmzTQSCDeBOzDQviC9Mac7ieytR0o8y/iNVexgtvwmzoJnhL0Kd
         rpniMN7EQKhTzENR1QYR1xF14SUQifvnVThEtZa/PmwLEU/W0rrz1EZgeSa8yj1jEe4s
         kh7gERamn5zL51kIa22OcoxG7e6bRxhotgFPyTWX9nLuVBSsZBX9olOzzNqKTUANmCfR
         rZsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956350; x=1798561150;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JP7cdiYl4NvOkD5NK2aI9PeZq+A5wFvRJxPk7H7IPq0=;
        b=rcJDeMLxMQq4bzstZujo7ldwDTiuyMpxEJG5e/yLzYvQQuTZYERz8hZEQuHk4sEpBG
         d3HjYm7cACkWUZjHqEGyexNHSkYdvH7SabhbaFRKgEymJ9dsEsi7agziEVZxCmfW1lx/
         EmSpXk6mOzn1ApVgT/SR0h+9eAdnrRS3JdR9xUVz6gR266YreHC56jkB5zhBAX4OXZA1
         0hMxHI1Z3Y5bYAIZcsraF3HiRgzQzcKzzg44JKefwEKfvwR0RaCo1CGh00/CgijuDRVH
         FCjh8rTyVblD1I6OaaHCMMg0o9npnOWiJYrSyXJvxHXaruqmng/wzR9++fUE9PWQGelT
         Hy7Q==
X-Forwarded-Encrypted: i=1; AL+hErGxuDQmjgd0CZfrUvpdzarELHepGGW+Q63vRWhaJQMXxFf4bCIDPdin6SYEzB/lNu9AV4nTLG3fNdfYmVvs4/6Q@lists.infradead.org
X-Gm-Message-State: AB4q+uGXc8VDVolrNvve3AjnEtdShyBjl0HJMoHurazDkUJwqwL81eUr
	W2qbFjPggYhkvFu+nFA2C2BhU+1MS4Aa4Cjs8t06n/d8NrwjOJB1Up6t
X-Gm-Gg: AZFdTZdVtT16jcVTW16bO7L+5mM8eQyynCidUQEab2M7+sV/lz7t16GM45QT/mDKW6E
	J8np3TePM6Ft3aT/r4QMzOQS8GyXSdPbqH44sQc8eIcp7iAvVTgEjpnmMi1BhioWK1JMbKkATa8
	n1iSzYYPL018RMCgJKIzOXw8W/mIZZsvh3PwVoupoc9mPGFxy82OjgbaLXtGEb7vZKJTuAmw7P2
	GSK+3gYxxSkwS/SL7P9BGIbu9rzJNw97xb9ltCFSKd7jUaleZnfY3WBdhbLazod/aGDGFHA94y4
	gv3lFSlS+bSeM90H4mcNaElMu8PrTL1jfHsXowlRaq4nbSw9sYOdACJdVb2n/v4fFQ/cp5fqb8v
	PKKIOlrykT5oP4uUks5kXsKHuMQ5h9fHu41iyYdRpwpxB4nqk3Wsr/y1HspBwbzYKYq+PQBMhmI
	zm2tS5D6BOvv+rPfAqwLXEvA+tJ/9LO9Hf4RtP6ONNaV9RLVu2luB3DqJrgMuLSO0jQOM11W/Eu
	6xMgz7NpQ0jEPqN9sHRY3/r4OagMoBsdO9Lojw+TWmYTYx/nOiBrY1C2Lv8pdcyCRGiOd8aL/nX
	jiFL36Ze8CP6zPVrNOh4OchRXhkcwVsObLhcHc3ltLVh3Zlt/qF5A7Gietcxi9x5ttZbsZ6VVJg
	souQlaQ1MhqD/T0dGIqav3iNh
X-Received: by 2002:a05:600c:4f06:b0:4bb:f74e:eafc with SMTP id 5b1f17b1804b1-4bdcf8bed1fmr50849075e9.31.1797956350225;
        Tue, 22 Dec 2026 08:19:10 -0800 (PST)
Received: from Ansuel-XPS24.localdomain ([109.52.225.136])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20807395f8f.5.2026.12.22.08.19.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:19:09 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Tue, 22 Dec 2026 17:18:08 +0100
Subject: [PATCH net-next v27 12/15] net: phylink: add .pcs_link_down PCS OP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-phylink-generic-pcs-v27-12-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
In-Reply-To: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3285; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=X+4gR1RVd93yd64aIVxXCir1k0LWLbpydYUTxvCAlfc=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrKqLCI2YBUWsMOpUdzr6PRbs+BwlyXZ6Z/rNOj
 mIezUlrJs+JATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCayqiwgAKCRCsAB0Jrb/q
 14igB/wLbtvSsgYqrhbuK9SKTn2UVO1xdSWI8vWmIT3pYXwMVgldDVsOMxqITMJ+3lZKHiKtu+5
 Z9s06wgy+oRajra+XmkK9X33i430DYalq2Xk5gUBT8TcVnh/5+bxnw+lz1ZZljU0mdVtUyuU/vf
 cGqsiXx+vAv0HsHl2aRxqNxFgq3XnuiGQ1AlQeqtisJAWuN0mdNRUQqMGZTLaKweI7XRdpmDEw4
 89n/Ehr1imQc0NBbVhYamn/KxXunaZPDYenGs5v+vtz3hBfc1YqVs6/+vm0e8pIG/6hdB4rqB/d
 wSWnAfXwu2+m0l+7kBu5HabObEvlu2W0hbZY/ciDztin/oRe
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_081912_176189_B634F34A 
X-CRM114-Status: GOOD (  15.37  )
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
index 2e6a43e279a2..c8493cd6f295 100644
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
@@ -2058,6 +2064,9 @@ static void phylink_link_down(struct phylink *pl)
 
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


