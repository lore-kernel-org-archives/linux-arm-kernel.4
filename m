Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0AA8606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 08:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f7dtOTGa;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mg0pOHwE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XIIaswyrrk2/kzyCKId8ReWJGR4EDJAc48KDmSKaeCQ=; b=f7dtOTGa3S3Ot6
	oYGYRwuDRg2aQyRecpPkfFhxyoP6eihhfuLIr9W6/ynbSmbEwRTcZGOz4HEXzVks3uX56iVywQOoj
	0t+ijI0/tRgryYAYz3+l8n0esliYiCd6HrlwuZOavcCH9Irti5DJqUo5j9bEwQhtIvxNfXzrRiI3t
	R+nK0dgDQHhU9m3COzpJzgTSD7iJxwVUg46ObHNw0Y/lCL01g+amJCmEzLMmQ8fTE+ME0zzRhKbo4
	g3NdsIqYLAnbh7wD8UhId/5wEdfxQ9RXqx0ZphNpK2iSJ7Jp2WpNktO4Zir5Y66hjm2zB2IJuLZzo
	8Q3NwNhz/+hPzIXXWCtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlM9-00000002BzY-2lTf;
	Sat, 05 Dec 2026 08:42:57 +0000
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlM7-00000002Bxw-0yfQ
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 08:42:56 +0000
Received: by mail-pg1-x530.google.com with SMTP id 41be03b00d2f7-cdadf7e248aso885817a12.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 00:42:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460174; x=1797064974; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XIIaswyrrk2/kzyCKId8ReWJGR4EDJAc48KDmSKaeCQ=;
        b=mg0pOHwEEAxk1vKO97ic21JjsjVSHaYb8e+K+XdpXmZyjqNOzgGfm/k7aLalp2v6pu
         JpGhVtZwNroniUs8EgUSk4ccn7PhXyhP0elmRDUrEqVqy9sqvbQAVtURmiAbNYmEDEPh
         KLv9ugUbdVyIKNVW3n2IgqmuXAapVSt912lXbOXYqtL8ZyF0tG7VkTVejleM7J0HONoQ
         HLsSK5OL5+J/Qg7WBWE1sUvC73vf9LxmCpvGzijXRv1lc/Hgb0uK/gYAzE9eRFrc/Lu2
         0x7x1X4lp7ybTSURo4x13mgiZxkWQ711OrdFeV9lfk7Knv1UfMHI7NXLQmI99kFCTtf6
         kCyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460174; x=1797064974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XIIaswyrrk2/kzyCKId8ReWJGR4EDJAc48KDmSKaeCQ=;
        b=oRRAKygvmZy24Yaj1NKjza2LU6uY06ttMZ7QVb2jlabbiJMeDWNCWtocbMSeqPbZdd
         XQhw8QXHtA9cNQUbGzMDj94PYWQVuH4pGx1wUyKrPgquBRtHhKx8nvQ+NDszSfqIXjEs
         Wd29aHz9cqDwFtivdcHCAnRZk8FYKUs+ppmGfkN7FEaLwMYnwbiOzMtB12SX4XW3518U
         o6fc951wVy7m07xj1ohULLJDXKFn4RBGjV+Z+vW/TN+YlV85XpNpqOPYhSsp9aUmlOZG
         0U8Eu7QOXRQLMNio3K0zgQMvErrQ9VeNq8wHiDM9QRNstnzW+tHiBvt00SMOKfavyVXZ
         4oQQ==
X-Forwarded-Encrypted: i=1; AL+hErELF1B/+VX6rWvd+XPgnAvrMtDw3l+SWbuK/dw+BVH59kGEsfxkl5RAVEI07Y9ay7FlW3sDD1dGTGngKgv3EWcy@lists.infradead.org
X-Gm-Message-State: AB4q+uGmq5isp5cjB/mwY1EI3WFzaH9VQ4EmzmmPIB7ie9Ak+iX529LG
	kNX0rUG1vFuTukIsn4q8btdsNT42idtQe/WUT7Pqs8dwQQWMnzrDcGL+
X-Gm-Gg: AZFdTZdyQyb3z9lD96D5VWXJU78xXj6uZntiK8qg362pgVIVZY9YZbHh7lN6ouRfUhc
	TGqjKb3ZDcTEJTsTXUm3BhfDTIfoJE5oLbZ1d/S37QA0HhGyAX3SWzoZHTYFg+/DnTuGGJvLLi8
	MwELGWpWLvZsfU39+AHDZj8GecdEenR6vg5imqcZPsHERGGjsxiAfqlBZR/0VU8a+0/oT7SV1GP
	jXoAVtCIlU1A/PWgCN2V+u9Oj4CIQnz9epCWwfyS+4Ej6QlqPSF6vI+fowbaQexFyw/KnZktea7
	U39Av1s+hfb8jEDZf0Mmvrmvy8XzrrnZKSxIfzELsa4ziD9lXZyw9ZIYAbuViCLV58um/PQIs80
	A45DS4aO13ic4zSOC5znMeHXJGlD5Uoo+bvmefm2YRJKBP4Yym3tjw+okKODBmuhKYw07bwDQES
	KMkUGdJcZJyLY2+dtD/I9Zetut1xJ828a0CJ77ej2EWo897UHytsgyChDrnu9QYADlcWTgsZt3J
	cGghs16ZdbOkPzSMbfNRlmJOIQaBm7GlJRiKExyGUH92PP+h6kqNzYcocJTjz32GSPJlWzjM1rE
	DDct4hv6MUqueombrkqeXaalqAkF2iOvlebMqRTdSpLvx4Io/OBO2k3ZOCZmk4whGWoNJFIW8YP
	ZEBcW6ggBTAgWeooqVEf0MNgyESV6//BfTsaM3lxH8ek=
X-Received: by 2002:a17:90b:528c:b0:3b0:aaed:48d0 with SMTP id 98e67ed59e1d1-3b5e0694e15mr4405184a91.37.1796460174254;
        Sat, 05 Dec 2026 00:42:54 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:4635:cacc:386:30e9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15f49sm7753670a91.5.2026.12.05.00.42.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:42:53 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH 4/5] ARM: dts: bcm47622: Add ARM PL081 DMA block
Date: Sat,  5 Dec 2026 16:42:20 +0800
Message-ID: <20261205084221.1564842-5-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205084221.1564842-1-hjf3108@gmail.com>
References: <20261205084221.1564842-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_004255_284906_108B8FA8 
X-CRM114-Status: GOOD (  10.95  )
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

The BCM47622 includes the same ARM PL081 DMA controller as the BCM63178
and BCM6855.

Add it to the BCM47622 DTSI file.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index d4da9de269..182ec9bcd3 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -208,6 +208,19 @@ i2c0: i2c@2100 {
 			status = "disabled";
 		};
 
+		pl081_dma: dma-controller@11000 {
+			compatible = "arm,pl081", "arm,primecell";
+			/* The magic B105F00D info is missing */
+			arm,primecell-periphid = <0x00041081>;
+			reg = <0x11000 0x1000>;
+			interrupts = <GIC_SPI 85 IRQ_TYPE_LEVEL_HIGH>;
+			memcpy-burst-size = <256>;
+			memcpy-bus-width = <32>;
+			clocks = <&periph_clk>;
+			clock-names = "apb_pclk";
+			#dma-cells = <2>;
+		};
+
 		uart0: serial@12000 {
 			compatible = "arm,pl011", "arm,primecell";
 			reg = <0x12000 0x1000>;
-- 
2.53.0


