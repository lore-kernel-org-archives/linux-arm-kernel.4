Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1DCA606A339
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 15:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i9YlX0IH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qEgzlJhK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KBZ03IkAplKOoBPMSDRPec06VvJu2Dk0prxJQty34Z0=; b=i9YlX0IHe9T3GC
	agMvDquRVPr7fe0MSZPXfZ8vZ5Eay5XAJnDDxOi2bSz59jgwFWV27xR5XR0KZtlAfWiP4E6AVB4b8
	94oUzU1FojoWrLPBaFSjif8AjWoCcqwcfJc/KBNT5GZiQdyWheF1/4dmC3bHK6pKv36hy0LSobGJT
	8J+1Va/Dx0JPO5+/UcBPvorI/Xh0tBCTWBL/5tfUpOuBaDNZQFpCgIYxNRXZ/VAJh6itwUD9MVCD0
	oibmoPDqZXhJKRGarkGZHNCZYEdpGxrmcNO4xnRfVqaB+fxZ2IBAZHEbxij2vKUdwPb21Vgl4VJFN
	xYWP78xnI2XO9wlLk7Bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJ2E-00000006Tfs-3CvM;
	Sun, 20 Dec 2026 15:41:18 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJ2C-00000006Tdo-0PAR
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 15:41:17 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso1250257eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 07:41:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781275; x=1798386075; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KBZ03IkAplKOoBPMSDRPec06VvJu2Dk0prxJQty34Z0=;
        b=qEgzlJhKe9u2lLXnkgm3GoYxIg6lEJDoHx0vDBTicf5n+3miZVC7VgIApssKwKZodJ
         4Fkc1fOfioASmTvantgjBJGxvRX2XChwhfPzgF1hwg8nTePwweBx7Ka+0pNBwv09XAhY
         btew0yBriXzGkkOQeo/ywecTp36EhvVh8QLvqb6ab4biCQCnIzvR7+arTlr+U686pQjc
         fHsL5/Jv3RtnE7WSapkq1btf+l+bI3X/ifvUhrKDStDMaQBRXMahBctp8yWEmdt0HOp2
         nIHNsw/kaKMWNdQzau15o71Abb5vLlPpRmszqoAaqIhO3cE6YweWOZRUYIIhAouJCYP4
         ApvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781275; x=1798386075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KBZ03IkAplKOoBPMSDRPec06VvJu2Dk0prxJQty34Z0=;
        b=w3vXP4zZsd8txqJxOHr61NlUXuTdgH3/5ZudL18bx1H4Va7aJYPx8OBRuLJXFmxZRV
         Ebzibz1NOyShvmrkhd8w9NummrK2wZHqaDJk8pEOsFfQQgcw8xFCObi9NITIxO4yazr+
         0+tT5NoUTCPs1lBrc9MtB3kP9gnezu2scswutKhWAIA9j4E4rv/n7I1e/X6Uhn2S50r7
         f1NjRkQD6YI3pYUtIGaRWcIRjdyCVj0TVqaiFMQq3thrkjWi+nPgWXOMLczQFM82Jtl6
         6EgUC7Q7URmZ9XEC9IK1isvLQHhIBN6Pc6w/IQ1pVht5TFasLd15VV0Lprhb5olp0tfw
         slzg==
X-Forwarded-Encrypted: i=1; AL+hErFaPf7/0XBrtaldNAFH+/PneBA4nAbARuHdkBqbki41Y3KxIN1jLeRg2fGI/RrPSqELkdAub3mnL7J9zIhDJaoD@lists.infradead.org
X-Gm-Message-State: AB4q+uHia3egk2G7tX69j7AYXzGPk0fKGhnnqkLQdBG7sVRJ1sRSxqdx
	wrSKxN9J5Nllj3wjdY1AmZhgQgVFX2/K2IILfo9aUDvb2KSpSRnyZh5d
X-Gm-Gg: AZFdTZcleKF2rEShq5lkUReG60K+fapHootRQ40HB5mGsLz6rfeAe7IUedr7sdUa7ZG
	wNoIb4V6SngxSOO3nv62R499vzxInhAEYRiYNiapXajJ1OFFCgOOY0ZocRbUUiDQqTG7iKxwlFr
	WEeOsGVtChhI0O6OzeqF0mlFNS8vIg5H2WVHtoLMK7eNQf7KjkMZD6mM2cvIEAxyTGM+74T9zf6
	nQfx+kzYUKHSsyC8Az00zrRSoIgTscRVpHRijh7iu9CtPhwpvKz7FfBbJ1PezOj7xAhNJU+q88g
	ZkdoVe9bHtyhI0g4oOv27CGHPaht6lNFzzKy3FbEUKnB7ImTw8+7m3SDfJ89mQsHasWWScHcqwb
	GiuIxMJeSvSd7EDpfL2FOdAMg2pZda3ydFqLc7y9MtTgTbB2LNNG/kNLrrThSEjHxXtiCHtRADE
	1Y8Xc+C2ZyNnMEvJhf4IiaS4/sYpWMYlgYZ/SbytjMNHy2f21Vvu6tRSL26eLtSIjtWSca7aTFA
	bfYlrdU9bbMaVL5aIdMAdNsmbJs95SnSiygMv7+mh+tUFjjWaWxv6XWMMeBFftDTzayMb7u3oW8
	DAiuhrlWBSGoode2ZRfx+Uq/Q2Sewr4ZXvoGJewNmKDiZ8iyOjN2N+rbRZbAHltO8UK82Sl3nAx
	08ju2ZrAywXAlw8Sjs1mb
X-Received: by 2002:a05:7300:30c8:b0:383:71a:2b14 with SMTP id 5a478bee46e88-38a9a38e6dfmr6423200eec.10.1797781275166;
        Sun, 20 Dec 2026 07:41:15 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm16162993eec.11.2026.12.20.07.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:41:14 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v5 1/4] dt-bindings: soc: rockchip: grf: Add RV1106 compatibles
Date: Sun, 20 Dec 2026 15:40:52 +0000
Message-ID: <20261220154055.2545623-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220154055.2545623-1-weihong.guan@gmail.com>
References: <20261220154055.2545623-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_074116_170047_9B0D0584 
X-CRM114-Status: GOOD (  11.12  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Simon Glass <sjg@chromium.org>

Add the compatibles for the general register files of the Rockchip
RV1106: the main GRF, and the per-bank GPIO IOC blocks used by the pin
controller.

Signed-off-by: Simon Glass <sjg@chromium.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Changes in v5:
- Drop Vladislav's Tested-by, which was not given for this patch
  (Krzysztof)

Changes in v3:
- Use a separate compatible for each GPIO IOC block, since their
  register layouts differ

Changes in v2:
- Drop the grf-cru clock-controller child and use the syscon-only
  group for the main GRF, since the CRU now provides the MMC phase
  clocks
- Use a single gpio-ioc compatible for the per-bank IOC blocks in
  place of the ioc and pmuioc regions

 Documentation/devicetree/bindings/soc/rockchip/grf.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
index e94c83d7c..e9009c219 100644
--- a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
+++ b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
@@ -65,6 +65,12 @@ properties:
               - rockchip,rk3588-vo1-grf
               - rockchip,rk3588-vop-grf
               - rockchip,rv1103b-ioc
+              - rockchip,rv1106-gpio0-ioc
+              - rockchip,rv1106-gpio1-ioc
+              - rockchip,rv1106-gpio2-ioc
+              - rockchip,rv1106-gpio3-ioc
+              - rockchip,rv1106-gpio4-ioc
+              - rockchip,rv1106-grf
               - rockchip,rv1108-usbgrf
           - const: syscon
       - items:
-- 
2.56.1


