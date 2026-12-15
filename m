Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 616E0606A697
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 02:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rucamjzx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ip5Q7U96
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wvPxJy/vb02nQHZ0b4pSB88F/iUY+SRPd+fRWjGEVCY=; b=rucamjzxGk066g644QKO8vAHeR
	2pNYXnPUHy68hug7zYC2SjNM4HX+L8vt26A6mJgB4OomTt3R9dUHc70QIszIRo88gh+uWDibEs/Ns
	yta0FtdopU9aSj5TSQri0fOGBOd8y2cKoDdlaVDQp4XSdt7FrvUDDj+ZlZG1GUUgrZlVNt7PHRvQj
	1tVm8LdPXgk+HHNlCstwAUBOGXDuUWGFrU8kmtSu3rZVHBvbW4na28L3TKjHAGT3jA+VZ8/MMSeDV
	RCbHgAtGNj5ZA+VZltiQI0qDGSOPWPaQ4XkHZ3D9/Ai0GC8KLKXgmf4Mr9yv5o/qm7SoC0zV4QKRb
	F1hxT0EA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIM8-00000009Rex-0zkv;
	Tue, 15 Dec 2026 02:33:32 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIM6-00000009Rdu-21Yv;
	Tue, 15 Dec 2026 02:33:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D0A584220A;
	Tue, 15 Dec 2026 02:33:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797302009;
	b=w9Urf910YFKEEAjiAhgbFkiccdb3lvbDH7k6dsd3x+fdfxSFX1nKuo6Br6Ifhz0MULJH
	 Y054c592z1suZeCXXhHRxWl6JXldasWYp0BxQ/SVkIASfCZe/I8NHfI732BJLFSTMFTlE
	 DaWSULkq9fLJNqCsatyJwqY0hfz5MH8vZcFKQEJh2Xey2IE2r5bViFJhkza6Sl6WlDhei
	 cjz8DrGdgCq//RZqznOMbGvvFxY5oHv/nm3XhbXAKewLMbiFj+1LEYgm/4MYEIZGT+H59
	 dBjvOLhUdgtfQlAMUsO2lDVXpDZ6xzE1/u/6ZIhQbOlswIAEzGQ0yeuk9d4ylW3TnCw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797302009;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=wvPxJy/vb02nQHZ0b4pSB88F/iUY+SRPd+fRWjGEVCY=;
	b=os+IFZW82S7/SPK1gMRST52fYhqXs9jkGWi19/muq7Sa5iJ9W9nQYxvzMVYjL76d/bg5
	 OkxWAiVT+omZI+GiKwh/KhcZBwNcYVUdgXUVYZ9rkOIVpgWD9PoAdDHsHsxvVsVYjrTPr
	 E3JWoPjSKM3h6F31c9VJsWyf3SIOAKUMjKnikhWJY9CEx00Sbfu0Ytn06kUKsdbzME3Cd
	 Lm0izQaxWS8V4YQkom9YcbRffVfrJucxkCsocwFtdP2omeKIQWYoNcdaYsFhBZ1tDXEOJ
	 kqRUbaxPgLmuI45mBGWBmePDtJqHSCHg/DmmuiG5Qtch5qs5+Iiu0DhQaRNXDodRWzA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3A3401F00936;
	Tue, 15 Dec 2026 02:33:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797302009;
	bh=wvPxJy/vb02nQHZ0b4pSB88F/iUY+SRPd+fRWjGEVCY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ip5Q7U96hL5gC3LePrxNEjtxDwyAisqTx8WorB3gCkDzcJe+6k4wo9MBI47Eerj0Y
	 8RlMFiKsJJ5zm1CVKQGH8SwsftAgr+35+SriCtub7gj3tHNDXLekG0ghLu6bEIS3Fn
	 1XPNt5p+FITyU31Amp/raHdgRbdZmVE/pWmK7+1Rf2Slgd1PhmLWD0ZIjThrWvuj9v
	 E0WNiPmaKJJrkk0kUEHcsxBi6xBaRWVA1CFslhE3KkvZR9TdBfIiS2ouiz12mP9dHo
	 Dcp2Y0iLreYM9j6ioVW0BLFTieVH16/F4/R6s2fOonf/p89ZBIDH5AOyfiVeMXyOYL
	 X0LrT6uqblgZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A76E453F1C;
	Tue, 15 Dec 2026 02:33:28 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Subject: [PATCH v5 0/2] thermal: Support Amlogic C3 thermal
Date: Tue, 15 Dec 2026 02:33:22 +0000
Message-Id: <20261215-c3-thermal-v5-0-6f240546e666@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPKmIGsC/23OTQrCMBCG4auUrI0k06RpXHkPcZGfiQ1YK2kpS
 undTQXBWpffwPMyE+kxRezJoZhIwjH2sbvlIXcFcY25XZBGnzcBBpIpXlNX0qHB1JordcEHZsD
 aIIFkcE8Y4uMdO53zbmI/dOn5bo98uf7NjJwyWikRtNGaV5odTXvtLtHtXdeSJTTCFwZYYcjYA
 pTcCotK4xaXH1xxYHqFy4ydDZXQsgap3BaLL8zZCouM0cvae6aE9T9vz/P8AsjvVkRdAQAA
X-Change-ID: 20250718-c3-thermal-cfdf0a2bbf52
To: Guillaume La Roque <glaroque@baylibre.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Liming Xue <liming.xue@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797302006; l=1808;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=4W2aRUT5nZ2tuu/5P6AAvrSAA0qolXidnvkQPMQpftw=;
 b=oMHCshqDtIhQ4PCUYNdiL6QyX2ddH1EwQorGxT2bbyTtY6hv/M/Dcse2J52pJVLolXwW46is2
 3qxvUxWDaNFCQryn7jx4n9sQhuSf71xSZDDKhNaCjfgfj80blGmuK8I
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: xianwei.zhao@amlogic.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add Amlogic C3 thermal compatible string, and device node. Use
amlogic,c3-cpu-thermal with amlogic,t7-thermal as a fallback compatible.

Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
Changes in v5:
- Add tag co-developed-by of Liming.
- Add thermal-zone node to guarantee that the thermal sensor node probe succeeds.
- Link to v4: https://lore.kernel.org/r/20261210-c3-thermal-v4-0-ed58dd074bd0@amlogic.com

Changes in v4:
- T7 introduced the use_sm method for accessing data, and C3 now follows the same approach as T7.
  This allows the existing driver to meet the requirements without any driver changes.
- Accordingly, the related binding and DTS changes have been updated, and the driver patch has been dropped.
- Since the changes are relatively substantial, the previous tags have been removed, and the patches need to be reviewed again.
- Link to v3: https://lore.kernel.org/r/20261209-c3-thermal-v3-0-cbf64958257c@amlogic.com

Changes in v3:
- No code change, only rebase code and add reviewed-by tags.
- Link to v2: https://lore.kernel.org/r/20250722-c3-thermal-v2-0-b2231b4be79e@amlogic.com

Changes in v2:
- Modify the binding file according to Rob's suggestion.
- Link to v1: https://lore.kernel.org/r/20250718-c3-thermal-v1-0-674f9a991690@amlogic.com

---
Xianwei Zhao (2):
      dt-bindings: thermal: amlogic: Add C3 CPU thermal compatible
      arm64: dts: amlogic: c3: Add tempsensor controller node

 .../bindings/thermal/amlogic,thermal.yaml          |  4 +++
 arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi        | 42 ++++++++++++++++++++++
 2 files changed, 46 insertions(+)
---
base-commit: 706f2c822c2e65b77d2be43618f8ad38e89ae495
change-id: 20250718-c3-thermal-cfdf0a2bbf52

Best regards,
-- 
Xianwei Zhao <xianwei.zhao@amlogic.com>



