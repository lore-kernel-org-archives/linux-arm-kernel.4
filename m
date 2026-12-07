Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AAAA606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YQW8bjUA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BO1uLBYW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7MBr7Hql91Tje6RrElNF5lvHqNs5qpgZXK4nmxPuJsA=; b=YQW8bjUAXpIGV7
	CsBNhg/FlsNrZBUgv8Rzc6AC8sma0M+yTW9MINmbs5RfP7VccbOzCV1yzTVpnSIPanPiMDl259e5x
	FtF9r5sKTrygnHc3V3xGvh++CM/HVcImQesk881TPG6lUFJ93HkA6ZNjMI1dF5WL5k5GyU1JM78kA
	dE+BU6cc1Qmw7N2l2x5tK+g3/dh8rtoOc6AKwJI4n+RF//WZCg/B/DSrNHheLBzqLgjXNbzS0JS0/
	qWo1HzMUnxvQ/6xc9g2v+Q+X6VoAyk8OCaF7CRNGrhTksUtFemdIl3EYLWx60XnDMmPH/V0KqA/5u
	ZrpMU27Qmc8em/oRI5GA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeA5-0000000726R-0JmU;
	Mon, 07 Dec 2026 19:14:09 +0000
Received: from mail-oa1-x29.google.com ([2001:4860:4864:20::29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeA2-0000000724A-2gPN
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 19:14:07 +0000
Received: by mail-oa1-x29.google.com with SMTP id 586e51a60fabf-4932b13c4ccso2034715fac.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 11:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796670845; x=1797275645; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7MBr7Hql91Tje6RrElNF5lvHqNs5qpgZXK4nmxPuJsA=;
        b=BO1uLBYWdPIql62r0fG/ufMAgw2NS5zWh5APYSZi+cuFE6eMb1E80MbRTWuZOYyw7e
         fStRcqgeQPqc30rxO+9wak0+clDR4TJ7ulsHYMrb2EUieHAICWMu0Hb+9Fb4CdS6sntX
         b2vFHG3maytgp3XxwhBt5goSNreVfziwDioCy6WotOOLeKVAKR/G+MgswAJDETCiQV+O
         Lil07beGceDd/09cOhoyETbWLDR/ZQowlp0SvbgP7/5j7RqbBCvSYOjnavo/k4Uc0fOF
         KDsexz1USMR6JZuKPCdcqIG0kym174JeqjmGxE/kdKgj0Ri588dQSXwIWMLrKEmF2Oz3
         3X8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670845; x=1797275645;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7MBr7Hql91Tje6RrElNF5lvHqNs5qpgZXK4nmxPuJsA=;
        b=SXjkSobTNVsNLF+8nuGA2ALVEhBg1AsDbPN1JXDSApmHAs0MMWMtTvDiAQ+GdUEh/w
         hhThrYF8l4Mu8NjZxBWnXD5lZLTjXNMwOnvoIInHIa23KAyra7wD2xQM+onSfPChxEQC
         1OmKXczblxvVDJp6/AfR772X2se0JQ9ngghVTZ5Ml53FOyvcJCYuo+rLOK83VgD8Nso4
         J0FXY+zIQS1lXCCwmQGyc2jMmc4NHhdpcAodPw7pE2rWmrN6mLcjb7NbedvxPGdks+vM
         9B1LBlqBJkJVD1kzdHyfviu19YtXdG7gUz2CgEfeTfDhfX6Z+PHWnQMp8N/whLoZzO6j
         zwDg==
X-Forwarded-Encrypted: i=1; AL+hErGr1d0xg2zaLYPU40adOiXRHfPP89VdV+/GKaeDdjtIl1pUkUfKo861ZSS0CliSKNnu3kSkul80VkUjA0wtnXJJ@lists.infradead.org
X-Gm-Message-State: APuU4Z+EcsXqC3pCuk7fieTogOPCaCJwJSSITMZYitLSg9DqGj0931Wy
	ISUdRMCRH5Zz57XDO7GFTB99ANto1d4z6pTymGfZnL3wgDETonNGUM2S
X-Gm-Gg: AZFdTZdQR18TU+uaCeGI4E9Sotyl9KzHm2hjh1sv0ZVs1SHahkxiWEFY+jRisFbpX1r
	9RuqJBYTn/ySQkc6u1I3TMNjlGfy2KLJ15839+DpVdPX3jqwnI/XHU7WcDxqVTLiisQ/TI64Pci
	n2MN5+ub77bUHDxWO48r4Bs9uK7Lwk/dUT0NqUpmH/xyUvVPBg0mN0g61kM80Ln0fmeAY2Y1UYY
	3jQYbiJm/DYHOKl83ZFL1EAw0UU0bPq/fUsA8YIZkrVa2RQ22/UgcR7Q3u0G9nmDD9hIsAAsy7A
	RjUzswpFope2CHFSmLuEVWKFSsEEHRL6rPNseFRHUVeTHZtJu8z4rl7nNSgxAndcdlRm1oB47V+
	YZTs7Mtl3DBXJWHNPvpc12mIK4KdvRcMrrZeROis9qeljmgP3Ol+4q3UMAUSzSjYNLn17QWPEeI
	6KgkoP+kDJZOCb+tN9e2cqsIu5IgaEhGlzpRSJQ1VRjIj7FyIMErf43ppRC0Tv165xXri6A9zoe
	/OO2Qjia8KGtuqVDXxVVu3si0VTjsF2gW7BZqmx3AvVyDcCZWY+dAMMLnvbgFO1STQqOtkjWRvS
	xv4GOWnmG59FSpKk1eT4iaV3xCGbTkzdNUZP26xIkQfnhzKv8vHSIJ8QO7tEryxC3P5EpQem6hB
	wZtNa+OFlPbztOv4aKkk2C/eRR3dVrTaj5zSyYYhQNGak0NGWbmdnxzNbALTy/QJP8zYEbnO51y
	kLUTAexKSigmH6PYa4Wb63akOMWw2aVPcXlCFAWulkWtYZgZisxWySzdg=
X-Received: by 2002:a05:6808:2396:b0:4b9:e88f:89dd with SMTP id 5614622812f47-57f207d6c9bmr9928219b6e.43.1796670845496;
        Mon, 07 Dec 2026 11:14:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6ae158sm7791944b6e.10.2026.12.07.11.14.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:14:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 12:12:30 -0700
Subject: [PATCH net-next v5 6/6] net: stmmac: dwmac-sun8i: support ethtool
 rx-all
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-submit-sun8i-rxall-v1-v5-6-218cf8d99913@gmail.com>
References: <20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com>
In-Reply-To: <20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com>
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_111406_703379_99F67112 
X-CRM114-Status: GOOD (  15.84  )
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

Allow packet captures to see complete frames that the sun8i MAC
forwards with wire errors. Mark these frames, including runts, as
errored with an unverified checksum so stmmac can deliver them when
rx-all is enabled. Incomplete frames and DMA errors still require a
drop.

Set runt forwarding from the rx-all setting at initialization and
update just that bit under the RX_CTL1 lock when the setting changes
on a running interface. Keep error forwarding enabled in both modes so
checksum failures still reach the stack.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index 5fac7284eb14..5ce312bc0ca8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -193,6 +193,7 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 
 /* Used in RX_CTL1*/
 #define EMAC_RX_MD		BIT(1)
+#define EMAC_RX_RUNT_FRM	BIT(2)
 #define EMAC_RX_ERR_FRM		BIT(3)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
 #define EMAC_RX_TH_32		0
@@ -652,7 +653,16 @@ static void sun8i_dwmac_core_init(struct mac_device_info *hw,
 	writel(v, ioaddr + EMAC_BASIC_CTL1);
 
 	/* Forward checksum failures to software before starting RX. */
-	writel(EMAC_RX_ERR_FRM, ioaddr + EMAC_RX_CTL1);
+	v = EMAC_RX_ERR_FRM;
+	if (dev->features & NETIF_F_RXALL)
+		v |= EMAC_RX_RUNT_FRM;
+	writel(v, ioaddr + EMAC_RX_CTL1);
+}
+
+static void sun8i_dwmac_set_rx_all(struct mac_device_info *hw, bool enable)
+{
+	sun8i_dwmac_update_rx_ctl1(hw, EMAC_RX_RUNT_FRM,
+				   enable ? EMAC_RX_RUNT_FRM : 0);
 }
 
 static void sun8i_dwmac_set_mac(struct mac_device_info *hw, bool enable)
@@ -1084,6 +1094,7 @@ static const struct stmmac_ops sun8i_dwmac_ops = {
 	.dump_regs = sun8i_dwmac_dump_mac_regs,
 	.rx_ipc = sun8i_dwmac_rx_ipc,
 	.set_filter = sun8i_dwmac_set_filter,
+	.set_rx_all = sun8i_dwmac_set_rx_all,
 	.flow_ctrl = sun8i_dwmac_flow_ctrl,
 	.set_umac_addr = sun8i_dwmac_set_umac_addr,
 	.get_umac_addr = sun8i_dwmac_get_umac_addr,
@@ -1156,7 +1167,10 @@ static int sun8i_dwmac_rx_status(struct stmmac_extra_stats *x, struct dma_desc *
 	if (unlikely(runt || (status & wire_errors))) {
 		if (runt && !(status & RDES0_LENGTH_ERROR))
 			x->rx_length++;
-		return discard_frame;
+		/* Keep a complete Ethernet header after stripping the FCS. */
+		if (len < ETH_HLEN + ETH_FCS_LEN)
+			return discard_frame;
+		return rx_error_frame;
 	}
 
 	/* Only a checked IP frame is eligible for CHECKSUM_UNNECESSARY. */

-- 
2.53.0


