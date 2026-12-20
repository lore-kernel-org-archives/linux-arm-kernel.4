Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F33606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 15:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dCdzObFv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vrK05+Ws
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lxHcU+mi/xCwYqdlguC15bHr1L+n4isOdyn3LJ5c460=; b=dCdzObFviv0Sc5
	5YOei3AJw4eUwF8kd+FsTcB8nmwlIbN5zU3SuuF/DrcDTYHsDtO+UUnluo0rVFvPSxVgGOaiXhQlk
	OfzloX1xJX1prC+gfJINJxBV//0PJBGmsF2r+AqeCKsjQsWvOB8sEh4Naem6QslFROQP3fi45dISV
	NfTLDuW4sV8EczomqSjGx1IxYE9b47v4VeVfcbUPJfBIJ7UW+okf2RIQPk3d2+39Me1oLouVNlsXK
	uN476fY5+pgqTupIZjRrSZB44cz8LEQMhtXfC8SmcRKQQvIMNGLt/4K6UTRB/5TP2Ds6jg3Fc25SO
	BW0JRXTW/ykUd7/eZvhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJ2a-00000006Tvs-2yQG;
	Sun, 20 Dec 2026 15:41:40 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJ2D-00000006Tf0-48XA
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 15:41:22 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38aad6102a7so552411eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 07:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781277; x=1798386077; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxHcU+mi/xCwYqdlguC15bHr1L+n4isOdyn3LJ5c460=;
        b=vrK05+WsnfpedWE3HfUMxmoYkq6fNPOfH3TCueretzQjZaofvEdBLlALfVTni+wEn1
         dsX0n3g6RSPFkNxpnMh3UfEzp96FvbNXCG9X+DjiR8G09nCNQrm8biU8lDVMuTU9C9Ue
         3qQcriWbSraGpAJegf9HJqqi8tsDe/HJ6wse8mrbkecjkAh1rlbtr8+DC4hXJoqOJ85B
         dF/dY2zZ3Ju15OvkVkCKfd8Hccb1q4e0VWeNbGz+z+KUp1MjWeVd2zejMXnwjrsIYGT7
         IrMVTZApSA6dKjyBmiVkpCYEeqqQMOXzeClu16YYqocF5wzRGt4ccPq3WAe/ButVWbKU
         t3Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781277; x=1798386077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lxHcU+mi/xCwYqdlguC15bHr1L+n4isOdyn3LJ5c460=;
        b=1Iw9eWsb3dlZx0sTlbx6dVYnsusFiXVRRg16kiEH1wac1W1JdqhNNokTuwCpmiR+oK
         MvmncnxLhrthRCa3U4dJ8LXTIMqrrHOlKiDDzwwWTpciDZCgabcgmAYJz24POc1mFzvO
         UO/zyfUrmdrQGk3W8ZtRM0JZm/zonEy3TP4Ujpth6Jjtz+4QkUyijxJ+rr+JTTNF0H53
         WmgtXYQDCZyRLuvZDt3vYEn3U13lu7isk2MH/hmYKjm4S1c3+PzEJsC3i2FH/g4230/5
         Tw0fz07euZvcP3upRu+10Ko06MwPD0CiLz842+C0YYlLJJgw0IwUmMC9LTEecu185WjP
         tW0A==
X-Forwarded-Encrypted: i=1; AL+hErHObRX81OyIg73P9Mbc93W43dw13SkcSax5Cgoqs0uqRqzkimI2aaHbvTXgMnBLiJGrTeEmoxn2IlJYh0rtxmpg@lists.infradead.org
X-Gm-Message-State: AB4q+uEoQw53HKrPlqDc6gFh29U5V5ZUj1jCfKdlK0G70LSNKifmd4gT
	/vj2eohehlOjFQGO9Wp/2pqZ532PKvM6KMMlLSkKyrrVbrpde8Zxy2gi
X-Gm-Gg: AZFdTZeHpX+Zy4GgQ0THZFwag8b6pFc7cyfw9n3mcNHu2qAZDcV8NBP20Y+e97z98nF
	Qjn8YLHfyEttSwuH0QYgAENndeJ6o7NieFSiio1Qgmde3pILGC6hLk9K27dVURTryDn4SYT/ljT
	Hry6jLZ5GDFCj2zO2LbcNnnZiqEaz8/qPps21rL96HbcENproi8ypI0VFezUAEve0x+12vF5aNY
	oYSuagiJjob5rKVRsGnKLP4b89p3JhuyoNNvHYnW7R4rUG4MHAHSM8CkBxGxT072T5KIuOewr1k
	F6ccya/tR7R2apq/2jdOZLXjjZsse4iX0iGXhruKbo0dj3OL2cXnz0G9kKumuTvsUUlAwjj15VS
	4ekVfPyllDi2rZPczKAY1SkV7T6r8PUaM7zAdbi79PLN9K/cuMmtImzhOjirjO5pTS007urtEWJ
	ppfwXk7gI09KjynXqElpmI0F22kXloOn4mOIVt0yjDbzlFPCwDA8LOHFWRr5ymBkgS8hZpuwSO1
	mtlkUW0fe0pc+VnFhaLbA0o87hzAd6k7VBQC3JuGkY3iMbH4nUc/uL9+Oa4qOm+n1ctYwf94gmh
	2T20DDnMbAiCjcnvOlqwIbTw7550G9B7hvge/XZDb+lypoi9dPgdF9dqnEY+Oh4L3+p5SNC2dFO
	L2s6osTnA4d1vpUFMPpOt
X-Received: by 2002:a05:7300:e402:b0:389:9ebd:5538 with SMTP id 5a478bee46e88-38a99bfcd23mr6685324eec.0.1797781277303;
        Sun, 20 Dec 2026 07:41:17 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm16162993eec.11.2026.12.20.07.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:41:16 -0800 (PST)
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
Subject: [PATCH v5 3/4] dt-bindings: arm: rockchip: Add Luckfox Pico Mini B
Date: Sun, 20 Dec 2026 15:40:54 +0000
Message-ID: <20261220154055.2545623-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220154055.2545623-1-weihong.guan@gmail.com>
References: <20261220154055.2545623-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_074118_053930_A0962552 
X-CRM114-Status: GOOD (  10.16  )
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

Add the compatible for the Luckfox Pico Mini B, a small board using
the Rockchip RV1103 with 64MB of in-package DDR2 and a 128MB SPI NAND.

Signed-off-by: Simon Glass <sjg@chromium.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
(no changes since v3)

Changes in v3:
- Place the entry with the other Luckfox boards, in alphabetical order

 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a24949b16..2f7217051 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -852,6 +852,11 @@ properties:
           - const: luckfox,core3576
           - const: rockchip,rk3576
 
+      - description: Luckfox Pico Mini B
+        items:
+          - const: luckfox,pico-mini-b
+          - const: rockchip,rv1103
+
       - description: Lunzn FastRhino R66S / R68S
         items:
           - enum:
-- 
2.56.1


