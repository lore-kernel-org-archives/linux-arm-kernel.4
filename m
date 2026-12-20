Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66CE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 13:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4eWBPn3P;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AECozTbZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kIiAjIuVaFwqgJDmze3GOyZzjIR98x+2e9+/0MDgNhU=; b=4eWBPn3PWKWpFTrDPfpHjU8tnI
	jE9QUo+gHUA2/U+p0fbTXaQw+h3U4sJV55H4rjMZLo43OeUN+YKKI3SbqQXLflrajfLNhUYRRmle1
	YhMKWAIybCLwT2RK8XdUorAJjfZETo0L4XMTr0nYy/+kY1WWBi3ocwYpoXS5B4kDZZneauklm3a3H
	WKpbV7BjbsUwRprGBuwu7Ygd5BF+aqo7l3hwHMfRAS21jKAfQ30dlyI99JvKctTL3LrCNebT3DQaY
	lPjU40twkbxQPH04jf9pdNYFCoSx1Qj2hAHh/slpBKEponp+xzrHwHxk3OXJanqS4WEa+94TqOMYi
	cbm1Jyxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGvW-00000006Enj-0OaB;
	Sun, 20 Dec 2026 13:26:14 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGvV-00000006Emw-0kVC;
	Sun, 20 Dec 2026 13:26:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E7FDB44003;
	Sun, 20 Dec 2026 13:26:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797773172;
	b=G9tqtbKSArZwEYheoPsDf93keoA35e1KIHAVn9MjiBEvjQ20jpPyORZrzkuuvaNDy4VH
	 W9m1c1VCg8hySqh1mBJqZ0Y60erXKmZUek75HdSE77BPKmRY9nf1oeqodo0IM7dhtq6QJ
	 khctKbqXMxskuSlPma/KvecvIhvMaGHM/vrDtDVispeliPRuex08h/3ARmaO5hnhXwAbW
	 f77xPmVpX5tABDUSo4EHr3g+sFv1c5WITCT6vhgAXxNWCLFW16sK1PvGuvQ3pA95GOuaY
	 c1a+aCpkwWlkIso0GB6kea6sLbrf+DMXaVWVz2XGeleY2/dpP9Fucy47yOcvmfW/DGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797773172;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kIiAjIuVaFwqgJDmze3GOyZzjIR98x+2e9+/0MDgNhU=;
	b=uP801QutZkqeXKhZUl8Xrbq61a5cNNH5NwQwkFUoraGTI352zdxExBFLltz9+OvlzhU/
	 WcERpko12osxGEo/AvgVbtoqqtWWEWvBS3Lxub/OuyCLnPSvf4Y7gAIFTGZp/XWPXqEdw
	 i80jZRHt6Lt8nYa05k/YpfnzpYLDd377/fkhwxxYT5tQzMAScuavTufxVqyCAaFeHZWv2
	 qNPDI1hmK+E2YLpXB7EHMCinu6JPGcaWIF76WjCB+Vy2FvkGg35qO/hAik8n4yU5K0QAX
	 RFhF9zjO5a+wUmLuxykxAPsLnBTe580l2cIcZOoM1DDgQZbhl6O+3smdvGJgLOeCTag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0C65F1F000DA;
	Sun, 20 Dec 2026 13:26:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797773172;
	bh=kIiAjIuVaFwqgJDmze3GOyZzjIR98x+2e9+/0MDgNhU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AECozTbZ4mSmY6HPANXDjXoz2+QHYlleV6TbmIZjEa+QtfHIk5NFSiRaP2z/YvHT4
	 0nY/XAL/rtWtbPTUeD221PV2r60/GBattf560bG7ZQzd/ie6ChH51X5TReZRc6g64M
	 b0Ubjkkvr3xvXhEJH8cRHNO/Q/MAax34dtyLawNatlqyym/JVP7xiv3/Z/K9ixeDJ0
	 hcfQ8hxy79bRpy/VjEOklK6NQEGIBlwy1sxQoxFsrW5AS2CL8DPRKJ5n+khidhr/bs
	 /DojoMfZVjME1RS9I4dlroTau4P6r2I3v9/OEBqCgPUsu1beWW4FtfbKgjNPlA/i+4
	 XysDY0Burt7gA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8CF9C55CCF;
	Sun, 20 Dec 2026 13:26:11 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 13:26:09 +0000
Subject: [PATCH 1/2] dt-bindings: phy: amlogic,g12a-usb2-phy: Add SC2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-sc2-phy-v1-1-302c33ba949c@gmail.com>
References: <20261220-sc2-phy-v1-0-302c33ba949c@gmail.com>
In-Reply-To: <20261220-sc2-phy-v1-0-302c33ba949c@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773170; l=826;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=m3yetHzdkNHs2hfk7fJI9je6IuRQP12ZcEedVpKgYOM=;
 b=G/a0WhIbtNd+uFzAFA4bjpXonaWV1mtLSBtfAtMeXEbe/adLsOb/MR3wIFTwl+0jOWw/gxXQs
 Nx0ULeT+UvLDWp469bj+nuPV9+s6dFetsCszfBHnnefYaw+MyWgxn6S
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: msingh2127@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mayank Raut <msingh2127@gmail.com>

Add a compatible for the USB2 PHY of the Amlogic SC2 (S905X4) SoC. It is
the G12A PHY with a different PLL DCO clock selection.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
index 54058d2e6053..267d1a23a4ba 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
@@ -16,6 +16,7 @@ properties:
       - amlogic,g12a-usb2-phy
       - amlogic,a1-usb2-phy
       - amlogic,s4-usb2-phy
+      - amlogic,sc2-usb2-phy
 
   reg:
     maxItems: 1

-- 
2.43.0



