Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5BA5606A333
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iVlHFzSW;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pAdy6Iis
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QpjwA5NHF8WkRTx+esSF3PMnMMUmHi0sacgdUwJ1Xfw=; b=iVlHFzSWQOsPLk
	WtC9hGLaXM5tNAZ5rhPxlv3zhjgUswzMFptWi3mxgJYBNpy+X2v3+UR2Rmw8r6eYO55nllVmiweaH
	zRrppZaEcZj/DkFOGEpDA54lvBKFdJPYnTs8ooWQ61B0IFUdMMjFQWALeR6AdTK2ynv0TF5AQjq/9
	SpdfNjjVimeqNfuRXMw9W7Np74ViWvqogwLIPKXkcGu5PWtZxiN6JQrsxO4le0TBeWAUX3Pio9SNY
	TTrSBxtrxjEUxhqpP/Ji6MNec6K8kWhTGi2K0JzJOFU5ujpF9kmGejL9cz/d9+k19RDHNbpc46aqm
	adqqiLroLpvwSc8BKJSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAE2-0000000GfpJ-3Ui9;
	Thu, 17 Dec 2026 12:04:46 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeADv-0000000Gfl5-0LaS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:04:40 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f47a86637fso3937365ad.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 04:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797509078; x=1798113878; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QpjwA5NHF8WkRTx+esSF3PMnMMUmHi0sacgdUwJ1Xfw=;
        b=pAdy6IisiL15nx1utOzwdWJgRiSg1/xdSB3CFBhTETbQAwiiCu6VsCpoOckZIzMVzd
         0bHV0FUkd+ML+cYPMpxMmT0yvfoQPu7W07dRtOFtvtXjSGNM96mYhtK9tfpBsnL4oBGq
         rlnztbR8lHVgXItHBxVr522NLpznR62yGAJGZ5gXy9K3Znz2NGYXcRfmpjiWuj5expat
         yGJDFhoD82ApqofVXvcIHJdATLkH0SXTQMtYqm8HdLXxuSh1Vic3Sb5Gs+zrrggSSLM1
         bGYM6MsZNpYT4weUVSAP/OJeNfb/XPFPYkupepR7gOvZ7TRqoetyBF057mA4icc+uLtj
         QXQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509078; x=1798113878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QpjwA5NHF8WkRTx+esSF3PMnMMUmHi0sacgdUwJ1Xfw=;
        b=MiLAAvG5phqq937gR6EIp6O+w4U3jnAPtA2IqJXSrqam+DaI6XxEqnmBeLxPADL168
         GgHjaEATVR0qEIYONgc1hJoJPZQVVgktzeEKJ+sqMElHcWaaqXALDkXXE0BA/ltcgivg
         vUotq9IUJx2fTmMO87Ku1D/MWPVe4GCnfpR72SxA0i98/9yUbjZg2EhN8zheWextLyWX
         A3OeIe4q4LKubqmGlsSMNFIWAw4GwIcsMxcOgcUTbrJCFbugVDm6dw+lCakPtQnQqtJU
         bGeYt/Yl2Ay+XNBZ6E7umR3bTLaBzapKrdoIL6OdX2T4NTswRLKBCibA6uGWeKGTPJ8g
         Ii6g==
X-Forwarded-Encrypted: i=1; AL+hErFpYRHCY3U/rPleIB7trtnPRjoM+cRTgmKnPPvPFDiNiayKa0Fh8hK801JX0fPppzi/celUjwXkZyzO8DrgN//y@lists.infradead.org
X-Gm-Message-State: AB4q+uEhwjo0mH9kL5x7jgtkbeyNCVB5crEZrHrBzHn06VZDebCAXbnq
	orpaZLJVHt/ZPbgc0TjrGlxkqzi9CUp/DJczdjbUoegk0WbomPPj7/TjEFJb50nq2g==
X-Gm-Gg: AZFdTZe6g960YzFRIarqpHhLodgaPM331gzS+2wGpijezXC4EdX+xVecfrr1noj1n3q
	MKvKG/REUYa9EP3le5Rmpj9X26Xtmo+CtHVSgq5VUxZX7GEftYSr8vIvn/tni6Htl2Eaoa2S9eZ
	0WJatzaA3cxee1mTX9GJ9JgXNN8Rachji5tbPJwwbC7/I9F98rx+L2GUCLQB6LMqyqx4SqVhQcy
	iIdAArCUumZYo/uEnzKnYedcNGUB1fNDiNSQ7HsgEKLBPvFGP3zgk2eYj4xqeJKTE/dpaA7jF44
	mYMdll0hmS0LxTt/MMey65nw6c1HfecsWQN0YX8pztw3vXl5QGy2gwResgH/cGRTEVrDokuH/rH
	Ko8OLWCqd20izVqe7ANXVwPBI1Kzxr0TKRNkLo5bbYGOPDbZPe1dCVZvFceRvJW6N42CyQpG0RV
	wo8bj/SmZ2gK+QuJdzdPEL1Wo7lOyzzV+g3zEFnw51DZxbHvnOLeA9P+RAIi6kn6Xfi+OEFe0M6
	TmjcovXD34G4yNsEFj3BeYx0Chfr94Zrodsfc9FLs0BjWblKGC7AAAWG+hG5FopCRatbANFxbYq
	6bFNcKd1fBQoHiJjn4La6jvdQpqpNtmsQJ9n21Ublw8xMLFkXIZkYk8KdLA+JeSs15EzMCoqcIZ
	MJaxW9PNifoof4HOIPhLXJo1wtPXO0tgiZMfMDpCa
X-Received: by 2002:a17:902:dacb:b0:2ed:cb6b:8b96 with SMTP id d9443c01a7336-2f548a2e043mr15724665ad.23.1797509078162;
        Thu, 17 Dec 2026 04:04:38 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6a8esm73194715ad.61.2026.12.17.04.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:04:37 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Furong Xu <0x1207@gmail.com>,
	Serge Semin <fancer.lancer@gmail.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Jose Abreu <Jose.Abreu@synopsys.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 2/2] net: stmmac: xgmac: fix disabling flexible PPS outputs 1-3 before core 3.20
Date: Thu, 17 Dec 2026 19:04:21 +0700
Message-ID: <20261217120421.1533890-3-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217120421.1533890-1-jjc@jclark.com>
References: <20261217120421.1533890-1-jjc@jclark.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_040439_152860_E081CAD7 
X-CRM114-Status: GOOD (  15.97  )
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

On XGMAC cores before 3.20, disabling PPS outputs 1-3 with
PTP_PEROUT_REQUEST after a MAC reset returns success, but the output
keeps generating 1 PPS. This was found in the netdev Sashiko review of
the enable-path fix and reproduced on a Terasic DE25-Nano (Agilex 5,
XGMAC core 3.10), where PPS output 1 is the periodic output on JP1
pin 6.

In MAC_PPS_CONTROL on XGMAC cores before 3.20, PPSEN0 switches all PPS
outputs between fixed and flexible mode, and PPSEN1-3 are read-only 0.
While PPSEN0 is clear, every output carries the fixed mode signal set
by PPSCTRL0 (1 PPS after reset). PPSEN0 remains clear after a MAC reset
until an output is started. Since commit 95eaf3cd0a90 ("net: stmmac:
dwxgmac: Add Flexible PPS support"), the disable path has written the
stop command without setting PPSEN0 for outputs 1-3, so those outputs
stay in fixed mode.

Run the PPSEN0 check before the disable branch. On XGMAC cores before
3.20, disabling outputs 1-3 while PPSEN0 is clear then clears output
0's field and sets PPSEN0, stopping the fixed 1 PPS on all outputs.

Tested on the DE25-Nano: disabling output 1 after a MAC reset now stops
the 1 PPS instead of leaving it running.

Fixes: 95eaf3cd0a90 ("net: stmmac: dwxgmac: Add Flexible PPS support")
Signed-off-by: James Clark <jjc@jclark.com>
---
Changes in v2:
- New patch, fixing the disable path for outputs 1-3 (Sashiko)

 .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 21 +++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index 49c9cd44aaab..828abe001680 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -1170,16 +1170,6 @@ static int __dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
 
 	val &= ~XGMAC_PPSx_MASK(index);
 
-	if (!enable) {
-		val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_STOP);
-		val |= XGMAC_PPSENx(index);
-		writel(val, ioaddr + XGMAC_PPS_CONTROL);
-		return 0;
-	}
-
-	val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_START);
-	val |= XGMAC_TRGTMODSELx(index, XGMAC_PPSCMD_START);
-
 	/* XGMAC Core has 4 PPS outputs at most.
 	 *
 	 * Prior XGMAC Core 3.20, only PPSEN0 is writable: PPSEN{1,2,3} are
@@ -1199,6 +1189,15 @@ static int __dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
 		val |= XGMAC_PPSENx(0);
 	}
 
+	if (!enable) {
+		val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_STOP);
+		writel(val, ioaddr + XGMAC_PPS_CONTROL);
+		return 0;
+	}
+
+	val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_START);
+	val |= XGMAC_TRGTMODSELx(index, XGMAC_PPSCMD_START);
+
 	writel(cfg->start.tv_sec, ioaddr + XGMAC_PPSx_TARGET_TIME_SEC(index));
 
 	if (!(systime_flags & PTP_TCR_TSCTRLSSR))
@@ -1237,7 +1236,7 @@ static int dwxgmac2_flex_pps_config(struct stmmac_priv *priv,
 }
 
 /* Whether PPSEN0 switches every PPS output on XLGMAC is not known, so leave
- * it unchanged when starting outputs 1-3.
+ * it unchanged when starting or stopping outputs 1-3.
  */
 static int dwxlgmac2_flex_pps_config(struct stmmac_priv *priv,
 				     void __iomem *ioaddr, int index,
-- 
2.56.1


