Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BD5606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 10:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T5HnpCOf;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cCLMAT30
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0OJnurnxIjrOW6tay4tDNG2g8/W9k7dhdwatukWwSEA=; b=T5HnpCOfwOII+k
	XUZ/XHYXRHUYXV00AR+ovMSU7abif4uScRLo+cqAqdTrfMN+Dxjp6B9TCwlTBIY0Kf72Bx3csIJPE
	ikIpHx7TtVdEvTHOCvyzzsCLo9kLnjfd7/1q7kclQfuCzUvtbFmoEqLDe1yacLHUVZUUC4nsHX+25
	32XEETUVVzVBj6VwwhA6SU7QF0Mt1nWT5Pq6vQ1kBkPewzcQrh8/ufrgsO+AfCYw6ILo2hpZ3Umxd
	+qM2zgc9GiIm5WaKJ7vMiDG8+G+9J8P3/rlMChmrvSWobrFU5TnyiHczYadySTI8zuaMcj6HNO86p
	GMVcztEVlSmZL4C11dtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeV3z-000000020hF-1DnI;
	Fri, 18 Dec 2026 10:19:47 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeV3n-000000020aL-48WN
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 10:19:38 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c530a7692bcso258281166b.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 02:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589174; x=1798193974; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0OJnurnxIjrOW6tay4tDNG2g8/W9k7dhdwatukWwSEA=;
        b=cCLMAT308poxB8t8914g4+rXhJgqzv9gRuNzMHXWf4ez6C6fOUMj1KQOsNlbdpgM8Q
         NuOhgpHQ1OcZjDPIGktifOFWRXsMzrKqI/8DYocBPLnujZNilHwFv43h428M6IveKGwR
         wqOhoBrzpfkMUZWWXC8jJOs1Ez1iVp7KfyjymiqTXFaNQg0aKlsz2kAjkMNAcHi2l/MX
         15kfODpDRmOFvlFhN/xQPPBl5dPLzY4/1XjL4lk3l58VGKiyxoK9mmDTP0YHWSU5HDbT
         pYG2JbbG7BHG8YL66zZgW4peiIKhmQ9eo5gfaLZwFw6KQPsF4ncgt4Sb0Xvpo1gQ+PD7
         xZIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589174; x=1798193974;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0OJnurnxIjrOW6tay4tDNG2g8/W9k7dhdwatukWwSEA=;
        b=i0H3Dq5PO14utohE6w9hrPwOlNklXddWlKnzLlH+4gHcYZQQEykiEARX+Wg6VJy4Dt
         E0RWFVmqhPXLlsGRXhzLA17MFFNkoYarBHH4DCPVp+ytqATSF26A19MLIPWkE85o60YW
         8MWEXVNcwQ2YAhVD8qsTLFpNJalgODhNMij18YBjtuemqN+O+Nn+Wcg64FHlIXO6m6tE
         cXS9LGfM/GOYVXUYz16SvNI72QX4wSR83qV1NFNOzC9C/0EDXY86DHrvWJ39zIpnFMkH
         ffKHXghdKtrC+A6OQJ1KfaWh+haJ7YBVhzhpSdngoxq/bSa1XwiGlH9tyG+EDXgWT3ae
         10Kg==
X-Forwarded-Encrypted: i=1; AL+hErGYce0cSdZHxTCxrr/pZGxpTC+9u+CrvRJi7yAJisUA/g+8FSDGDwTslQZF2Wx93DXoL2VCz1HXLV4bX2FQoNWB@lists.infradead.org
X-Gm-Message-State: AB4q+uE4W3ujyUlff0K2pODSdvsjJjL0yFT4dim9MKoAHdTQUy4HWZ3K
	NOt/+CtBAbBCL+f0hNDcQfdYdKjBEUAkGwRAQGeUrhjWOWGKQSZNy7oSD6G/OGmUPBVSd8Kuz2u
	BtbkofYY=
X-Gm-Gg: AZFdTZcJxmnhgpJdS2zLwiGCJGhltsHBX1GXqzpmp+Ky3UJ/yGeOhXPPtwz8eV7kOi2
	LHmX++TZ5MWldebjxIHgd38QLzPRFjqu2ixgdu4u+txWfPWNzDOvDa++J6O9XSTz1LSQLXRH+s2
	o/MxhL39gsXt83faw52su4b1ksVjO0sdSN7/D6XWruVOr06LDk/DebawRzb3Zcb85pJcw1qisT5
	jSOQUtjeOKtrQHB6k5pd6y93DXhdPSWgHd4hc3T86hrdK4ADr6WhAKc0YWI3ZfWwxt4+VU8/zDF
	IwqddxGQp306dy2P0u35zEDd0X9eD+jgvS8w5vYn4o5mrs31/7zXo6NmcwdM1xZuhXeBzKA2vWJ
	dL4BFFuiMOK3pAJd2sR/SD7Ch/gyXlT0uu7JtI65294BIHdWBgK20Bpm3dWMge8A/A2OeLvSUjo
	vfovIQs/D+OK32jk0f7cPoZV+2Wm7Ti3hfr82GhK1dU/fgYojM//N49vl+TL0unMvsdcHvsyGxR
	8vTzwiZiyRB+XIq7B7bIsILDLmrtybZrKBcThRCJNhuqet17Cc4anuxhujAxe9qs52hg5kDydd9
	Ra0qlq5ysqeKDf9pdMPOZSMrDfa5OnURfbkrbGITHRsLwsOj+hObzv82JZHF7CDtQHCa2KVkUQo
	j4ZsCLfnsHpGJwTqZ2EE3wYj89ZqEO1LkTuBz/bGJL212/+3uJI23neh1lPV3
X-Received: by 2002:a17:907:1c8d:b0:c56:61d6:f8ab with SMTP id a640c23a62f3a-c56a37afcadmr370984766b.43.1797589173954;
        Fri, 18 Dec 2026 02:19:33 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c578e59b47fsm26258666b.32.2026.12.18.02.19.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:19:33 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 18 Dec 2026 10:19:32 +0000
Subject: [PATCH v4 2/2] phy: exynos5-usbdrd: apply gs101 postlock tuning
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-gs101-usb-phy-orientation-v4-2-21a630cee35f@linaro.org>
References: <20261218-gs101-usb-phy-orientation-v4-0-21a630cee35f@linaro.org>
In-Reply-To: <20261218-gs101-usb-phy-orientation-v4-0-21a630cee35f@linaro.org>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 RD Babiera <rdbabiera@google.com>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, phone-devel@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_021936_065259_DEE5C202 
X-CRM114-Status: UNSURE (   9.14  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Phy tunings to be applied after lock are never applied on gs101.

On gs101, gs101_tunes_pipe3_postlock[] disables the high-speed squelch
detector when in P3 / U3 to save some power. In U3 (USB3 suspend) there
is no SuperSpeed data traffic to detect, and link wakeup uses LFPS
through a separate low-frequency detector. Disabling the high-speed RX
squelch detector in U3 avoids keeping it powered while the link is
suspended.

Apply PTS_PIPE3_POSTLOCK once the PLL and the CDR have locked.

Fixes: 32267c29bc7d ("phy: exynos5-usbdrd: support Exynos USBDRD 3.1 combo phy (HS & SS)")
Cc: stable@vger.kernel.org
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/samsung/phy-exynos5-usbdrd.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/phy/samsung/phy-exynos5-usbdrd.c b/drivers/phy/samsung/phy-exynos5-usbdrd.c
index 71900530a785..74c48a3d338a 100644
--- a/drivers/phy/samsung/phy-exynos5-usbdrd.c
+++ b/drivers/phy/samsung/phy-exynos5-usbdrd.c
@@ -1750,6 +1750,8 @@ static int exynos5_usbdrd_gs101_pipe3_init(struct exynos5_usbdrd_phy *phy_drd)
 	if (ret)
 		return ret;
 
+	exynos5_usbdrd_apply_phy_tunes(phy_drd, PTS_PIPE3_POSTLOCK);
+
 	/*
 	 * Set these while still holding phy_mutex, so that the orientation
 	 * switch callback can't miss an orientation change.

-- 
2.98.0.rc1.299.g237ac43ce3-goog


