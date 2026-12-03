Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2239C606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 06:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PLqB4Pjm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndrJ+m7a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9VxlA4HIi9lsB1fXgqCryTMcank9UUPkZPrGgWzYQWE=; b=PLqB4PjmGAjE7e
	HiIQtowS/AX4kzbslZJ+ThtofbBdsMnuf0ThYjItAdLX8cu/vSagZnkVFSTUqIM1Sm+fNk04TDT7C
	ULBN0yeF+a4WrGEuGt6CKhNi7VMyAhW3LXOtlyWCjPiqP/LaopTBGRn40Lm+gg4BKFnMP44x5vQ6O
	2k+29w63i+w2Hty01k4IB87k9hjPwhKBulhwBX+kEt3nMjetUgNYgwVNS6BN4U+FhprA0pfgVvE2C
	tnNDed22O/bnIcghlmrlNqv3yqcULTqFpqiz/rgMSlpQqrW8r71RJxcRajl7uWYj9bmyPDOMJSpt0
	Hqo+CAO762+OfbZdG5HA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0PP-0000000DfgT-3g0M;
	Thu, 03 Dec 2026 06:35:11 +0000
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0PM-0000000DfeX-2bj5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 06:35:10 +0000
Received: by mail-pf1-x432.google.com with SMTP id d2e1a72fcca58-8b32bc605d9so6720815b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 22:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796279707; x=1796884507; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9VxlA4HIi9lsB1fXgqCryTMcank9UUPkZPrGgWzYQWE=;
        b=ndrJ+m7artzKwJJfpRn3Y2PVbondluUZaJpjYUHnI9g8ATHT1kMtpdkY9K2BIKh31O
         +rxbasv/UXbPGQ/57FyP2gE1kDUyRo9TI/z8kAg/10hRnPXcldDLXw/pDu5cVbeAAZT0
         o0mLXUOu5XUv0zwlt9gjFpYR+vW0JLKKiEMD6Fjz3bz+ImmVuf0aePzeWjZFCFPdFPhU
         3iHdeClAk3x2rDBCGcIm1JloZnCPZ6N6twvRDk+FkxazQdrVMvhkH5tZ+USAO3ZmlDvX
         CyenYGIZs3lO/tlHtRJzGw1H8B2s3v6WTAWjhmB9agCCUHK4aEgL33bcSF4q6eMB8Nh3
         WJ4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279707; x=1796884507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9VxlA4HIi9lsB1fXgqCryTMcank9UUPkZPrGgWzYQWE=;
        b=uK1wa1cw2HPJrvCDei2FtZZOAe5UxGF7o0zIfZSCRFrMt2U3mLLhI/s7GGi1F6j+Lb
         ChYtey/JR246PHf6zM4d4sYVuExBrNTw2frwwYevYvkLRjBzGXUSf/jTMWdLEOVhZ7mj
         +0u5A/Wl2iFDXkOiiuXCq2I7nUGfoX3zI66mioeWr2t5Yqfz+6efqsx0p1nFrmSKR5H5
         KEXJUvoJXwcIFJA2+21+1+P/Sq0LN3+SPpQNQYpMwi+j8M5bhIVzjffDRLRxqT4mbEAE
         Kk6KtNbadDmTub59W+j2KaTc5G7Zrq++NxohuhCbEILBcITdPfhVCK8RIy8AMJIIPaRc
         Mpog==
X-Forwarded-Encrypted: i=1; AL+hErG+BI5sU01I3GB44N27cAEG1CkxMzdeNIILRqKVA2H6pC41QkwJU443+Us41ITlM3PJO6c0ew8oP63RQIZZ9lqn@lists.infradead.org
X-Gm-Message-State: APuU4Z+db13ABJV8A6XgvDLIk01VMEy/WKImLbe1LIYTbMosFII2Aqeh
	YqAj9JuiuEwhT1LPOHiva5bV2JThaHRImQGYMdx0u3akdNlte4yQhedT
X-Gm-Gg: AZFdTZf78T5ZC9sYnksjYjN6ItJxf3ycCKopt1s9ZlGiSf49mm0aig22TZ3yyBl7Z+D
	PHCDwsJK38SKsqTxJNNLHPTZzQWN2gvncmn3+6GhykFjCUQBW877fTrc1xCrf2SJt97DvIP9jT7
	9a5DbdFADH+XZk+MT9fADaIlqY/Hern5/SuYfnFV+35UYnL2Ujfb7Kc4Sk+/MWbj7CcUmYebs6U
	LxCXrodIGqreRtm3A0t0qLneVnmkC00A3X0TZevLHtr7fN/PmXbFDTSHrDCDEX75dTxHK8BUVUZ
	QeyT1bIXq4HlXU5pziYoY2wxPDLQYZ+u9TRyrqFFKcx/iOIF0AKzR3P3y2zsk8IhGZyhlPBrEbt
	uwmLbkBqbFGadlvOYbDWC6+frvHymJBEQ9eZwdaevlD8ranxEIdKhpHJbP2QPNmrFs+cTsSOY/U
	nhWez7tUR9r38XS9BXkAOxDU0W6fNPXq5V2rt16D7wiQv2kV+x+IKxZg0mVS21hwruuXauZL+Vd
	gLLSRDY+V14HIcj999zaGKl6bxMXUcwJ2Xj9KQnDSHg9MnPpVXP8QD0udF24AwRD9lPnhGOd69N
	49Xs2qixgjvB+Rh7Cq5SZkedb3v5+utM3E+3zDiX9VZNE/Ohyg8dGKwl9A2c7OQKfMo+Fvi9S+5
	qFJ/SyDClZgQQNuDy20vCEIXZhRwNvCGLt8pTa6q49e6q
X-Received: by 2002:a05:6a00:1817:b0:8a0:5f63:5521 with SMTP id d2e1a72fcca58-8c8792bef60mr41237902b3a.8.1796279707448;
        Wed, 02 Dec 2026 22:35:07 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1e2f3sm22767820b3a.54.2026.12.02.22.35.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:35:07 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>,
	linux-sound@vger.kernel.org,
	Kees Cook <kees+treewide@kernel.org>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 2/2] ASoC: bcm2835-i2s: Check clock enable return value
Date: Thu,  3 Dec 2026 13:34:34 +0700
Message-ID: <20261203063435.13517-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203063435.13517-1-phucduc.bui@gmail.com>
References: <20261203063435.13517-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_223509_693148_41414808 
X-CRM114-Status: GOOD (  16.31  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

bcm2835_i2s_start_clock() ignores the return value of
clk_prepare_enable() and marks the clock as prepared even on failure,
so bcm2835_i2s_stop_clock() later disables a clock that was never
enabled.

Return the error and only set clk_prepared on success. Propagate it
from .hw_params, and skip clearing the FIFOs in
bcm2835_i2s_clear_fifos(), which cannot be done without the clock.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/bcm/bcm2835-i2s.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/sound/soc/bcm/bcm2835-i2s.c b/sound/soc/bcm/bcm2835-i2s.c
index 68be1ded6f93..f367ca070e3a 100644
--- a/sound/soc/bcm/bcm2835-i2s.c
+++ b/sound/soc/bcm/bcm2835-i2s.c
@@ -125,22 +125,29 @@ struct bcm2835_i2s_dev {
 	int					clk_rate;
 };
 
-static void bcm2835_i2s_start_clock(struct bcm2835_i2s_dev *dev)
+static int bcm2835_i2s_start_clock(struct bcm2835_i2s_dev *dev)
 {
 	unsigned int provider = dev->fmt & SND_SOC_DAIFMT_CLOCK_PROVIDER_MASK;
+	int ret;
 
 	if (dev->clk_prepared)
-		return;
+		return 0;
 
 	switch (provider) {
 	case SND_SOC_DAIFMT_BP_FP:
 	case SND_SOC_DAIFMT_BP_FC:
-		clk_prepare_enable(dev->clk);
+		ret = clk_prepare_enable(dev->clk);
+		if (ret) {
+			dev_err(dev->dev, "Failed to enable clock: %d\n", ret);
+			return ret;
+		}
 		dev->clk_prepared = true;
 		break;
 	default:
 		break;
 	}
+
+	return 0;
 }
 
 static void bcm2835_i2s_stop_clock(struct bcm2835_i2s_dev *dev)
@@ -154,6 +161,7 @@ static void bcm2835_i2s_clear_fifos(struct bcm2835_i2s_dev *dev,
 				    bool tx, bool rx)
 {
 	int timeout = 1000;
+	int ret;
 	uint32_t syncval;
 	uint32_t csreg;
 	uint32_t i2s_active_state;
@@ -173,8 +181,11 @@ static void bcm2835_i2s_clear_fifos(struct bcm2835_i2s_dev *dev,
 
 	/* Start clock if not running */
 	clk_was_prepared = dev->clk_prepared;
-	if (!clk_was_prepared)
-		bcm2835_i2s_start_clock(dev);
+	if (!clk_was_prepared) {
+		ret = bcm2835_i2s_start_clock(dev);
+		if (ret)
+			return;
+	}
 
 	/* Stop I2S module */
 	regmap_update_bits(dev->i2s_regmap, BCM2835_I2S_CS_A_REG, off, 0);
@@ -424,7 +435,9 @@ static int bcm2835_i2s_hw_params(struct snd_pcm_substream *substream,
 			dev->clk_rate = bclk_rate;
 		}
 
-		bcm2835_i2s_start_clock(dev);
+		ret = bcm2835_i2s_start_clock(dev);
+		if (ret)
+			return ret;
 	}
 
 	/* Setup the frame format */
-- 
2.43.0


