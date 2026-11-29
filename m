Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D989606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 07:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ntalKCZo;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=bT5HzrOc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Date:Subject:Cc:To:From:Message-ID:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SKvAbz1X5mvZjSZa27nZ3lW0mPSCoa4mvUXsAhTv0YA=; b=ntalKCZok9RE9D
	Xsxmau2b/PWCBm/qk/TIbOQuuWsUii0lYU7eiM+P+4t/RwQjSZr8lUi+yXamNlrTIY+YI96m7UKUn
	zz9ZOzDWvTWLB40czn1xpmqqe60VRhTyAe9pNq/QUWY4cvHh73Kw2pinlvfRndRif+PKGORc0J8my
	2VPyUUjoQgfoZD5hJbsqphW8mDbMbkDyigtyw0wtx/q6SpZr0V6RTqAlyCwN+FOiLQq/58szHLR5g
	bYsMfcd/ziaklcvFKdnwvJa/r3mThlXOyqwF5OTDNg8g40/8O02YhfaVWqlhd9GIqRAF9nVWIehUg
	hW+Zt+Ssp+DoMKk6stPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXZ7I-00000001dob-0DDq;
	Sun, 29 Nov 2026 07:14:32 +0000
Received: from out162-62-58-216.mail.qq.com ([162.62.58.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXZ73-00000001dfT-11As;
	Sun, 29 Nov 2026 07:14:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795936450; bh=SKvAbz1X5mvZjSZa27nZ3lW0mPSCoa4mvUXsAhTv0YA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bT5HzrOcFM8/cNeOOVEta2qAWJlKSCEefP6rYMLpUpiVLTs9YUQUDhdR2wLhm0yvV
	 ZU8wbrptPIhvbLBRx9w0cXVpILZ/vYT3RnFTkAs+I/0NRwo0j/luz1giNJq1NiDaiJ
	 8vOz4pR6UfKz3+nJLqqvc6myCne7I4pN9oCCtJBM=
Received: from radxa-dragon-q8b.lan ([2409:8a7c:822e:e151:387e:72f8:fd6d:7686])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 3839D4C8; Sun, 29 Nov 2026 15:14:03 +0800
X-QQ-mid: xmsmtpt1795936446tkliv9z0j
Message-ID: <tencent_9AD984A6BE60BE89025645C689A413032507@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25Gegfm+Twr6j+vCv4LUrhTIbnO9eHPAQB6zR2bf3dVidQnGv9uqF
	 pAHhK0ioUFvQnn9V9yfvm9sxeaIoNUvkj6YAjlmr1bVaTYQ3BNAmPTHkwZUrmL5B0yb1qUhOoIvg
	 hbEg3CJz1zpqQGKUitlf3BN0Bar9uWC49Gs8E68xgUvEEQsFDLhZyYhxh6oDb+YtZ9OEaTtEVcxd
	 vVuGcxYjw8DyQZM3cpPsP2FwEJosCMPWPVroqMdB1f53u+Q2+n2QFepaMyY6FyHfIXVyAIt/5Sm1
	 wlXb0Su535tgqwY6WndhSlFqaBEwBgYLJpCzarNrz6UbEACSfGt43Pyn+KwqlFeaBRJSvYbkSBj/
	 lCZKnqXu0sMeDhTVCzvcrSOZroRX2iYA1YDYBsv1F+MOXlzdoPPafhRP3tI87KouOEsrb+HVBEQ+
	 c2L0n7uMj+JF2LkDFNl4qxMSzkcmXjTYfEeqWX1zHEuybAeydcg4OtX+7v2icoiasRNCCPRGay/O
	 6CAWS7jiLWhL6MSiOG2YKAWYmO82WaY+/jqfxbZsLeszpeVAUAbtJ4IZHCX0Kx2VpBOWAbs9fZS5
	 lLGazWbN/dVTn+ldFDqucP0hB3tVfO/xft9536Gp+gSiDUqWFH4wTlcmA+a02ldg+siQl3r2AVMs
	 Q9PCS/NBFiaa8ywZpvA4ToWubTsi7RWKKF9dlFMT3rirTxO6obznzu7k7Jux0QwE+aNCQ2W6XS/N
	 W4JuH3cR61t9rb66EqNUn6r8T3qpLJr4ozqYwILop23rbyJAeY4ouuDMLym1i/BW+AuPx0yzYqQq
	 rfN/JQH88IQT++1tx5gn358gsADmTKGDWeQ1xt9HERAOcfg7X1i+tzmgplkvMNLmTxoDyeIpbpe7
	 LEWF56uxePXuSNmpFsnCIS/NRpIX2kvNH4sWGXUur9M7uoDMLOaXzDDH9o5moDQCE45wmJYZOyKl
	 tCz9+1QhNcbr8tmAkP7S7jvknh4qeZeWJngFiMDFKCa5Nyj5yXeHxBhnq2SWyHQONVUKuVbeDhNO
	 SjwksUVa700GT1jCRtFPuQ1eHbAEOIThzmS0q/x+rg2P9rfYJYjbIakA8Hn8pCwTYErCULqL45HT
	 dW172w
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Abduwaris Nurmemet <daabu@qq.com>
To: linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: pinctrl: rockchip: document io-1v8-domains
Date: Sun, 29 Nov 2026 15:14:01 +0800
X-OQ-MSGID: <20261129071403.4890-2-daabu@qq.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129071403.4890-1-daabu@qq.com>
References: <20261129071403.4890-1-daabu@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_231417_820788_CB129CFE 
X-CRM114-Status: UNSURE (   9.81  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the io-1v8-domains bitmask property.  It tells the pinctrl driver
which I/O domains are supplied with 1.8V instead of 3.3V.

Signed-off-by: Abduwaris Nurmemet <daabu@qq.com>
---
 .../devicetree/bindings/pinctrl/rockchip,pinctrl.yaml    | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.yaml
index 81747bb..0aaea2c 100644
--- a/Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.yaml
@@ -76,6 +76,15 @@ properties:
 
   ranges: true
 
+  io-1v8-domains:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: |
+      Bitmask of I/O domains supplied with 1.8V instead of 3.3V.  Each set
+      bit selects the corresponding I/O domain (bit 0 is domain 0).  If
+      omitted, all domains are assumed to run at 3.3V.  Currently only
+      implemented for the RK3308, where the mask is programmed into
+      GRF_SOC_CON0 before the SDIO controller probes.
+
 allOf:
   - $ref: pinctrl.yaml#
 
-- 
2.47.3


