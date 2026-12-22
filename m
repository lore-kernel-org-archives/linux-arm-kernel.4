Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01033606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z+7z237/;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kjzVR9t+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BWeERBcD2Uiy1Hehh12fSJYvH8hOhc2YT652hew8Vwo=; b=z+7z237/aaMUF7
	h1Vpo7VkuHiwLkrVe0kf60aO1i3NlD3du4BaXZ8L8TmbXmQt1zbVHIevUxoSyyKu6ufIw5qyeXVb5
	U/uPw7UyrsdZdTra/T2qYUpOmpLsKDOcWnlC7LUnkBeWeNRCfXM5fI66bAo/u/mWftJD5rTJWq4R+
	rsly34oLXpV2Hw/HQ6Rj8pb4O+j81YYsceotf+/ptHy4Ohjl/EaC9R0AXDluRRJZgab7PPYLln3/y
	S9Xkc6Qt53qftAnJ0nhDBgOBobvor+LLgYwKQ1NVU2kz363eFj618CzDsOtfNy4TMdd8xkttO4+zG
	AU1iGnKvHAch0Kh7lQcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6AN-0000000BRm3-3r7c;
	Tue, 22 Dec 2026 20:08:59 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6AF-0000000BRg7-0Kwv
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 20:08:52 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c59fa9b695aso22927066b.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 12:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797970129; x=1798574929; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BWeERBcD2Uiy1Hehh12fSJYvH8hOhc2YT652hew8Vwo=;
        b=kjzVR9t+mMurPwZrggb7q1BQM15SOdNqDzT2VBMxhVyfIu7o3DSBy6tIvdEyxHPqot
         dwuvlNu8qK+Vt/rVKes8uNHXfgl2HYitGSPEiEqU893cgZerRFNZDRJo/N0BDN8//z6c
         PQb4pvrdmpNvuaLLxMGM5i7l0KAV9BGJFaotNhEF9tdUbJ8nZUGzWzfVMreTjqzubVB0
         nve9r+vJFk3Iu8QhIvTzZhBY0Um65NyBTZtnMzjbQvRV5uA0KouVVzAIxngRuh7uuPjF
         7idx0AcGgAomPPSTMfVTp/pIO0RO0dwlIDCK4H3fDZP9Fkbh6DLLJYm1loj95xOjgGMt
         x+Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970129; x=1798574929;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BWeERBcD2Uiy1Hehh12fSJYvH8hOhc2YT652hew8Vwo=;
        b=cpQQ+x3oDDoVcmKH4bEUXo0WkkOADh+1drtE90ojfL2rRt7JD82DL3QgD00ief2VNB
         r9LMSWDdZfWUoxyujptvkSLfCchujbZSd/lJDmNEnOSlCwWban2w7DkFarkG+3fNA7Z2
         8X+gt9FWZ93RTfd2+h5ScsJtd7PWZnlaCVuLUg+UUnOfSz2tn/lrlDC2fJK66VgQIb46
         Y4OZqJRw5SYunf6RHcoTXngLOXyIaSXsEIc++zwV/z7TRMhp9DPjFZN7QMMe97w4EOvP
         Ajt+Ja1bdgI+6ApYCjgXhvDHJCOpF9qabtzwJko2ZMK+ThbL13+PAGP/Tgxrdi2o6R1f
         sQAQ==
X-Gm-Message-State: AB4q+uGeTG4fUqRh0Wq7MJMs8V3KfFylUa5cENjW6tLXi33SGIjNnCPx
	czw3mYoIFhjgDYFoxkQQgijmb7lhZVhZJ/39LPs5Vws1BbN7THpvdpwO2w6eYPQ1ZkM=
X-Gm-Gg: AZFdTZfWf44xr7Ff1UaCN8XPwmxDr2U2a5Hrs98VWtoONOsPl2227DfHpUFrEM2UpoA
	359knQprDW10YiXygHX1ccDkL1+bFkiY5PO0FJplZbcyqi0UmYCh5kLEw8Rn02otxDxbVyD1nZu
	Fu7keQb/5oRcSRAgNvkoWeW8uk0nrJg9RKDp9cMHRHfp8bJ91v7g4a23VIidJ3iNpLsatXe5+tr
	z4/FrCp1uIqn1B0F9ep6jmt1ZZRKE0gv8rf/qKlynBeSX6gY4QZy+SV+Btv++jRUfdEnZeQLkiA
	0QaQvE2IImcBRDlvK2yafMXATHl/Q7Klf1SXao2fE/CyZ3ze29mecDyCHK3mY+D9cmlFPoH4Ov/
	fFGzVqp3UZP+V+MewCnEMdE8pJMhCaJkQDOfVfSz25E1Yz0JozFJpDZCw1WjgfJN+X+yNHHMvJo
	grWBPtnEfUOSd9xqUbKYJ6zj1mBBp8m4MBE9TA/s61tangkYzBFpESpoPRHJazDmU9NzMfZdboE
	GSwGSZpJAdKnmR9pamGdYKNDJ5/XfOJyy8vy6eEEuzE5Dg1Xix4bfqZZ2jaZY/pheviCBU6uNsI
	zI2FL3Ut3nruaLwVV1RjjWM8iiRryXk89XW2T+P3Vazl+JcJ/az3gALvLKILM2x5sbsbtsjWIQd
	DI1m2CWSqy2OLT/QxFoAqBsbOKDQBdXoAl4WtUeQHVG/Xdh5NNYHl225qkPet
X-Received: by 2002:a17:907:94c5:b0:c56:af30:98f1 with SMTP id a640c23a62f3a-c59ea7be98cmr241465566b.14.1797970129295;
        Tue, 22 Dec 2026 12:08:49 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm273808266b.51.2026.12.22.12.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:08:48 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 22 Dec 2026 20:08:43 +0000
Subject: [PATCH 1/4] phy: phy-google-usb: fix UAF on module unload
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-lga-usbphy-rpm-v1-1-e94f1ea817d5@linaro.org>
References: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
In-Reply-To: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, RD Babiera <rdbabiera@google.com>, 
 Neill Kapron <nkapron@google.com>, Naveen Kumar <mnkumar@google.com>, 
 Joy Chakraborty <joychakr@google.com>, Roy Luo <royluo@google.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, google-soc@lists.linux.dev, 
 linux-phy@lists.infradead.org, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_120851_133232_D49C3462 
X-CRM114-Status: GOOD (  10.50  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Unloading phy-google-usb can succeed while consumers still hold struct
phy handles, leading to a use-after-free.

This is because neither google_usb2_phy_ops nor google_usb3_phy_ops sets
.owner, while phy_get() and of_phy_get() rely on
try_module_get(phy->ops->owner) to pin the driver, which doesn't happen
in this case.

Set .owner to THIS_MODULE in both phy_ops tables.

Fixes: cbce66669c82 ("phy: Add Google Tensor SoC USB PHY driver")
Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB PHY driver")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/phy-google-usb.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index 2acdb2b0e534..b820b1e34ad9 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -348,6 +348,7 @@ static int google_usb2_phy_exit(struct phy *_phy)
 static const struct phy_ops google_usb2_phy_ops = {
 	.init		= google_usb2_phy_init,
 	.exit		= google_usb2_phy_exit,
+	.owner		= THIS_MODULE,
 };
 
 static int google_usb3_phy_init(struct phy *_phy)
@@ -470,6 +471,7 @@ static const struct phy_ops google_usb3_phy_ops = {
 	.init		= google_usb3_phy_init,
 	.exit		= google_usb3_phy_exit,
 	.power_on	= google_usb3_phy_power_on,
+	.owner		= THIS_MODULE,
 };
 
 static struct phy *google_usb_phy_xlate(struct device *dev,

-- 
2.98.0.rc2.307.g244b56dba8-goog


