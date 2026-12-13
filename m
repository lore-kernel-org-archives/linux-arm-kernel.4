Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B21606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q2CjU/1l;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P93IV4yV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Rm2vUZYUbbDq0xIdEa9a5cZPLdakHwk1IPtw8k63DHw=; b=Q2CjU/1lEvGM40
	C/bqr1c6c3w1JIpKmT0ll3Jyq3bXPjhvECizjYJM2iTZBh13dBQFqdBW5LX/AeYFCurHJt4bl82K1
	LvMZFtEl5M6pJkNYLyMA383kVSgFHxp5VyCUXXtKRBNbuQc7r6+OY9wBngNZAkRVa+fxLsH1l1/b7
	HZWuC2j2W64NSHfuBu5/k+ctdnXPosAjEjs+h8BApUy9o9K7rnroo1HCscnivxS3hqAgUz48vBqZ0
	KydtePg3jLnY3gNruTA8YGPUBOfQ5Y4aqV5HIgPaLKDSfRuUOt48S4HuWPe68zhCumGVIYBsOuE2n
	m7Ofg/8z8CZdcBAW9HFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchr5-00000004jUL-3xG7;
	Sun, 13 Dec 2026 11:35:03 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchqm-00000004jAV-2KbR
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:34:48 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so2584061a12.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161683; x=1797766483; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rm2vUZYUbbDq0xIdEa9a5cZPLdakHwk1IPtw8k63DHw=;
        b=P93IV4yVZgge/7PvQ4y8J41qMRO/2zpb70hr87yNus23cbeEZT1TMkp6X/pr8nJrq1
         6im4LPOBy3hsSaUYrWiBfztOg7x862TJ7eCykBi3GVS3eYVLS+jxSXNMKdwGli8tYGB7
         PJgH6u2APtAxhmKM/wgq6iGYrpKGBfsQPdi4KydWkQUE8u2Ail2590YHOMk4pBAMH0KF
         pwBfkT9tYtiB2uX+g8oBRUmVOmQOmq17Ai2RsrhGHXPM8+johm5vP6jZPWCK7whKlOxE
         aofRvwi3KBkAEIdUYK9ppwSUvqtaqMIgCIzDVf7KhHnNhnobo6/J5qK5HWMrV7nK8io0
         18vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161683; x=1797766483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rm2vUZYUbbDq0xIdEa9a5cZPLdakHwk1IPtw8k63DHw=;
        b=NOXgfPUxJd78kOC6OyOgJPdArhJkQLMdie0c0AeumSWwjgYzjd9g0jDjtsvo4q5sj1
         ssmy96rkOeMr4q7vjMN2baePjFpFl03+1nYoHRcsV2UYrJUzlDF8tUq5gnYUR2ICEY8r
         gPl8dZtLxuATYZKyrO/XPf1AkW28agRevw0IiVRgfv1ym31fjPKdtukmj7vmaUobP/Ql
         9nCYXCDRJPCXdSPlC+z6OhC7sBBcQG34WVNwjixCSHuGQyGLUjsw2tjByPsuR/HmkJa1
         Iujo0s2l/E6P195s6S4uaWy8B21YmFu4KSCzPxrEYlD7TYaju/IihB3i0OoMTZldkJVX
         sVag==
X-Forwarded-Encrypted: i=1; AL+hErG7L5GyGMbwyUW49CimbqNUDWH5OgY+hiFeGWvH4Q9i+XAbEiH+HEbmxzGcw3E9OFnZzbtw/CdSZVdLMT1MKh1V@lists.infradead.org
X-Gm-Message-State: AB4q+uE0aFVVpqBkgjTZsu0xwi1GBFnL7AjCUT5R91x+XiKLPaUmDFQS
	IV/BzJy5BQbAh+1hE3AeETZo6rYYRdrsPMJff0IpGWmaj2JFzFzx0T1R
X-Gm-Gg: AZFdTZctSKmBN9ZId+IYXMCLLsPNMvsABRPUmmGMM2vliMUPAFCJNfX2NQ1QhgtB912
	CnQxORPyJAVqQchagXwScyohtk+JLseCI4E1kY0QrUh27oEcZWZyo1YBY1zX73f0y4roFKHFDt2
	qWR4i2linUjFx27i+PUjdT8kCAFUIfSkACoIpo0Y5sSh6U/Vr4anuOrTzXL6dDATnil5FAl3Qih
	y7q83HcMqu2R4dRvB/OSfw1WKRCPiRHUfNsCcvMVh/mkB5SP3BvGuzgEbH5Bsym8hLXOgtQPR7m
	0qaHw6SJpdACrWSPIXgE4kOWCmlFpGAtHL65V9BCQjCUnnmkbaqZnY3PVS5oncoc4Vu0qCvKSKf
	Je/mfPam8VJiBKSbyEBGRVo4exg8dlrQic6GBwgIRt8S416+OYb1IDclJ1hdtUA7Em36u35UZ6C
	20eqE5Rnn4i1UVqU0KNf/zQhLTNYA4iLQM52eEF1Ta7FQQ7nc3abpYx1F8xZekWJCTV7mbGWFLC
	1jy4HZoadeavhRsWq24lUT6QzpNG08k0rkLlHESF4hN5w187wCJw3Md74o2L75bjlwbqWQjCj3O
	zT9s1UofFb52lYwHz9akmonE4H4TIiTfm+W+2MnikY+3Jw8=
X-Received: by 2002:a05:6402:4596:b0:6bc:5423:2976 with SMTP id 4fb4d7f45d1cf-6c36887845amr1723780a12.2.1797161682496;
        Sun, 13 Dec 2026 03:34:42 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d5331cesm1036535a12.19.2026.12.13.03.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:41 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 14/25] ARM: dts: broadcom: bcm47622: Add #address-cells to the GIC
Date: Sun, 13 Dec 2026 12:33:49 +0100
Message-ID: <20261213113411.2139181-15-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_033444_626956_069FE976 
X-CRM114-Status: GOOD (  10.94  )
X-Spam-Score: -1.9 (-)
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

An interrupt-map that points to the GIC needs #address-cells in the
GIC node. Set it to 0, as the other GIC nodes do. A following patch
adds the first interrupt-map on this SoC.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index acaa19bc858d..4e9fc2a85b26 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -119,6 +119,7 @@ axi@81000000 {
 		gic: interrupt-controller@1000 {
 			compatible = "arm,cortex-a7-gic";
 			#interrupt-cells = <3>;
+			#address-cells = <0>;
 			interrupt-controller;
 			interrupts = <GIC_PPI 9 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
 			reg = <0x1000 0x1000>,
-- 
2.56.1


