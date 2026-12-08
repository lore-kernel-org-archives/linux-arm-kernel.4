Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9CBA606A682
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s5XWg+6f;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a95/8hU1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VR2RNygHpv71oiTdBNY90a/3SL0a93/3CnnfzPx4KaI=; b=s5XWg+6fBEZCCP
	UnfAAaKnEx1odUYGH90VNbJaYehVNwvMRjzEEKT2mH2b28Ax1Sh3WibZWGyFeGNd0Eu9JqdXuBSGH
	Rvmx6NfRU25LMGulF/HGL3R3W0zyl7Z9tP8O3fsyKYZ4XbzA+O4hecI+e+NUz32FbHVesY4JptaIr
	1egBH6eLyrXFqSYIUVAI3UBpcme/EiZ+f2FYL11a4XO5N7xreBoIS+XlnSF94ihFgaI4WZaO8NrWh
	h8fHnTzlcK9//nP4NvFbMnBv+ejyMNd5FThd75Rk+4rwq1gXFpygd0cEq7/xPATUFSUTg9ludiMzd
	m4E2+nzgvcHr9qioYF3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxFG-00000009RfJ-01lR;
	Tue, 08 Dec 2026 15:36:46 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxF3-00000009RWW-2X3c
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:36:42 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-cde84cb8803so1628731a12.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 07:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796744193; x=1797348993; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VR2RNygHpv71oiTdBNY90a/3SL0a93/3CnnfzPx4KaI=;
        b=a95/8hU1ACFWDjZiVmp2LrTy3LKXbduT0vRgVRrRN5E1DONLmK9Jih6m/DEWskcBso
         INak9H0VLbaMnzxcZYryOn9IhXOPBWQFZxSyOCDHaRMccq3s58rx2y45tIqH3amVIRzm
         6jtSyYAVdnxU4FDI9ettYRB9sIqyaUrXqUCq1kvN/aFwAMA+jXizaRBy0tx4hcWfnEsq
         dyZlJSl38SuYTz06SH//KRIu4sqdL6mA9Bd9Kk+A6xet1+ggL+Es4YQc3u9JN3r9mBrD
         8SBLCFS8eOYbWxEcR0TvI+YRpHGXw0ABbuAe4UD1lNmHOOdHGaaO9MAFwxKNuxSUD57Z
         6TwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744193; x=1797348993;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VR2RNygHpv71oiTdBNY90a/3SL0a93/3CnnfzPx4KaI=;
        b=OCl9Os0fcW09yz+foXNCZ1rx/7l8M3lZHbqHm8IjWNJkJxVE9d2KdHt908QLiSbEFX
         ssre2ShBWRLjBxoBOm/2s50Ml6/7sk5Lr51cX3qOqnPiK2zNpDXmxsiusYw+4JqiA/eo
         l3HtAGbS1xrlmgiz3MAxMsD1Mv6i565OfTtNuxVefxGaqbpMBVRCj1a3L4GTOhJaA6wj
         95t/vdvMpYCLIiXJjMvx4KZLqU8uboEGpGyjzpVAFOA2zEATRSsAFQ5PQjmE6nrohv52
         WZJhhmMWT6DgDKnxznJSt+NtcOFPrBejjqGYFi24+Du+zYkSIfvuVzaOM80J1oRrourR
         h7Vw==
X-Forwarded-Encrypted: i=1; AL+hErHpZ4ykUdJMYzsbG1cozT2vvEhgIoW2YXKrPJO4127A1OpCeCvU6wsRcHdW+tnss00J9ao4ubhA6y/t92ZLNmra@lists.infradead.org
X-Gm-Message-State: AB4q+uEAt0pPV4NDfrszjEmRm/hwTRFkdgoxrTBiDtyDIzHbOEgTArFt
	+vgX90ZIonZo6Z9xxe3ftXke8m+9PaBp91oK2bfdxW7gO6TNVR2f0py2bcFN1V0eTA==
X-Gm-Gg: AZFdTZdIEFGG8kGOgzhkVlJeTiViVbUgdVnmJYyVZp2cFTkDmP4b/R/9NHfRoNrvcVZ
	iXl0NN4WP/u+Dlu/wYRLc/3hEMPY0A2fRq9kROzGVNr4i7BBPi9m6LH2sBWT4KNhXGEEJVTSSbK
	F+3V7AVtawY5JwHsSTUhAoNcILkq7bOKEJUSdEZXAuWByxNlsLHjtnAK8G3dRZhQIz9rGlliYeY
	fBecFoEW7bVZk2uYYQTrs/LbHh9ZaeVqJ8KwbsojD3H/7HwmcceMnbKwm2q5ECbEtudr9/oDf28
	dWJZMmGcwxQ6pRgVIf/OAIZPfPpjaQ/uvDfyiEDcMRBoGw8zGWReeSoa8K1XLIbmSnP1Ohmy6pB
	MjOG5OMSydQxm8sQyV2UxttiAw64ai0j1Cdr/3h/Pe70ccVNLwoDGFamq/UPzL6tWbrVMsDzFCP
	Uh+kPJFoiexyRluHLiY0hSzB5D7+S6c2VszQGIgYg3z6YUIs0o8CFSwPRV8p2cJj+lFZbUJvl89
	gtF0S7Yqov2tdlq8iSVCHOqoExpxWazr/tK6elSFSf6doVPL/nALrI4CEpHu8cFb5DGFPkjLBtI
	/lQS0ZNgsAszbCRAaT4cQeR3rA+u+i7tE4YYRSvmIHvJ5Ep3x+WiP7Vg9uc0/acFcRP8dCHk2/h
	CzORBAbT8kKzyVnURC9Q=
X-Received: by 2002:a17:90b:4a84:b0:3b0:ce1c:e74f with SMTP id 98e67ed59e1d1-3b5e0636945mr13499655a91.27.1796744192486;
        Tue, 08 Dec 2026 07:36:32 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e00458ce9esm5393874b3a.56.2026.12.08.07.36.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:36:32 -0800 (PST)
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
Subject: [PATCH net-next 3/3] net: stmmac: xgmac: enable the timestamp interrupt for external timestamps
Date: Tue,  8 Dec 2026 22:36:12 +0700
Message-ID: <48d549481bd38de9be4cf9f5f05ede6274ba8d2b.1796744156.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796744156.git.jjc@jclark.com>
References: <cover.1796744156.git.jjc@jclark.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_073633_681459_722945FD 
X-CRM114-Status: GOOD (  14.91  )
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
being enabled with the PTP_EXTTS_REQUEST ioctl.

This is because the timestamp interrupt is never enabled:
XGMAC_INT_DEFAULT_EN does not include XGMAC_TSIE.

Enable the timestamp interrupt while an external timestamp channel is
enabled.

Tested on a Terasic DE25-Nano: one event per second from a GNSS PPS,
with and without ptp4l transmitting.

Co-developed-by: Zxyan Zhu <zxyan0222@gmail.com>
Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
Signed-off-by: James Clark <jjc@jclark.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
index 062fd26eded5..0b8b65c42324 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
@@ -7,6 +7,7 @@
 
   Author: Rayagond Kokatanur <rayagond@vayavyalabs.com>
 *******************************************************************************/
+#include "dwxgmac2.h"
 #include "stmmac.h"
 #include "stmmac_est.h"
 #include "stmmac_ptp.h"
@@ -229,14 +230,22 @@ static int stmmac_enable(struct ptp_clock_info *ptp,
 		} else {
 			priv->plat->flags &= ~STMMAC_FLAG_EXT_SNAPSHOT_EN;
 		}
+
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


