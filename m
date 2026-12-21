Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 995A1606A695
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=182op3JC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4oXST+C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=turjxB0nKovR/yX6Gm/IKAoSZLnwKs3PfgLSdF/8fDk=; b=182op3JCPnA/zyduj6d2Ug6hpl
	zmRswkWQI130Pjf/cxH63veMAJUg63E0e9WiynKm1hC1RTcGi+AkG0clebZtCp0hhawiZ3t57TaHE
	Ql1yeCuwuMr6qQkXS56b3HkxeNyN5t95EYnPuNv6OhE0HYz3H27jzhwbKPPegaf33+Z7ZQA1gvfvW
	bIfiyASve6oUHCSJYk0HjZye30O/HzYQsARAEzA+eE4VUB3Q6inrBy1MzOl/5qDFMIrMtgm5hkesn
	PG/Jo0uvsFApT9TW4DpPYCjTjqnxZf9yYPxJzEADQNfQMFGy/216AZW+3f3tcNzNEVzTVqa3hlUby
	qoxLzv9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc0r-00000007sqv-1NzJ;
	Mon, 21 Dec 2026 11:57:09 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc0i-00000007sku-4Apf;
	Mon, 21 Dec 2026 11:57:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 72A11442B3;
	Mon, 21 Dec 2026 11:57:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797854220;
	b=X3WN6WnDfGog+a4j3wFd1Yki3Ervup8KPQUe/86dShm6PsrqhccOhykp0TlMy6kKD+ef
	 JaBepCQpK2rjIfyuO8nAobGlRHs9Cu9UcWqQPSBQsu+beMFVmEdbZJzdvpYJYkpF9d4Fw
	 Aa4Z3I0ewylKECj2f5xjOJtwjPr8lgY2gFxr4yOF2vttwNeO1igAunfYljnQFnhMtzBCD
	 dnuF/J78EV5ujM9sMf6CNQJQaUAanhlaPxHyl0vCAoeI1UxHY+pnJCL9b+CC2SwskOtnh
	 uLX8hUJX6Z0T1qmJSONzCQjRIebYQtI2/DV6u2ZIbDBfex8HxkldAhQW8Y/QSWRzI5g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797854220;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=turjxB0nKovR/yX6Gm/IKAoSZLnwKs3PfgLSdF/8fDk=;
	b=zNX6Dqvx1S30AqlaHu2PCgSldBuQZ9B+dBQhCfQ3hnXs9Dfxtw9MGbtgCxcdOn8GtHFQ
	 c3MfrYWeFsX0/4LtK9TqKX8uCicrUhNB0v0JeQPrLi5jYCp9m7hr+p2XtPDKZdq+d5gR8
	 N+ppF0P51R4J8zoiobDSOfO88LY+rV6mXdx19mV9g8KZNBXPG/msgF4VBqR+hANmVt4ea
	 w1qo9A7lpXATzwtUc/ZnEq8cbSpa26JRZ6l0MOuBbDI346iI9xLOw0p9XxOCwiHhRsmfG
	 4TC/e+SwP9f6oASNAKCs3TN7NeZ9fC6JNiFUaVdnZxbrUFmv3t//tuAdPB1ZMMZlmUQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C77461F000D9;
	Mon, 21 Dec 2026 11:56:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797854220;
	bh=turjxB0nKovR/yX6Gm/IKAoSZLnwKs3PfgLSdF/8fDk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=J4oXST+CeV0DgpVGcys9+douJCYBpA4wJ1Oj4hLQWRWC9wUJ1WoY0gPHybKnxy1RU
	 VObW/OrGwMVTATJvA8arAxvTvSpYKtyWwG7Orr/mAqb3iRl7lS6QMHei6YamFcOAl2
	 nj9/7t2fdrTk+xvD0RXQZ3n+FWv/wzoGPG2jFKD51zcISJC3v5vVruRHZP1wDNei9S
	 XifM4sJ5VTDQ2d5Oghv5EWNEzhppL4ohHldkshQffCZ7t+yWjoVQDOjqJm+FJKpBUO
	 XfH2gYyZ6wnNCVWU9JTryqJSUuSdp+YRXvztnc1K+Hb1OBd1a5PJTPIuP4msJqjSIg
	 HiComvAjk7Ypw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2897656211;
	Mon, 21 Dec 2026 11:56:59 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 11:56:57 +0000
Subject: [PATCH] dt-bindings: iio: adc: amlogic,meson-saradc: Add Amlogic
 SC2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-sc2-saradc-v1-1-f442aebbc00a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAgUKWsC/yWNQQ6DMAwEv4J8riViVVD6laqH2DglHNIqhgoJ8
 fcm5Tir3dkdTHNUg3uzQ9ZvtPhOBdylAZl8einGsTBQS50jcmhCaD77UTCw9treBqEuQBl8soa
 4/WWP58m28qyyVENtsDdFzj7JVKPq4ism3RY8D1wPx/ED7TjS5ZUAAAA=
X-Change-ID: 20261221-sc2-saradc-fbe7e089c26f
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797854218; l=2032;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=Yvavo6V7ZS7UV6j0Pg3kYnhXkbRoZ8fVNXnEg7jEL9Y=;
 b=0nHCxsSw6gCN1kzxNcm0/FjTQ2QY6EI+YFH53lXPUsMfoaz2LGFpxHy8ag4AdOQc3VYZXFeNY
 15iw3/CzzZdAPwMNeJprWfcyEy0sDo3wZchfRhKmpr0L2pqNsxu9FkK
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mayank Raut <msingh2127@gmail.com>

Amlogic's SC2 (S905X4) device tree identifies the SAR ADC as a G12A
controller and supplies the same four clocks. Document amlogic,sc2-saradc
with amlogic,meson-g12a-saradc as the fallback, as on S4.

Link: https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/arch/arm64/boot/dts/amlogic/meson-sc2.dtsi#398
Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
The Amlogic SC2 (S905X4) is a sibling of the S4 (S905Y4/S805X2) with the
same peripheral register map for most blocks. Mainline has no SC2
support yet; this is part of a set of small series adding it, ending
with the SC2 SoC and Jio JMSC200A board device trees.

Testing: Built on next-20261217 with the combined SC2 series.
The revised device tree has not yet been booted on the board.
The Jio JMSC200A leaves the SAR ADC disabled. ADC conversions
were not tested.

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
builds, hardware tests and drafting these notes.
---
 Documentation/devicetree/bindings/iio/adc/amlogic,meson-saradc.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iio/adc/amlogic,meson-saradc.yaml b/Documentation/devicetree/bindings/iio/adc/amlogic,meson-saradc.yaml
index 535213ba0c5e..863146a98155 100644
--- a/Documentation/devicetree/bindings/iio/adc/amlogic,meson-saradc.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/amlogic,meson-saradc.yaml
@@ -30,7 +30,9 @@ properties:
           # Usage of this generic fallback is not allowed for new devices
           - const: amlogic,meson-saradc
       - items:
-          - const: amlogic,meson-s4-saradc
+          - enum:
+              - amlogic,meson-s4-saradc
+              - amlogic,sc2-saradc
           - const: amlogic,meson-g12a-saradc
 
   reg:

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261221-sc2-saradc-fbe7e089c26f

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>



