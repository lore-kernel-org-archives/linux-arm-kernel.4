Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED99606A68F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ugyjdodz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mv0C7aN7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=; b=Ugyjdodzg17Lhq
	tKtbkYnsCozJYuyUzBITyRu07tXMkiR1jwzxq1JWJPikTXAkpPmx0a3kwVPoDf92alTfmE/CFbPY/
	hx86FvJupVwd8ycCNM2sRjYtzgifIPUXJ7+wICcF34YdEGLnJ83tqIbOHgZ6DbNnZW8uZua9Ml/GG
	MGc+sT9USUOf1mADOdt7lgYeBkQ18uAIfaWRmcYeSQprEF0Qh79yxovm/K1m3vpI9cjn1mS/Rf3xb
	4eTmDt0vurzP8dAmmVz0CBKzb+LahY3VD5Y89mtysnRsdCblTj5NjD9G/K9t/GjQ/6/GyIURk0LDc
	dqCsrjky3o5b6DMfV7Sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGgw-00000000Bul-1dLk;
	Thu, 17 Dec 2026 18:59:02 +0000
Received: from mail-oo1-xc35.google.com ([2607:f8b0:4864:20::c35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGgh-00000000BnF-3tcH
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:58:51 +0000
Received: by mail-oo1-xc35.google.com with SMTP id 006d021491bc7-71dff013abaso445969eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533927; x=1798138727; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
        b=Mv0C7aN7thTMe1Vr5PN7Ac0tpXLwRiZFG0mENHZINvTPew/v/zM8sqwoszDV1Yq90N
         2KFYbmCQjDLEIuCuRlzOXkx/1RqPwtya7mcO1ogLJWCrfipLesHFzGa7EBefxWGKz3Qw
         pjgdS1r7p85fv3qKf1IKWi/eeADtlNH8VZvHM6+t1o/IrEdfjTBMIzp5vhROvxtZ1y6F
         xee4oP0B+tGdKTGjJc8pulKfUOErpyNtpP2/Jujy14ZIAwPVB7I1e7IUTp70L6dG5IOi
         rTUzSo+q7rixucoUrWLlXzM6VzBQ2xFTT6m8/C44lnIZ8Oc/sYdv1eyB5uPdAwPjkNj2
         bLlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533927; x=1798138727;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
        b=IbVkHsJrP56TiIYoqBT653/1Ap+Dgw+d7U1ySklRrNp5ixNha0PvQjam3Oo8/u547B
         EC/xufnamG75zUYW/9vRqvgmRG04JZHO4D1OPrV6s0/Mx1lDRVPIv1X/trpMYmPNZDRR
         U3dyniPKP3DLP5IXWRWtQbqck7o5QaEsGUEgS4XwfbSv+c+bFUPf4Bk2Qd/BbaxcLuQP
         HkX7+kamce8NG9oGz7jqHGquGWRGziY0Wy1RNQcA5dd1XAXiSLs5CooQ3iRkTulYqJHT
         x6T72uz9DGBqiLrcy5cwj4ykNjQT5OkLGqLm/fhJfN8t2s2Rs0k4Pn+8o0fOtvpLd8bd
         wO3g==
X-Forwarded-Encrypted: i=1; AL+hErHYIxj9IdPV1JlBNmwYmaHIDUTSBCkDrr/KiuwAZ1K3SucHKdKEtEgjOINJ7ed5Z5S0Aw/t2KnDsEUJSnuz6Lc7@lists.infradead.org
X-Gm-Message-State: AB4q+uEptG9ha/J9eKpfnGA7ZlnLaO2QjAKOYL+BaawwU/gTU5yHIRpH
	ZuqjlmwueWqZY1Et0NdDIxDtXBIcIxjauwexfhazUjQZe6SzZ9aT1+fL
X-Gm-Gg: AZFdTZdGedt144Ol8EnqqAM+LO+68Kmk1gKV8pQ4wm2PAyVZTF91uhyLF9ygo5NE/w5
	6ds8sTmimb9vdIBoT1nWJrD+/uwk/+d7e0Nc2h6YbsakuPMXAd702kco2H61ZPkYbhgG0EADW0z
	cuk0Xwe/R2Mev1zGku8CcKrzrZade5ZmVi4px6iKGrdJqD+V1VLn3Pd/Oza6RCLuOQqUMoAD8k3
	uwYpP99Y/LrpOJaknIS7fkmra5XNuDXXiVy+3SWV1a29MTMFRx7/3bNSTvSb5C7dHpNN3nbLuuy
	jneAdeifvUkHlx26zcHdPv/c0cB1Nc/ly1heYlxxHEIbZiC6rNjvVwnQOfG1dq4UauenHzmePqW
	FNtIErFN5cJS/qZ4H42BRLU2i2kscdGHOwuOzA9qenHd+BoSEQem80ZR5jaBsDcL5Sy5IGssAw+
	Z/lWC/noZyguwxG1z+NN+RNPS8gAIjw3/PqGCBMqWwfEpMVfUDV9/vRUp/bxdQzc8XReps8uV0Q
	5uw3ksVfwjStCzq/zp0/0Q9Ksz1YFRzm5/8wYX4X2260ztppSsLZwanhI39yCPkNfvWqAeS5sy3
	tZOhL9CbY6L4j3tWa2hFgeiSsV1RJKm7P07i+fZnaTjF5dj2oBeagYnWU/d3CBTWv5enxK+9N3y
	szWBtkn8jGkLpgw8+61KBmxvneDYKksZBCzm/5w+sG1z9HDSQ9CS4iL+nWM9UB2oPGEaFmyK1dl
	aq69YrjKb4ayF8Bf2FSl34eK6ZiBwfgRVdOJwww9i3k7loYVk+g+OUpucOvoDqcxaZLVeVmvEzv
	vY=
X-Received: by 2002:a05:6820:1523:b0:6dc:a915:335f with SMTP id 006d021491bc7-725dd2acfb5mr1983439eaf.88.1797533926860;
        Thu, 17 Dec 2026 10:58:46 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:37 -0700
Subject: [PATCH v15 06/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-6-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_105848_205263_66421095 
X-CRM114-Status: UNSURE (   8.76  )
X-CRM114-Notice: Please train this message.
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

The H616 UART has 256-byte transmit and receive FIFOs, but its DesignWare
component parameter register does not report the FIFO depth. Its optional
register layout also differs from the generic DesignWare integration.

Add a specific compatible to identify this fixed configuration, retaining
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index f380cb0237a9..35555f3bd309 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -59,6 +59,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun50i-h616-uart
               - ambarella,cv75-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart

-- 
2.53.0


