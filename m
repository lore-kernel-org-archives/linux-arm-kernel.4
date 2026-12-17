Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3702606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KbEZmmP0;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aIga7JLi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QCdv8U8W1i1yxg6zlKWPnWrWMvJ0DI6gGQOmNpWnMW8=; b=KbEZmmP07o+gp0
	Y9eAAn2mjJbEaMW77MFEos+6YD8CIE1Caql1L09xQRaID5XQkcV/tME5PJ10Bxub36m7GKVasdlgO
	I+CyXMKCN9pwm7Oqe3sbzFoXd4Ekk66/xOw0CXAoOHDCikwUc8soYi9h3oJLtpERle8aDR3BIdJab
	dv93WH0XbG00E5QJcBvV1auWDWF3KrBvxl7U2wDjecz0dzETP950tC5EHMwKOTdwGEnR4Xp8EGKt3
	mj9WdmQDQGC//nGG0n6/FV6iFDs16J3lv+r75+aWOPhgiI70q6LabjUJNhKgInZNCsZzLEqEBUykK
	ZdW2xni11LWdy4AXMcvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9SC-0000000GWtg-3K4K;
	Thu, 17 Dec 2026 11:15:20 +0000
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9S8-0000000GWrG-121p
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 11:15:17 +0000
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f3f8e00920so3271145ad.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 03:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797506115; x=1798110915; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QCdv8U8W1i1yxg6zlKWPnWrWMvJ0DI6gGQOmNpWnMW8=;
        b=aIga7JLicmd2ZVhWpKk9zxpLQRrbbDPkZdZLJEgDmVb9TJKFbFmIc8OGhUkRfe4+x6
         Z/RxyMHqYJ6pw3qewBCMo7QmNVXJFs5Yzv0VD9t72GHR6y1tAzcd7QamW+/fkU8h6STP
         QSLwwI0Ual9T52yNGuJzAKxMNqxIIlpPWiZvLz8vYEguTx+FKeu99XN4SVDJp6t16d4G
         hvH5yfnSF/qH3ePPHcBI84XWB2hLzGbm3cP/mGThOO4tw7RIt2TpKA8kaMGjRqvqbcJ9
         1troJ/4wZLIbjUnTEs6zcUHyYAOjwPWXkIgnvG6VgOhtuS9Rz/sxfuwzG378Gz01WEL7
         I99g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506115; x=1798110915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QCdv8U8W1i1yxg6zlKWPnWrWMvJ0DI6gGQOmNpWnMW8=;
        b=H/gNBUSb1o/4auLLwg7Ib8ksjyeGtM23/Z3ls4shBt+DmLIO/c2XwVo6ARuWtIGiSA
         9EBqiKDNUsIoMGc+p3ExKq4r/xyTOJbLA4AVO4jJRU6xMDEBdwoUSDqltVbQRnT0NRHE
         0y/nwdLfDS4jpa0AcwWYBKDxcdJKiFU5c1kIofXLLxicC2K65UWqsacAFI+OXFvHwekG
         y9bR1Gjzy1/c3qi2NtQTujnEdbxQ72GHClZW6zKolSiZVa23HGuygD+Is/v3Ix/N/jhl
         c1BdgfNj5qAQpl95e3gxftn5r3KCANnkmbPXga39xVk8i3nShf9nhOG84UHGEr+KpcEB
         9ROw==
X-Forwarded-Encrypted: i=1; AL+hErHnCgCiQRLiPvUDC9KCb3yDzILmRKwZT7Cfi9OqCGapQk0JrGPQTDoeOC+JdCpCkgDcTvr5kCnYTi0Ha93qazRS@lists.infradead.org
X-Gm-Message-State: AB4q+uFEoezkpBxV7BOU03MUkgqD3bN4xb0pn4ipm759K8DRyr7+QgPU
	IpHMlajqZH4QVgnQ/MVBhWnFGpnmuB57BNq2kd9VU8897fCC5t9WF+kKx4UPqIijgg==
X-Gm-Gg: AZFdTZdHJ5SmLC+T35MrkOAFr3yeghHe6bvVCGYsoui9eN8UeD9T+qzgdXdKlwuTWWA
	ksVvgW4wP314HHg53JHXau9+1FrsjG5eo/TZpWaJ4QQy9zmsVLXW7e4Dug8LWps1apEDh0M5DCx
	q88XUncDn/x6Baye90xBSecik/w3TCNj/W4gZmYvvaTqkVATKwzEIQu8AWsIfxfX+ZKO4gzJ2va
	+vizMG0PIJoyU2yyx1ZJfytjGkH3eRVACjSMl55cRIomLrm3/YJ+43LhEuuNaxXMiyb6zZLEYtb
	N2bDuraMKXzD8mE1mQ4g79Y7JxqZwD4vy4eK2iMqyhMNT/pvfc3yVhSuVG3gOhbe61JKKwHdfjI
	gI0RkCZTE6QrmIfthJ4hiyfu4hQm6ygrXQuky5D1ScolcLMU+gqNIsSEdUoFTXUxWw1t/JhOJjI
	o05XbU8FQr8HqrcK6McGUHQEnQ1hf2QZ1otlMyxdYgu+0QJ5Gcg9aVUiy4s2lgUybugQ4UrAhJu
	Clu/TlC9zJwse0JpXoA1rc+9az+PSggh1T8/ZNZptLnwhQiQTUhMEpoAHE6Ck9DRdC7yddvoz7h
	Q4FmKTZK0m350+TFyOH2PllyHJC5/9tNa+aLD2hdbjWaug/9aWDxR82AaXaNY4JhRmrYcLskPOO
	eUIb0/xCXEuHnKV/Uouogwc9zTpdK4heM5yB4svxp
X-Received: by 2002:a17:903:1b06:b0:2f1:83a2:7276 with SMTP id d9443c01a7336-2f53b48fe2fmr19911185ad.34.1797506115139;
        Thu, 17 Dec 2026 03:15:15 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54a95032asm13898865ad.54.2026.12.17.03.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:15:14 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: Zxyan Zhu <zxyan0222@gmail.com>,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>,
	Rohan G Thomas <rohan.g.thomas@altera.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next v2 3/3] net: stmmac: xgmac: enable the timestamp interrupt for external timestamps
Date: Thu, 17 Dec 2026 18:14:55 +0700
Message-ID: <4a155a3ff6cbffc68709c086c96db8f2e6f5993f.1797505982.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797505982.git.jjc@jclark.com>
References: <cover.1797505982.git.jjc@jclark.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_031516_296752_45AFF9BE 
X-CRM114-Status: GOOD (  16.18  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On an XGMAC core, external timestamp events are not delivered after
being enabled with the PTP_EXTTS_REQUEST ioctl. This was found while
testing external timestamps on a Terasic DE25-Nano (Agilex 5), and
independently by Zxyan Zhu on another DWXGMAC2 board.

This is because the timestamp interrupt is never enabled:
XGMAC_INT_DEFAULT_EN does not include XGMAC_TSIE.

Enable the timestamp interrupt while an external timestamp channel is
enabled.

Tested on a Terasic DE25-Nano: one event per second from a GNSS PPS,
with and without ptp4l transmitting.

Fixes: 76c16d3e1944 ("net: stmmac: switch to use interrupt for hw crosstimestamping")
Cc: <stable+noautosel@kernel.org> # XGMAC external timestamps never worked; fix too large for stable
Tested-by: Zxyan Zhu <zxyan0222@gmail.com>
Co-developed-by: Zxyan Zhu <zxyan0222@gmail.com>
Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
Signed-off-by: James Clark <jjc@jclark.com>
---
XGMAC had no external timestamp channels, so could not hit this bug,
until commit 669a55560e4b ("net: stmmac: Check more MAC HW features
for XGMAC Core 3.20").

Changes in v2:
- Added Fixes, Cc stable+noautosel and Zxyan Zhu's Tested-by.
- The message says how the bug was found.
- Dropped a blank line unrelated to the fix.
- Rebased onto net-next.
- Link to v1: https://lore.kernel.org/netdev/48d549481bd38de9be4cf9f5f05ede6274ba8d2b.1796744156.git.jjc@jclark.com/
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
index 062fd26eded5..1881149c1243 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
@@ -7,6 +7,7 @@
 
   Author: Rayagond Kokatanur <rayagond@vayavyalabs.com>
 *******************************************************************************/
+#include "dwxgmac2.h"
 #include "stmmac.h"
 #include "stmmac_est.h"
 #include "stmmac_ptp.h"
@@ -232,11 +233,18 @@ static int stmmac_enable(struct ptp_clock_info *ptp,
 		netdev_dbg(priv->dev, "Auxiliary Snapshot %d %s.\n",
 			   rq->extts.index, on ? "enabled" : "disabled");
 		writel(acr_value, ptpaddr + PTP_ACR);
-		mutex_unlock(&priv->aux_ts_lock);
 		/* wait for auxts fifo clear to finish */
 		ret = readl_poll_timeout(ptpaddr + PTP_ACR, acr_value,
 					 !(acr_value & PTP_ACR_ATSFC),
 					 10, 10000);
+		/* On XGMAC a TX timestamp also asserts the timestamp interrupt,
+		 * so enable it only while an external timestamp channel is
+		 * enabled.
+		 */
+		if (priv->plat->core_type == DWMAC_CORE_XGMAC)
+			stmmac_mac_irq_modify(priv, on ? 0 : XGMAC_TSIE,
+					      on ? XGMAC_TSIE : 0);
+		mutex_unlock(&priv->aux_ts_lock);
 		break;
 	}
 
-- 
2.56.1


