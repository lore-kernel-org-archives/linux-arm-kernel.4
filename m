Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF6D606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 11:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3hilrrhB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=jWvA9nB1;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Voew1Tdr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HcWI5osp9c1Fo1du/KuGgCIg+GkYpiBkXApbCv+z8H4=; b=3hilrrhBpEqY/m
	bxLNmTVtrjrfgYijtygdXwA+YjJVNAO6USvYc9wveGd5li/ZbvfNydl+qUuZkzyw9lkuAppxnKJvO
	+3MqQ35dhNNW9G/gxhXR47J7z1eUEKjKrnAfvHxMHhIFMkjC29WE9FH+DmmdOVPkKDOCZt8tZmsYe
	sePE1QjqBx62HhgDHtAE9lYDug5Vf8atzq1PIKrHn5/8xTPNfL6g3CcF3CORwvUUoHnr2dd+MeyHF
	cXUFlP1LlU+kkA2yNHVLv0JhZr5M/0ly+qvuz2oUdxT76drd+aLQnLuSviP00B/rIral46K6w+y38
	ImTWbVmuxj4UEIo3GmLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFrK-0000000BpjS-2ptW;
	Wed, 09 Dec 2026 11:29:18 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFrG-0000000Bpe8-2uhd
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 09 Dec 2026 11:29:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=HcWI5osp9c1Fo1du/KuGgCIg+GkYpiBkXApbCv+z8H4=; b=jWvA9nB17x5knZ8px/ATAHgqgK
	ha8DZDosWF20qe5J9sKzvuPKb3KaaPcvl1+Kry/LN/pa8vPQgzQyzXhzjj579nyz4oskMDl4guHf0
	dRRJ8LExQ67uRIKSLP1qqxv0XgNFYPOJ3/JALLPRfeugJQFFrsAuIN9wTGqSTq3roJubGlZ/HPCji
	QBI8Y2RL2G4eLoMNVl46SpM0wID1TQDfWN8K1bfb0WUyAIYoikyNn3ZhAL7AvYenC19f8uhy4/AP6
	UTb7oHhxjgV/wlWqXEQMYJ7EJeIAXvOSqUYIFADefBuusDHjlvT/9X//jXm0i1R++A1lyKQbshMY6
	+um3RvEQ==;
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFrB-00000000dc1-2fRv
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 11:29:13 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c5545be0390so104255366b.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 03:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815746; x=1797420546; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HcWI5osp9c1Fo1du/KuGgCIg+GkYpiBkXApbCv+z8H4=;
        b=Voew1TdrWPq3koHa3LXrWxYcg5kTdASTr8WIKYw9zw9UXKv+r2RDgGOLjvXkQjir7x
         kii30PKo0xYy2ktEuMgFTB0eR2piNfEtXIf3amrHcMZIR6bH95MA6G2NuPKxNU6YmDIe
         wi1WxlbZaQFwnWKr/VTVnCp/fZXx6/1GtjYZfRp3LAArtjBheTw6bmO9YA0jG99acKS+
         QoWadlP0uqWVfX0M4IzFkX8lkqALHp2QWrLJd37hbup4N4PGmNkEoWuuof38b0LMBknj
         AvicUcg4G9NaJJekQVCHiWCIVyDPKmdP7WFpLNITmjkaKOBiV/JidUN/HMHHifq4Cn2G
         tLOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815746; x=1797420546;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HcWI5osp9c1Fo1du/KuGgCIg+GkYpiBkXApbCv+z8H4=;
        b=0LeN54Hou0ciTl/NsKJSKNkBIG3dsQq650Rly9mGxV/mjWjIH6fiZbgFqPgRFhTkZr
         mvsP3/RJ0Q5UcKyEq/Sx63MUmJwGo7RXIUMhhPW/18LWxJ9cuQydwizIvgYGNWXRVNcA
         5BvI5AMSSW/NEfB1dqBEoAyYjKa7BmIL/oY9wA65mmh/Q/9ZY9pkjpogeEELful13M9i
         rDSfikZfVOUk/ebrQx55Xv3MFWoo0lmSL257/PRh02EwR6cMxRuWklEBW33/I69MtM8i
         Tay1K+DUuj0Lnwsc/kyy4Xx0kHd/4pYogojX7n4T34nIW+IrG9UsoGJJt7RJsNA3mdLi
         9cjA==
X-Forwarded-Encrypted: i=1; AL+hErFae90LfBzSHa67YwlvIBOmsEEolJYNV1OJYvN8l/OfxNemu+y8e05Sz+XsnzTfcz+DKMxb3O2BIP4Zqswm/sIc@lists.infradead.org
X-Gm-Message-State: AB4q+uH33Mx8CBkZ0xJ7tdnuYNbH5nR7iHAsctJcZ0BsUGNEcz98bIyg
	10GQ/nlGPl1FzOWrvIxMggeTzXD2zJW5dBQ/Wv5muabZAAtDaav0HEQYhVzNV/iN6MM=
X-Gm-Gg: AZFdTZdeRLwVeSwFAut9fBJaoIGGAqUVW5C170/Dcw6nH9wUCPM7GR/KYq1VpMuwezh
	bjLZv9B1MZWEL2P0ie4qJMpS8e65S86a8xPfwcw8DgmM7TddbwxLTRqJYtmOIxwV1Fcy1TQETOX
	2EogNy5CDmP+8Yj0YjxEOlzVAXvoFi4CbFsGw8Sd/ap2jy1z+WMbj2MRVOiMG6d5EvLp3gPJraz
	ETl4k8pzkRvNA7xtoBIS7dsLBYiMwIIAeQqw2j2lY7R3SQJ2ZtRqUB+rCj9Daml+fdJN5BOIwUP
	eMzglTkSuJIfh9xa591Sf/syVxWnbvFZWZKaPQ61VP4cuNvNJEokVxeeiBaj5MqAw8M0c5tYnOh
	Depqip0Cqws3t0l1rTGoaBxeuu1QYtWPngBmR2f0a5UnY9DmIFFH6x0jisqJ+SI2qzeNNzSC5BM
	rpiqWgqEGnpo434OjyGw5sBpXNs597WT4S/56fh/3SwB8joMh5sRvTM2TVKX9QC/WUNarcDY22U
	Dm/sM5hXQCnWcLTmgVh3aMrmosKSDr8peaX6dx7ObSy76jkLj5wxdcGtL7pW/BiQUSCkWLVaLox
	AE2Qxo4yy5Q8hRcgMr17d8CY/i9pxxh4zP98yVdTj+MqefzaKZpo6MTV6x0mBimwoihvyhdTa40
	Ryo5dVOHngarMLMdcmLk=
X-Received: by 2002:a17:907:2d93:b0:c3e:f39b:2286 with SMTP id a640c23a62f3a-c5595e00377mr189095666b.0.1796815745952;
        Wed, 09 Dec 2026 03:29:05 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm70635066b.20.2026.12.09.03.29.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:29:05 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 09 Dec 2026 11:29:04 +0000
Subject: [PATCH v3 2/2] phy: exynos5-usbdrd: apply gs101 postlock tuning
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-gs101-usb-phy-orientation-v3-2-8ab2712ba449@linaro.org>
References: <20261209-gs101-usb-phy-orientation-v3-0-8ab2712ba449@linaro.org>
In-Reply-To: <20261209-gs101-usb-phy-orientation-v3-0-8ab2712ba449@linaro.org>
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
X-CRM114-CacheID: sfid-20261209_112910_267198_79737E70 
X-CRM114-Status: GOOD (  10.46  )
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
index ccaf0f27c4c8..f647688c3bfb 100644
--- a/drivers/phy/samsung/phy-exynos5-usbdrd.c
+++ b/drivers/phy/samsung/phy-exynos5-usbdrd.c
@@ -1745,6 +1745,8 @@ static int exynos5_usbdrd_gs101_pipe3_init(struct exynos5_usbdrd_phy *phy_drd)
 	if (ret)
 		return ret;
 
+	exynos5_usbdrd_apply_phy_tunes(phy_drd, PTS_PIPE3_POSTLOCK);
+
 	/*
 	 * Set this while still holding phy_mutex, so that the orientation
 	 * switch callback can't miss an orientation change.

-- 
2.56.1.987.g2ec0ab4260-goog


