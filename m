Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53CAD606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=exEd7y4w;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=kdJptdRF;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=59JcW40g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=42pTTLTS/K6q3IeFbjeZedlsKDCIU+riAPz4CaQy6qU=; b=exEd7y4wiWq8qK
	5Xrj0IK0JCKifDWdvDQxoJbNGpQSD58MEUiAT5L2gOWDJH7JchDi2Ydrr7PMtJCI6FkzBKLPwVpcK
	Ic6sDs/z98T65HUYHb+HMrxVYSnkPYZE0FNjZHMPmt1+TTNCrqoO01HiM/3lBeJw5AVKV7NMxDtIa
	n9k2oR/vVKS9nO5Ep5Wdkn9pWR4CpN1A9v9YEtYS0evEDH8Q/g2zostPjZlZecak1p2/knZVbJNyF
	ORQL1v1h07c+llA4e4SSxbOC9KT4YD6g85lYLFkW3T7Jnozn2d1CDkfQieWKGIEpvd/Cyxy/Y4Dog
	O7mXuhRE2vsXajr8hLxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGeT-0000000By7E-34u4;
	Wed, 09 Dec 2026 12:20:05 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGeN-0000000By4N-3YNC
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 09 Dec 2026 12:20:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=42pTTLTS/K6q3IeFbjeZedlsKDCIU+riAPz4CaQy6qU=; b=kdJptdRFgklaWVYcWHTS+9qDKG
	iTZy0iNYFyJtDSK4xB82NWAE6/769ha4e/nT+nm1cVK/AiPxSdFpRyhfqjnZ4UKAurtTk601r51oz
	FYnxgMLMeQVR1ycizraKvhw0cF6ywa6PJhUHS0+AxUx6w6Dum8QLPVQR9mgeYU1ZAvMIZ2S5qTGtS
	21ImU0mxCZZ8v50BlBrypBTgwrihSXpTDTaQFW+QPf3O35JFQM6uQ7FCIeS4EwXbi+P2xdERN6sxp
	C6uUccrTf2mRjUG7HGmFAKzSDW3bJPH61Cn1Xr3CKLTKBUokjOpip8Zu+c+QC1S4LORZSrNqmhCMC
	feE5qm3w==;
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGeJ-00000000ftV-3fMH
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:19:58 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4b467581b98so4727785e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 04:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796818792; x=1797423592; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=42pTTLTS/K6q3IeFbjeZedlsKDCIU+riAPz4CaQy6qU=;
        b=59JcW40gtAPnA1+ozwhAbtBIZtvt1MP9cNcf0c1fzit5qetsE6Px2M+w0rdnfvoBVW
         TxyF2/aih9JUAYZXUBCU9tE9sq4t0LyJklgiKHCmii3DEOfNq2oenupEKKFZsy5mBBGa
         fScRjePNdkxFuRXktJ1V7MN1eWGht+TNyYzxcanBNftZyni6RVJIptqvDqkhiserHtdk
         fHsuU5UuiOgBTs+lwX1p2F70bLl0nBhIZ1yTutz0JdQ+yX7yL2s3YjVr5JsdLGvfVqQ8
         l9S/Q/Y6ILReoIDzZVEhMf6zXmtWKngEmPreelP4chha5S7wp4U9jm7DUF/hebmREoxs
         3eAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818792; x=1797423592;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=42pTTLTS/K6q3IeFbjeZedlsKDCIU+riAPz4CaQy6qU=;
        b=Z7TCmqWBRgmmgNetDaKIUsKJAQuQwZjpg3ERKomZjPuBPSss1cwmWX5f3H/y/YrKX0
         RXgCOW0KF/usoqGT/56WVA8D8/XVdnbGFwkGVi+O6oAp3/BExAwgdvLgO7N02euyyPlA
         iWtkbVTx5Gqnzt5S5yiKxuxBJsc/1kbYNle0A9wITXxvcWKXTOwdn+fwD+inYDha7FaZ
         SuMaaJBc6TJvF+ccsj1Mb3XNIgo7DQ1+AtRzTmS+t+06IxmsUXyUt3VjEWzoszLfhci3
         GbreP3u7KC6ZYMHq8rdkVJrkCOsPtUNDR0rfRhzYhtPV2JxM752qy0GNUJ9TYb6lyK+H
         tFaQ==
X-Forwarded-Encrypted: i=1; AL+hErHURc7lMzqDT/5XSDLgFCBMAkZtu1dlSMcIQnVvJKZuTgCDmGKb1yXcAWRwYc2Tpg4A/LJ+RFcX/FX0SkAOOvqz@lists.infradead.org
X-Gm-Message-State: APuU4Z9qE3o4OTf0L13TS3pnJGgajUaG+IPAAtAzWk0BZ81fJ/NebNX8
	84LiosLfwLoWeu7ZxyNzxsrAFG8H28Xjye0J2dpvXmveBugMEr5ijmUqrgAig1STqlQ=
X-Gm-Gg: AZFdTZd/cQH98lp9KliMaHxqPC0k1t/BjGuCgLCGnHSxs+sQ/zwLUhCZd7oZyp60mX7
	0ZfZeJPEgLdkMci1TE4r9hFVN8wE5wKlsS6OuHyMmq37EQWlTYIrka8YD9OSihZBuHKGgmFsQ8B
	okEoaeVQ3RbH4ACskGktmfUS3wNZ9jNHiuaiUjRG4H8agSB2Jji2lo9ZIn0lbN6uB5N4GTdtIoj
	Bovr3dtCVNxvQI1y2nJqmLVL2mTVN3Ubc+s+KgChq1/qHcy8ETIcyMDsPeYIy0g+UIHy4TzPY4y
	nj+MERVUw+s+B//lOnNyYaL8oC+UL55+3x+ONlNVSIfft170LFAaJ9yne5N31AKk4Uo5EI02yCV
	8ZT9/0zWafg8JTUOssfVy2B4p+SmI77xdwcfEt4hAFMlF2Az1Cpo2b4X7o27SYl16g9QFWoUzWh
	ar1MFu48GvoDdTT3YWMdegcDlzY6vn50cuTYtMq/GlDv3JDOoUykP6Rpy1z/duTcl2A6t89N1TS
	Ag69LWMkDQnRhxbOpPtbQc1EFNSpKhPxLX33MypIdEgApJvcY1ZhHhHOF6yYpxU/ymctKwgqQ58
	RbnNAWKb4E6ZlYkTVBYHfNGpnLxGU+bpg5aPyk0fiQN6KM8Mhr4orbmdJPeXiher03fgzTFxjrg
	Z4AHGhMEoEuNaQmue0Xn/4qrrI6J564XSLhLLbKfmeVmOruI+7Lyf/L6BQjBABLAsgm2dfxSd2K
	NzPRsO1b+ifUTD3A==
X-Received: by 2002:a05:600c:4747:b0:4bb:6d61:af7c with SMTP id 5b1f17b1804b1-4bc0ed3e106mr56159275e9.35.1796818792102;
        Wed, 09 Dec 2026 04:19:52 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm436587f8f.15.2026.12.09.04.19.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:19:51 -0800 (PST)
From: Daniel Thompson <daniel@riscstar.com>
Date: Wed, 09 Dec 2026 12:18:10 +0000
Subject: [PATCH net-next 5/8] net: stmmac: add TSA ETS support to dcbnl
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-stmmac-xgmac3-dcbnl-v1-5-f3b1ba984b65@riscstar.com>
References: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
In-Reply-To: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Daniel Thompson <daniel@riscstar.com>, Alex Elder <elder@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6100; i=daniel@riscstar.com;
 h=from:subject:message-id; bh=2geJw9pryb1ZMoEWHC6ySv86OuOkWjAYURXRR8ALfQ8=;
 b=owEBbQKS/ZANAwAKAXzjJV0594ihAcsmYgBrGUc1xjtBqt0ynotG+9u1odAxijbDIDnxpxEzZ
 6YC29ZPb/iJAjMEAAEKAB0WIQQvNUFTUPeVarpwrPB84yVdOfeIoQUCaxlHNQAKCRB84yVdOfeI
 oSeYD/4s9EM34/cknpLEcrxC/a7QC5Y80wt1+RMRVKF4cVPnO0IAQrx0x2innlDdItbDuatmlc2
 Y5ZQav8lxtWeGHKP+3EnsxK7nnGI7j0mec2LnhWdOngR3SIEmRhBCXNnwCVFxGXIEObtYSxQlGv
 a5MGtWJLlBBdSRv/0rr+RsiFzETV0qZ9JdS1tSVZbGw78fpxWavEvIzZHdaj5se7ClGCUOkPXfz
 9yki/tjYtrBRiYCg9Ik6DMtpY8CFY0/CR3GE9FtyQGa73+5bW6rqlbOsgH1Lyac2Mi44rVFTa8x
 UKaa55NkE7MMaILsp3Wtka8qaAdrtYj4fzm1QWy2q5xkrCKVa1fUzLz6XtnJisiOdpuVB9QHTob
 Oda85JEtMlm9e9vKqionDbIxFHKn+0NwMUcYwoDWKek8IUWavgPqW5Ke/VvRbKUT/UgOmiX9k0V
 UwCs5dB6VIGvxHRyc4H+OdlIxk5crPWVN2mxIuYge1IwQgcIgneOBNAHZwjDi8yQ3vHRLfpAto2
 39VUbatu9ptpKSJ3kYMtIImFM1NnJabJwWk3AUwI+uauB82x0kODud3Mhkd0KxkBO2VA/5qSKTv
 OxDxfITj+ibep5WJ7JoFhlqeQS18uQSYSYgy5GNPrXG/ZoOdRJX/msco+e0z0gU98gWbGoY7inY
 ThT+0ek4xsffXTA==
X-Developer-Key: i=daniel@riscstar.com; a=openpgp;
 fpr=E38BE19861669213F6E2661AA8A4E3BC5B7B28BE
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_121956_694747_BB7DA721 
X-CRM114-Status: GOOD (  20.82  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currentl, dcbnl::ieee_setets() only supports IEEE_8021QAZ_TSA_STRICT.
Add support (and sanity checks) for IEEE_8021QAZ_TSA_ETS.

This patch does not support mixing strict and ETS classes. Supporting
mixed classes requires changes to the hwif so it will be tackled in a
later patch.

Signed-off-by: Daniel Thompson <daniel@riscstar.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac.h      |  2 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c  | 48 +++++++++++++++++++++--
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 10 ++++-
 3 files changed, 56 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index c04076930270905dd1408f5a1f96453a842d8075..9f351f61e7f646c605509b58913e407ca8561f06 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -458,6 +458,7 @@ u8 stmmac_dcb_num_tc(const u8 *prio_tc);
 void stmmac_dcb_invalidate_prio_tc(u8 *prio_tc);
 bool stmmac_dcb_ets_configured(const u8 *prio_tc);
 int stmmac_dcb_lookup_tx_prio(struct stmmac_priv *priv, unsigned int queue);
+void stmmac_dcb_program_ets_weights(struct stmmac_priv *priv);
 #else
 static inline void stmmac_dcb_register(struct stmmac_priv *priv) { }
 static inline void stmmac_dcb_update_netdev(struct stmmac_priv *priv) { }
@@ -466,6 +467,7 @@ static inline void stmmac_dcb_invalidate_prio_tc(u8 *prio_tc) { }
 static inline bool stmmac_dcb_ets_configured(const u8 *prio_tc) { return false; }
 static inline int stmmac_dcb_lookup_tx_prio(struct stmmac_priv *priv,
 					    unsigned int queue) { return -1; }
+static inline void stmmac_dcb_program_ets_weights(struct stmmac_priv *priv) { }
 #endif
 void stmmac_disable_rx_queue(struct stmmac_priv *priv, u32 queue);
 void stmmac_enable_rx_queue(struct stmmac_priv *priv, u32 queue);
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
index 24d6d7e8cb544a21b522f662b0d0fcd561d6a1f5..b877f38c10df6823c7ffc0fe776f9de8d16f07e6 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
@@ -64,6 +64,20 @@ int stmmac_dcb_lookup_tx_prio(struct stmmac_priv *priv, unsigned int queue)
 	return prio;
 }
 
+void stmmac_dcb_program_ets_weights(struct stmmac_priv *priv)
+{
+	u8 num_tc = stmmac_dcb_num_tc(priv->dcbnl_settings.prio_tc);
+	int i;
+
+	for (i = 0; i < num_tc; i++) {
+		u8 bw = priv->dcbnl_settings.tc_tx_bw[i];
+
+		if (priv->dcbnl_settings.tc_tsa[i] != IEEE_8021QAZ_TSA_ETS)
+			continue;
+
+		stmmac_set_mtl_tx_queue_weight(priv, priv->hw, bw, i);
+	}
+}
 void stmmac_dcb_update_netdev(struct stmmac_priv *priv)
 {
 	struct net_device *ndev = priv->dev;
@@ -95,7 +109,9 @@ static int stmmac_ieee_setets(struct net_device *ndev, struct ieee_ets *ets)
 	struct stmmac_priv *priv = netdev_priv(ndev);
 	unsigned int old_real_num_tx_queues;
 	struct ieee_ets old_settings;
+	unsigned int ets_tc_count = 0;
 	int old_num_tc;
+	int budget = 0;
 	int num_tc;
 	int err;
 	int i;
@@ -124,10 +140,34 @@ static int stmmac_ieee_setets(struct net_device *ndev, struct ieee_ets *ets)
 			 priv->plat->rx_queues_to_use))
 		return -EINVAL;
 
-	/* For now, only strict prioritization is supported */
 	for (i = 0; i < num_tc; i++)
-		if (ets->tc_tsa[i] != IEEE_8021QAZ_TSA_STRICT)
+		if (ets->tc_tsa[i] != IEEE_8021QAZ_TSA_STRICT &&
+		    ets->tc_tsa[i] != IEEE_8021QAZ_TSA_ETS)
+			return -EOPNOTSUPP;
+
+	/* Sanity check the bandwidth budgets for the ETS class */
+	for (i = 0; i < num_tc; i++) {
+		if (ets->tc_tsa[i] != IEEE_8021QAZ_TSA_ETS)
+			continue;
+
+		if (!ets->tc_tx_bw[i])
+			return -EINVAL;
+
+		ets_tc_count++;
+		budget += ets->tc_tx_bw[i];
+	}
+
+	if (ets_tc_count) {
+		if (num_tc < 2)
+			return -EINVAL;
+
+		if (budget > 100)
+			return -EINVAL;
+
+		/* At present, we cannot mix strict and ETS classes */
+		if (ets_tc_count != num_tc)
 			return -EOPNOTSUPP;
+	}
 
 	/* Save the previous configuration for the unwind */
 	old_settings = priv->dcbnl_settings;
@@ -181,8 +221,10 @@ static int stmmac_ieee_getets(struct net_device *ndev, struct ieee_ets *ets)
 	num_tc = stmmac_dcb_num_tc(priv->dcbnl_settings.prio_tc);
 
 	for (i = 0; i < IEEE_8021QAZ_MAX_TCS; i++) {
-		if (i < num_tc)
+		if (i < num_tc) {
 			ets->tc_tsa[i] = priv->dcbnl_settings.tc_tsa[i];
+			ets->tc_tx_bw[i] = priv->dcbnl_settings.tc_tx_bw[i];
+		}
 		ets->prio_tc[i] = priv->dcbnl_settings.prio_tc[i];
 	}
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 7e92283a87e78029c9a6d92bee2abb47c5a118e9..1726c352f2b79f033107ec5cf64a139c25184feb 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -3538,6 +3538,11 @@ static void stmmac_set_tx_queue_weight(struct stmmac_priv *priv)
 	u32 weight;
 	u8 queue;
 
+	if (stmmac_dcb_ets_configured(priv->dcbnl_settings.prio_tc)) {
+		stmmac_dcb_program_ets_weights(priv);
+		return;
+	}
+
 	for (queue = 0; queue < tx_queues_count; queue++) {
 		weight = priv->plat->tx_queues_cfg[queue].weight;
 		stmmac_set_mtl_tx_queue_weight(priv, priv->hw, weight, queue);
@@ -3669,7 +3674,9 @@ static void stmmac_mac_init_tx_queues_prio(struct stmmac_priv *priv)
 	}
 
 	if (stmmac_dcb_ets_configured(priv->dcbnl_settings.prio_tc))
-		tx_sched_algorithm = MTL_TX_ALGORITHM_SP;
+		tx_sched_algorithm = priv->dcbnl_settings.tc_tsa[0] == IEEE_8021QAZ_TSA_ETS ?
+					     MTL_TX_ALGORITHM_WRR :
+					     MTL_TX_ALGORITHM_SP;
 	else
 		tx_sched_algorithm = priv->plat->tx_sched_algorithm;
 
@@ -3686,6 +3693,7 @@ void stmmac_mac_reinit_tx_queues_prio(struct stmmac_priv *priv)
 {
 	stmmac_mac_init_tx_queues_prio(priv);
 
+	stmmac_set_tx_queue_weight(priv);
 	stmmac_mac_config_tx_queues_prio(priv);
 	stmmac_prog_mtl_tx_algorithms(priv, priv->hw, priv->xmit_qdisc.algo);
 

-- 
2.47.3


