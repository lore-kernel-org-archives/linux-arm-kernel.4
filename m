Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34290606A323
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 19:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pPmdrN8Z;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZvMRdWM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:
	Subject:Date:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5KnIiKUBA7V0aNLdHz6+7AdgT/f+8ptS4jHecmPmY/g=; b=pPmdrN8ZWPm4VcJR9OHdFMNNOi
	8YW76SHChS7Dy0eZNJVPzLdSh5K519MORa9Pm6NfgV7Qhp1LLZCcl0ydLv4h5Ste7AWWYMl150pWb
	+gRLqmdwtJQriVhVU+K9CIJyfweslxP9S49lDrgfYy0OWH60XoooZl7hJZnY9dki1ylx0JvnPALh0
	4PaPCOtJQcHuz83CApZkmBDJ9sLc5QmWUMRwJ8Im3WDYsSy2ZKwvJGpkduLGyoZnF4VhbJB41o+uk
	h3L3LKUA0w9Ix4T0DCccgG4JEE8Jhu7KqWi9RNvltFXZWXpp6lxzegBOo9HvJn8fl0oPb7cEIFFYh
	3qkW7LdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBx-0000000D3xt-20lJ;
	Wed, 09 Dec 2026 19:19:05 +0000
Received: from mail-lf1-x133.google.com ([2a00:1450:4864:20::133])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBp-0000000D3na-3sXU
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 19:18:59 +0000
Received: by mail-lf1-x133.google.com with SMTP id 2adb3069b0e04-5c39d7480d3so1005850e87.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 11:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843936; x=1797448736; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5KnIiKUBA7V0aNLdHz6+7AdgT/f+8ptS4jHecmPmY/g=;
        b=zZvMRdWMDuXJFi0ZNBKXnlKoQE11AImOUF6T5awPBjUBShQFvVLysHUdQg2+PHyrwu
         WVIo+pi08DMUIs+CoGjzbc7gAEL1u4Gn2w0wfaY5WQmyG0Gw4O5cmdBVVHrKQ6reoCgV
         qGLVRJu3RRT0ckD03E+i0IWuV9vkbVWR3WndQGpulrXxD/ZjZ3lhDBNDP9mVqppIGm4I
         5xzH28CXZ2M/cNIFKKxHy613ox7NkixNDU++xFcvO4+2T7rBU+wHMsVMn09VxSpeXQKc
         gZ5ncFrZRqu6QDAsJgWa1HlBMiAO1NJ3E3Lc4XsIGgoFuF6Squ5ufth243aVCqRk8MVx
         rW1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843936; x=1797448736;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5KnIiKUBA7V0aNLdHz6+7AdgT/f+8ptS4jHecmPmY/g=;
        b=rBTau40p1J0UqmTTXDGRrtgzoRSDvOX+meLj36qfhHF5bVr1RzGFA+4qtOGP0xbOAu
         dCC12cPyztxaXSZ9tU6ed4zgx+9E3E78MXNFDgQzRSsVHGVYUoGSdJ3KzHNZ7ez4uvUD
         47RO9czeFMStaLAPWwFg1iz1mfXIv3OGzq9P4RKMRGJWyXMbMtSDdPh/AtbUjgHTCmTo
         OC685pUCD+cEQjKv8PetF1LP3/+1m53M47r1vQqaEhZoT+6Kxg70Yu/vEGpk/CcO1H1G
         GX2kDJ5fmsKX6GbfYyeBbqgIhY7U3OqcKKuOkEUjHUFS5ZjyMIRCNnZcRk5GksPUFxup
         6q2g==
X-Forwarded-Encrypted: i=1; AL+hErGPjTzRXTb9Lo8/JimRmLodRZ+WmRA9oGIxPq9CzcvzqeLnH66k6xUrvYPftjkSYdu5L8HBqcbhzctSdrVEF2JV@lists.infradead.org
X-Gm-Message-State: AB4q+uFq21zNE+VYQbQOt9ShhChwpcD3lnTiRNBrThcfRd7AfqQ/5dUg
	rL5/9jzEChFYGbf6E+XGdZGdxIbLsnKw5qKSXPmWAi/R7+ItaBBi/Jqj
X-Gm-Gg: AZFdTZd94nUv/qi0STEJfBepHTvHKn9zzzBm9kiyTPqC6nFaB8M1GNv4ivcV41SwPK+
	V/ClEIOG/izXQeNJcaVGV6qHvoQio8d41o6Di2JxE6pFhrRAPgB9efWAlH3I2BQuFN0NJ+3Y81j
	phxdfkefR+7iVDmJxsdR5ZuGpKGMBkc3VeLoeSg3TuV9JFrphkmfQ4xVCzmYNR9vjZ68ya1HZG2
	94CfmRwYeirq8bbbtORSBOI63P9aKwGmyzTUvpelHeE/Doj6rLwiRj65KRIfDRYcsQhCJK5Vq4f
	ePoajkI4vXXHmC6LciPncPuBBxQNQxl+zq5Xl2TDa3CxqMXNiqn0SVH+ekVV7m5ju5o+f4JQEPD
	hhJcvqYYKzscYrNVR9ib7DqhnDAkpQz/mTiNb8R2p7m5xr9k0AAXmlmNgWkgmWPcjSHRuwl+wVk
	+ahkONMuFv2AtTXNVPE3iwB1zInmmVs6OGfOUrKD3X1pd6VeGtBO7rWJQVY1XM0QX9mLItLatPH
	ymyGIp/nx9HqrJFzdsxdRpFRXNZycX5RF9VYdOMNNrtPcXEOJlxgN/e7ts5Ui/3a97vHAVF2RlO
	PCpuBC5sS79rb00KHfpBvNeaxgOp0eqBDSmTpFLHGYZZCY0JpwYABzT+
X-Received: by 2002:a05:6512:31ce:b0:5c3:a6fa:4f27 with SMTP id 2adb3069b0e04-5c3b49f4f60mr965517e87.8.1796843935752;
        Wed, 09 Dec 2026 11:18:55 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b04583c8desm6093041fa.10.2026.12.09.11.18.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:55 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:11 +0300
Subject: [PATCH v10 10/10] MAINTAINERS: Add entry for Cortina Systems CS75xx
Message-ID: <20261209-cs75xx-platform-v10-10-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_111857_992618_F1EA89B5 
X-CRM114-Status: GOOD (  10.22  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an entry covering the Cortina Systems CS75xx platform code, device
trees, bindings and UART driver.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..83d0a528d425 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2949,6 +2949,17 @@ F:	tools/perf/tests/shell/coresight/*
 F:	tools/perf/util/cs-etm-decoder/*
 F:	tools/perf/util/cs-etm.*
 
+ARM/CORTINA SYSTEMS CS75XX ARM ARCHITECTURE
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/arm/cortina.yaml
+F:	Documentation/devicetree/bindings/serial/cortina,cs7542-uart.yaml
+F:	arch/arm/boot/dts/cortina/
+F:	arch/arm/include/debug/cs75xx.S
+F:	arch/arm/mach-goldengate/
+F:	drivers/tty/serial/cortina-uart.c
+
 ARM/CORTINA SYSTEMS GEMINI ARM ARCHITECTURE
 M:	Hans Ulli Kroll <ulli.kroll@googlemail.com>
 M:	Linus Walleij <linusw@kernel.org>

