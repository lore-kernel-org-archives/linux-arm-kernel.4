Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CD9606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 11:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fwd3Zn78;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Cosnui6v;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qc+y0+/7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WG/aMCcWqT+T1EHEeQRCGz6X3diMTJLEqrAqX+4l0/E=; b=Fwd3Zn78l733XV6a1R+1Eo/Gk0
	NWRAvg5SLmOov/L+uC9AvLtoJwdWV97Vy+7qWzwGSPc9SSavhAJPo0Um4i8phEyieuw2X6QYx57VJ
	YMIUYGByFf5YrTN5E4D/EuTJep2kdOE7SAs0XFnJeHJnmE1ZMipBK2MJce12iss7Yv6VDd1+3nkz1
	Dp5P/H4FDwloSeZjuSkbby7QPxRt4uESBr4LA97V4Crus/ZaN0wwl/4DUE8SfCLIxVFOJDk84MFEP
	RPRMXeOiPbWBC0zY4snB/eTyHX1/0JDqREeobO49Uh3QeJW3UZCajexOTsmfd1Kb0Yl3ncXVyxO08
	hfQS6ZQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFrJ-0000000BpiP-3IjN;
	Wed, 09 Dec 2026 11:29:17 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFrH-0000000Bpew-08la
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 09 Dec 2026 11:29:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-Id:Date:Subject:From:Sender:Reply-To:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=WG/aMCcWqT+T1EHEeQRCGz6X3diMTJLEqrAqX+4l0/E=; b=Cosnui6vTcCl6erNxazYM8lCOB
	GNyZnGzCX0vt98KwfLMnq9aLLcPv3DJDeRKh/RtXUejvgZbHA1u3j43QI5ZhhN97FSV9GPNmQ/nBS
	N2BdZwlMdnNeKbqPnfRMnEvprnmz623AZu8TfhfnCfiktYJeulLKBqaSoxUuaCHEKqP/cneWwXomY
	+Mbw7i7SJJ83lma6X1lXQqKRYizSUlw1PxbKOucG88/CbGlUPy/YHX8eUiuGsNjoEXoh5JxF+aGXD
	Sp2qAwbUd7tMdxR4auScQ3t/XXK0l11mNyHdO+NOeBJcy/WE9kioMaNwbJcReyfrTVyasI++qEnKc
	x2/+4AeQ==;
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFrB-00000000dbw-2f0P
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 11:29:13 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c5572d0ab22so94980166b.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 03:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815745; x=1797420545; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WG/aMCcWqT+T1EHEeQRCGz6X3diMTJLEqrAqX+4l0/E=;
        b=Qc+y0+/7aGJzCRO+WygrDA6y+gJLXWjAArcIpzcj/IiT5XupEjL/qGTkbygQwnkZzc
         qR5msoFS9NOQzx99IeIH9uRQSOYD//QbbmKdf+lBMBnQwI909OK+W6yawkD06U2ul1Mc
         bNKrYFqKDYu0NtmtpQ6oZ1kGJr36ErQc9KsS1pykMVS+BnxB7eCZju61//gDzwIiYKPz
         aTYcC5GfuOVwiTgj4tRwTAvi5+Qm9qPk4jYxhff97rlHbqUBAzJfAeLve1LiZHwGEmxg
         9dky/GlE7ENdGqsyG1Onbpd9HC87iKgAh60h8TwFEtbZv6ca+05J1rfmVBPYpWpIEO55
         3jjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815745; x=1797420545;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WG/aMCcWqT+T1EHEeQRCGz6X3diMTJLEqrAqX+4l0/E=;
        b=KkX7YmFIA2GdO7Ma9HBpzIF3W6vnl8wvYcqC66+nQK2xSYqEIK+77ZhwETgaiXLtId
         KuK6qYfE/K3jNXLSGEeqlKSgFJSiomATeF9y+tKHWs3oH0NsfYiC7xqKa98wZXvVgnEp
         wxkPYOfpHMUS6e9FzXDNx94eJQy355U0zNP/oQRvrtagRuEdrmGYeONznpkH4TSTNSXb
         hNJ5wD02Y4izLDRmsNSFa40uZ0CiYaKfEXTDw8wlHVycCNqXg8mR9b0lSJ8AbNzq9L0r
         jgvcQNLe8MbR/4+JUxrbO0jz2OwVzgKB+AGtA7Mw+Y+anVUdNSVi5TBrHPQifAv5561+
         950w==
X-Forwarded-Encrypted: i=1; AL+hErGmMEC/dqdRsQDEz0RPQv4cHiGCabULrI+0BczNwuKfg6XAUwuEDXMgtSEAHbGHXm9QI+vTxS8cjd43F9WHYJtR@lists.infradead.org
X-Gm-Message-State: AB4q+uFmFcGE+i11KWX9hEyukUsDu2DEgiB8c01KaKyQqrz9rCCbujtf
	LsJ/qu3hchjKfRlSLc6WEzN9kmOrXktRIyf02XE5XaqTC3a3jZtGmrAA1wou1XLOfLY=
X-Gm-Gg: AZFdTZduoKCGsRI7Jl3wwxevZ6ZG/SIxA9HTViAJpf5iiHYkou8hY35xKrQLjxJN+vO
	t79CNVwxFWcetFqsl9qFb42feCEQzGw3dMajXcjh9CfG25L74PJHFNpoEcHX/J/4NOeNJ065q5a
	W2WVLr79ZoIm1kgLS4JNSLcGAVU/coSkiqCRKYp5s5FKfugj91hc+ApouEZfJ5BMIIfFSlGpNFT
	jqkSNrGI5j5gAB4pW4hq/6mlz5z8qLgZ2wm2tRcF1uajJFCaLDJEXmAnrZC/E9HUAGr52SnGnfl
	PR/BH3ioVTNNH0Z5K15RnRKCzcd/zpKCgnv4VsAlSRAj9LX2cJrFRDaLQBBq2J8WKGQyWdD4eSb
	EfFL0w6e5Gr9H1zuaVtUpKVAxWM29q/eS+5p7eCl2JRkE6qqC8oIlAAjW79WK8MZTmE4P+sx/Or
	L4xgWaDP0Y5fMW+fToQw9WG1ghrG3+k24QDANaxFlqQVQWnbfeL5VkL5WkpKL5+PDLKZjQxiGva
	0NHVlA7uEUD6SSqxx3m6C84ikCev4/X2bV4rBL6yDjOnOtjOzJk1zG5oEMHP6G1838YKM3CnSpx
	XJR29ER1mYquyILjdKAXgW8FjIBQp8dWR2eIF4Gj5BBE0Uw9iRQ0nSML5nKowX+WCtyeFuX6Dyc
	o0MUffr+dLMVazQ2Z6g==
X-Received: by 2002:a17:907:9304:b0:c50:c04d:cbb3 with SMTP id a640c23a62f3a-c55956a928cmr205278166b.0.1796815744839;
        Wed, 09 Dec 2026 03:29:04 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm70635066b.20.2026.12.09.03.29.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:29:04 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v3 0/2] phy: exynos5-usbdrd: gs101 PIPE3 init fixes
Date: Wed, 09 Dec 2026 11:29:02 +0000
Message-Id: <20261209-gs101-usb-phy-orientation-v3-0-8ab2712ba449@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAH47GWsC/42NQQrCMBBFr1KydiSTxFpdeQ9xkcakDUhSkhosp
 Xd32pVuxM3A+/DezCzb5G1m52pmyRaffQwEclcx0+vQWfB3Yia4qBHxBF1GjvDMLQz9BJHkMOq
 RLFDKmMahclxwRv6QrPOvrX29Efc+jzFN26uC6/pPtSAgtE4a1dIVjb08fNAp7mPq2Jot4iMl5
 K+UAA5S1uj0wR0PSn6llmV5AzHW3NcOAQAA
X-Change-ID: 20261119-gs101-usb-phy-orientation-44cc8f14f020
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
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_112910_310408_C432DE26 
X-CRM114-Status: GOOD (  11.43  )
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

Hi,

This series contains two fixes for the USB 3.1 PIPE3 PHY initialization
on Google Tensor gs101:

1. Re-initialize the PIPE3 PHY from the Type-C orientation switch
   callback when the orientation changes while the PHY is already
   initialized. When a cable is connected during boot, the PHY can be
   initialized before the TCPC reports the orientation, and DWC3 runtime
   PM is forbidden by default. Without re-initializing, the SuperSpeed
   lanes stay programmed for the wrong orientation and the link comes up
   in high-speed only.

2. Apply the existing gs101_tunes_pipe3_postlock[] table once the PLL
   and CDR have locked. It disables the high-speed RX squelch detector
   in P3 / U3 to save power while the link is suspended. The table was
   added in commit 32267c29bc7d ("phy: exynos5-usbdrd: support Exynos
   USBDRD 3.1 combo phy (HS & SS)") but never applied.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v3:
- rebase onto next-20261208
- collect tags
- Link to v2: https://lore.kernel.org/r/20261123-gs101-usb-phy-orientation-v2-0-3361fa5f7543@linaro.org

Changes in v2:
- Add patch 2 to apply the existing gs101 postlock tuning table
  (PTS_PIPE3_POSTLOCK).
- Patch 1 is unchanged from v1.
- Link to v1: https://lore.kernel.org/r/20261119-gs101-usb-phy-orientation-v1-1-bf3c4bbf328e@linaro.org

---
André Draszik (2):
      phy: exynos5-usbdrd: gs101: re-init PIPE3 on orientation change
      phy: exynos5-usbdrd: apply gs101 postlock tuning

 drivers/phy/samsung/phy-exynos5-usbdrd.c | 63 ++++++++++++++++++++++++++++++--
 1 file changed, 60 insertions(+), 3 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261119-gs101-usb-phy-orientation-44cc8f14f020

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>


