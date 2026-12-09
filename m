Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E354D606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 11:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zu2Z4Li6;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=r6uKo883
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=D9wprjg2kB9szjh5pdQzZaf6R3187kwaf4Cdt/dfJP4=; b=zu2Z4Li6RudMIYBgKLq1kTFsFE
	TKGSbXuB4R2ocjXu/GEQ2YN6uVkt8EjsI/c2v3wSWZqv3zxERme9IYdna5f7/7OfLj5CUdZAavZyL
	2mElex7hPjugmwjClVeHuDJNwAZRTvEng1xekZGRUwGay3gdZ6LFRYvdCxeEU/R/Mjt68dyLog+aP
	vfBEdhw2qGjhucD2Wtn8a3Uf0PEZxoTGXHW9NS+cSkaU3qe3y2HfitGsGwkksSGaYTDf27/MzqUYb
	oUr9/4oeMMqvvj34VxHnRi3OH+1nFKPmmA5awrVVlWl3U828u21GZA/kduz42A2LA887ly1Dnru8c
	tJh82f7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFs1-0000000BqCo-3ib1;
	Wed, 09 Dec 2026 11:30:01 +0000
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFry-0000000Bq92-2Dmz
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 11:30:00 +0000
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so1087789a12.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 03:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815795; x=1797420595; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=D9wprjg2kB9szjh5pdQzZaf6R3187kwaf4Cdt/dfJP4=;
        b=r6uKo883oDkuMPG7ZwsNw3IsgBwTkZE9vn6hNh80t9bYkkkUwW1S+3POD9oS9Y0NWZ
         8N9+Jghb3FozDBa1b8X172oh4Krn0PwxbKS9VVGHg3izDl28RV9d+9MKLOj4csTDPW6r
         1O9y9yCRnGueJihtue5cVYoOZVo6toj8I4G7AKpr9gUQKnnYjI0/7UgTfuXotUZG8syE
         XErCXe2mqkx3sQblm3kT5x60Uwdw8gzvLUBi9pMeRt7tK4tf15BEadY2vA6lJiBS2FT6
         h6IdHaXb2rPenv/N8fUKxESZUvs82zi0J/oX9fkL6aX/ZWwvLK4maoGmG7uO0Wk6s3Ao
         I72w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815795; x=1797420595;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=D9wprjg2kB9szjh5pdQzZaf6R3187kwaf4Cdt/dfJP4=;
        b=vpB/pxDIRaZsuRYLZxZeABTvOeBBENzlhM24Urdybgo3nrny4W2vyDkOxLBwyyqpWz
         X2g9K2cyIzh1EZwUTgijuADLRFRf+B3yTB/UuLdiXHYW6spa7qxU9R4B5p+scyTf/cVN
         opPSFTyLmuQArwuwLLA/kKJg9JVt+5KPYA74GHs/gTQH/N0qMGcv3HIMiX9G8oNzWsdn
         gE5E4bvyvY66YILH8pFKIjVpm1g1cL1TWLRh7zBwXyl3cIkmr5w5wF1LKczmCaFh5CRz
         3TJH9JlQTHQdp0gMfrh8m9q1tRdvTfoRx/Bbl0a9co3dwZnM0xpGYpnDI5AC+N7DDdEb
         W9lg==
X-Forwarded-Encrypted: i=1; AL+hErFijawsJR/XdFDBN6M6GMNFKrNWvTdC+v9xKxmG48knF+y9iQx0rowQq9sd9KWT8R6ptV4j5+ZFkYZ6P7orWGeJ@lists.infradead.org
X-Gm-Message-State: AB4q+uHKuzc3+uOMFMszObmpDun8TGoCTJLqKg8UgQqDfWAgIQUdYFlE
	NKKHge1Uj65QUDtdjOk/jO2BT4tozh07oCuU78A5WC1K80BziVIpP/GUj4bz6iq2kzQ=
X-Gm-Gg: AZFdTZc/v2XkMrjyZam4wC9sos1x/v6USddOvBYErB6BrLtVc7RXvMX1YxuzcT687WO
	s5ErHtl5ugVb3og20M+mDaNihJB8/wcif8r5SCHFehiONIKGfTswfiinYRAahuKDjTuW9BD2sYp
	zrcvGQTtSFhetKbE7faC6ehKdPUAhxPlgoH26BOnfuzTqzcxqL/gErtGh7qEfnwlRIZjBrD/SIg
	SI4l9docdsv1ZFeJ6JVE2WfNBBLIQXPt8Ws5wbdqpxON0NaF+ouXfFAz9/RKH7utx6J4GXo7lB3
	Hg5ao9wegQeoSwXwb3cCfdEVDhulG3oo/7C1uuBnmsHZ10UL6K1IQYtfNgmfImV/nJL6toSdR31
	CqT5cFYFkV2a0msFu+V3Fj13ZWW9eR5x6TysPErCYenyfm/IUcJy1uJycgFySkMI2pvQ0OzpbVS
	5PQ6Q+u4lci9GcqGjRkbRZAmtq8TMQKdBokkAMYVS8pcQ2g4rpxL/hmfWjG5EIsd9XkVdRh+KD5
	YUC5WtLk5+Mb2WfazdHxVhtAl4+NJKGrxNwUF9bSWUlb0hs0X8kjJILVTmLRxwCJur48AhXKTlr
	CMsGYoLyVEJLCpNbY7tXj9zL5ifOVHFQwP0iTTtEioOeUV4Ur/uKvZwU/uzBPGujkfL4yJO6BZw
	e9jgWPbC+HmovucXlXw==
X-Received: by 2002:a05:6402:2803:b0:6bd:7b92:bf31 with SMTP id 4fb4d7f45d1cf-6be65f605bcmr1323648a12.38.1796815795321;
        Wed, 09 Dec 2026 03:29:55 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66671583sm600632a12.32.2026.12.09.03.29.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:29:55 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 09 Dec 2026 11:29:53 +0000
Subject: [PATCH v2] phy: phy-google-usb: reset USB3 PHY before init
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-lga-usbphy-init-v2-1-295f8b9ca13e@linaro.org>
X-B4-Tracking: v=1; b=H4sIALA7GWsC/3WNwQqDMBBEf0X23BQ3lVB76n+Ih1g3yYIkkthQk
 fx7U+9lTm9g3hyQKDIleDQHRMqcOPgK8tLAy2lvSfBcGWQrFSL2YrFavNO0ul2w501oJbv7TZE
 xUkFdrZEMf07jMFZ2nLYQ9/Mg46/978ooambqqCU1YY/Phb2O4RqihbGU8gX9FVYArwAAAA==
X-Change-ID: 20261119-lga-usbphy-init-a624836eff26
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, RD Babiera <rdbabiera@google.com>, 
 Neill Kapron <nkapron@google.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-phy@lists.infradead.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_032958_623257_E08AD80F 
X-CRM114-Status: GOOD (  18.83  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

google_usb3_phy_init() assumes that the PHY is in reset and that the
Type-C Assist (TCA) block is in its power-on state. Neither is the
case when the driver probes for the first time on Pixel 10, where the
boot loader has used USB before: the PHY is out of reset and
operational (lane0 phystatus is low right away, whereas it takes about
12ms for a PHY that really was in reset), and the TCA has been
switched to USB already (TCA_TCPC reads 0x1).

When the PHY is initialised in that state, the soft reset of the DWC3
controller hangs in about one out of four boots on blazer (Pixel 10
Pro, 12 of 50 boots), with DCTL.CSFTRST still set seconds later:

    dwc3-google c400000.usb: DWC3 controller soft reset failed.
    dwc3-google c400000.usb: error -ETIMEDOUT: failed to initialize core

In addition, google_usb3_phy_power_on() waits for the TCA to report
that the transition to 'no connection' has completed. The TCA starts
that transition by itself after a power-on reset (TCA_TCPC resets to a
request for it). Without a power-on reset there is no such transition,
and the wait only succeeds as long as the event is still pending from
earlier. Just asserting the PHY resets before initialising the PHY is
therefore not enough: the event was gone in 8 of 32 boots then, and
powering on the PHY failed with "PoR->NC transition timeout".

So, before initialising the PHY:
* assert its resets and drop the reference clock request, which is the
  state google_usb3_phy_exit() leaves the PHY in
* clear the TCA's events and request the transition to 'no
  connection', so that google_usb3_phy_power_on() waits for a
  transition that this initialisation has caused

The resets are kept asserted for 1ms. That is the duration that has
been tested, not a documented requirement.

With this, USB came up in 20 of 20 boots on blazer, and in 25 of 25
re-probes of the controller (unbind and bind of dwc3-google).

Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB PHY driver")
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Reviewed-by: RD Babiera <rdbabiera@google.com>
Tested-by: RD Babiera <rdbabiera@google.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v2:
- rebase onto next-20261208
- collect tags
- Link to v1: https://lore.kernel.org/r/20261119-lga-usbphy-init-v1-1-1de4e0e6b191@linaro.org
---
For now, I've not added stable@ as the phy driver only exists since
7.4-rc1. If this patch isn't applied before 7.4 comes out, it'll need
the tag.
---
 drivers/phy/phy-google-usb.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index 2acdb2b0e534..4d70b2f1cfe3 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -8,6 +8,7 @@
 #include <linux/bitfield.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
 #include <linux/kernel.h>
@@ -366,6 +367,25 @@ static int google_usb3_phy_init(struct phy *_phy)
 		return 0;
 	}
 
+	/*
+	 * The PHY might be running already, e.g. because the boot loader has
+	 * used USB. Start from the state google_usb3_phy_exit() leaves it in.
+	 */
+	ret = reset_control_bulk_assert(inst->num_rsts, inst->rsts);
+	if (ret)
+		return ret;
+	set_pmgt_ref_clk_req_n(gphy, false);
+	usleep_range(1000, 2000);
+
+	/*
+	 * Request the transition to 'no connection' the TCA does by itself
+	 * after a power-on reset, and clear the events of what happened
+	 * before: google_usb3_phy_power_on() waits for it to complete.
+	 */
+	reg = readl(gphy->usb3_tca_base + TCA_INTR_STS_OFFSET);
+	writel(reg, gphy->usb3_tca_base + TCA_INTR_STS_OFFSET);
+	writel(TCA_TCPC_VALID, gphy->usb3_tca_base + TCA_TCPC_OFFSET);
+
 	reg = readl(gphy->usb3_tca_base + TCA_CTRLSYNCMODE_CFG1_OFFSET);
 	reg &= ~TCA_CTRLSYNCMODE_CFG1_XA_TIMEOUT_VAL;
 	reg |= FIELD_PREP(TCA_CTRLSYNCMODE_CFG1_XA_TIMEOUT_VAL,

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261119-lga-usbphy-init-a624836eff26

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>


