Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35619606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 08:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hVEDD4iu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kV6KEhMm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WEEeqoBxAgsEDIrPxwr4mg5smmUZM54haIkSmUgv72Y=; b=hVEDD4iuHdMBP3Vt/949XMVLy4
	XxSFxC6qemipfe5Vzg93e3r/Ikifd+DvekQ8VggqYiKrmjAx+QwQbSfTUsAvqExPriA4/RCTtvCbG
	E1XuYGS+a/dn4aB/zqqrzFtltltGwiSSjR9FtHCGh6PV6myI13Hqx3wxuV45Q8tQXnW5i7vOFnxe/
	/5VrnZWmXULH4rP5de4u689O0LgFL2wIYmbIwiBIl8Tv8PG7HPOG7zdpfolibIIxDUfnBGPaF0Xr3
	p6LvrEJhGEfewCof6YQKH+8ioX24956OndEJbueWz2SRI9t+JqV+48E3PnhCYozH3z7hnsX0PEEO5
	ey2DP3xA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioyI-00000005CAB-3TGz;
	Wed, 30 Dec 2026 08:23:46 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioyG-00000005C8u-29nm
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 08:23:45 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so4464951f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 00:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619022; x=1799223822; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WEEeqoBxAgsEDIrPxwr4mg5smmUZM54haIkSmUgv72Y=;
        b=kV6KEhMmcUwib69RFI0nuMiN7cxfX8gL2KYdbbueIdR63fYz3JX7hp5R8CDJITG6Ad
         9SGk9IoOVS3D9Zz7IyveCgyRPeXHA59ogd3PktVDxt0/JvtHv6B9kXKgG9IDZJoZf9Fa
         9fskNJ8M0AqC/YE/xPSthJwboxEUYsRK3t81TKj1WKq6C6BdL3ghcaaqs1VthJuQ7FcW
         1Sl/TOyzE8F7bXfi3Fa4T9Ud5FyxuWheLwcwc85jYDmpFcK+x0E2iDx+Qh5m93O1l3vj
         gCCzzrIemw7KHO2Tjd9N1BG51jOtZhlQpKGLJeftbjLsDuLqFG3s5dWR7LiLVoRAykW2
         cv0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619022; x=1799223822;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WEEeqoBxAgsEDIrPxwr4mg5smmUZM54haIkSmUgv72Y=;
        b=TfgUcS9EqlxGKV0ckfhws+tjdOLLsosKiVGJQ9QXYEXfS9hNkgZduJKbZMD131Cvas
         TstQDgFRy4NciGBjH+C3HNrwuRSp5gJdqdMK6a7zNQA1+BTEIm6J/XqPmcvY0pfFVjqW
         KbByMv7BT/iaVVIVds4ALoya6hhlsNng92HzZ/6MNWXVLmm+GzvhIZvd+O3nXrBevgk4
         LhKtG1Deo+fV4DCPMjvZLt/hpyzH5/DP2q0gsdFJp56uZFl61XXd1wZZMgu5BnqZYA1X
         tm+r+BQj+GE2UwkWrnq25OLb5e1aEMGmLmTgxRpISk0oKahouH9GJ/aeTx/ozg6+SK5b
         bbCA==
X-Forwarded-Encrypted: i=1; AL+hErFXtYxpnm9r0TSwN8fEqOEJg16ar3OF5z3bggV3IyIhPOEW+JO3MQywoBEZFjenWcdQDsbrtWsZGoDZ4FeH2iYF@lists.infradead.org
X-Gm-Message-State: AB4q+uHgAAdYUA6y26qiMFHZt7V+WPSm864Pw9quwZM7HNq2dDkxuPWs
	4y+YsauG0Q4V+aVUM9UOvExNbqKaluoqj6CcZ2eBHcIvV5gb3NXd/BW1
X-Gm-Gg: AZFdTZfR0axhhZJTdusM2cfhhszl/1sewGwsZ1+VbSsEm7SD0hMmoFOR59WGhGywDwO
	amnLo6zRnrsASie6C7rz+WuWQKDYdngzGSTyHzSnccFiG3TeoZwgbLh6y+ssSZ6PWgicLKDDzpA
	KTWbtAiUqyML5w0OZciKHBjMNkskmL1Zcnr5PAimXwZeQXqfNXYeVrsW5WiiaDWT88JQCWIHNL1
	N0/EJVz7HWUE9YhhupEkkB9KNC8cWmsFiB6IqtWKM/5lzy2a0qCYH6SnogEk4GYaRX7HQgN588W
	cI7AbQQ2N2sa49gRH5s3+7miI4+dtn5I3wzM3waOlznKF0Mg4gKBA6ioVu07ta98ZBSeoQo0cbH
	mkWECtad49KHBECfBsh71pNkC3brh01OFa2n/NTOdv9QcCmd5Yrgiy98KekVKoLwsBDP7YP3jaH
	bYKEpL/6pcYw7Ml3QETxVbO4mXUC/iBkuPTtfvr+eAO/Qf9aqkqIn+rkkJyHJ4Sjt5a+76FdI0F
	88nnwIr0kr0LmEtLf9W7R1aZQhL090GQ0X676tSKW1ZF1URT1stnlrWtTVVowyjT0sJEoEB5yHI
	1pi22IlFGhkc9UbM4d/FSiCRp3/msXdjkQskGp/5ZmZ9pfAA
X-Received: by 2002:a05:6000:220e:b0:4e9:3ada:a5dd with SMTP id ffacd0b85a97d-4effe8bb430mr42328456f8f.10.1798619022296;
        Wed, 30 Dec 2026 00:23:42 -0800 (PST)
Received: from [127.0.1.1] ([79.117.201.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm73305677f8f.40.2026.12.30.00.23.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:23:41 -0800 (PST)
From: Josema <jomadeto@gmail.com>
Subject: [PATCH v5 0/3] Add Magicsee C400 Plus support: vendor prefix,
 board binding and DTS
Date: Wed, 30 Dec 2026 09:23:27 +0100
Message-Id: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCQAxG4auUrA1kohX0KuJiOvNbI1rLpBWh9
 O6OuvwW7y3kKAanY7NQwcvcnkNFu2koXePQgy1Xk4rug26FH7G35ACnnQiP99m5PXQ5xKDQLFT
 DseBi79/0dP7b5+6GNH1PtK4fnJ7gy3YAAAA=
X-Change-ID: 20261230-magicsee-c400-plus-59bd1a12e2d0
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Josema <jomadeto@gmail.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_002344_573737_005D0D87 
X-CRM114-Status: GOOD (  10.49  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the Magicsee C400 Plus, an Amlogic S912
(GXM) based TV box. It includes:
- a new vendor prefix entry for Magicsee
- the board compatible in amlogic.yaml
- the device tree source for the board

The DTS has been tested on a physical device: Wi-Fi, Bluetooth,
Ethernet, GPU (Panfrost) and SD card detection all work.

Signed-off-by: Josema <jomadeto@gmail.com>
---
Josema (3):
      dt-bindings: vendor-prefixes: add Magicsee
      dt-bindings: arm: amlogic: add Magicsee C400 Plus
      arm64: dts: amlogic: add Magicsee C400 Plus

 Documentation/devicetree/bindings/arm/amlogic.yaml |  1 +
 .../devicetree/bindings/vendor-prefixes.yaml       |  2 ++
 arch/arm64/boot/dts/amlogic/Makefile               |  1 +
 .../dts/amlogic/meson-gxm-magicsee-c400-plus.dts   | 40 ++++++++++++++++++++++
 4 files changed, 44 insertions(+)
---
base-commit: 706f2c822c2e65b77d2be43618f8ad38e89ae495
change-id: 20261230-magicsee-c400-plus-59bd1a12e2d0

Best regards,
--  
Josema <jomadeto@gmail.com>


