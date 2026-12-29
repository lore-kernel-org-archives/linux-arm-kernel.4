Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5D4606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 13:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SdtG6ZYE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mgqznRzO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FGrmSDJKwg1VwK8wTtg+yZVGtnO6kAFoJ3QN5Jz8z8o=; b=SdtG6ZYEPK0qhrNp46X6OhZyfH
	ZmnVxKnXKD2kzq/ocES8jfkEjXo0XNaga0H2qwhmXiti5Y/JN/88cNKEbQlQIJinYt/8jdrvflOby
	4X4E+TxwTIb6S99dWR9I3qgOg/drTCUIFVpWGDGc8SrUMYHG0riWcYrFoq28QzT2ilve83d++8s4k
	yzdULmGEALHQmGl+TaRL6giJmZA90cmFndysPKsVs/FKG7FShnIP/rqwadPs5sbrXJYbnTY53Czsg
	hU60mx7qICb04gD9sH+g2qSa2hSEtzD/6e3UadTGJ742gSQ1LiDrRzfkZISwgisJoh7XSYSZU5T5p
	gigxGPDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWtI-00000003zg9-2CcH;
	Tue, 29 Dec 2026 13:05:24 +0000
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWtG-00000003zfr-290j
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 13:05:23 +0000
Received: by mail-pj1-x1034.google.com with SMTP id 98e67ed59e1d1-3bcb13eb3a3so538323a91.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 05:05:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798549521; x=1799154321; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FGrmSDJKwg1VwK8wTtg+yZVGtnO6kAFoJ3QN5Jz8z8o=;
        b=mgqznRzO1Nrbauha8fnDc3BkSiFYSgnGK6VPaEMjsDHVTs0B2wthq1itegq+8z3XNZ
         EBDNAZd98lpqj4B+Ab8JYfKUUSR0TJfJwLjU0MNUPpWK4JB0dBYo/Tgh31GSqBLFTXlT
         jn7wjapWmNbEnX0yYq5QzJ+9dfBx/tbNYG3fbpvYJSoPGDoOOSh9eW1/nQXjOSCfAGjN
         PldJX/qhx72bPHnp43TaZLPuYbY50XT6kcJnuiQblzgxzyp2PUXyO97vXJilwzna40Zp
         9pVqfWgLDeWavuV9RU7up4S0ZurMrVr1+wp096ghoVec5lGsC+x6fjAmKYdLcZeE7jtI
         fyqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549521; x=1799154321;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FGrmSDJKwg1VwK8wTtg+yZVGtnO6kAFoJ3QN5Jz8z8o=;
        b=swxp/izga5MWOV/3KKTO9a214zvKRR6zQGbJfZhNmvlOql6S94+zydZoELeBYfh0Bu
         Po9lcB5PQl9THzyiQkh9heAv52fR4fZK4pINIld4iBbvtSmFk+EOA1eAl5q9o6wXfNQg
         HVbqKAA8Hn2O3xItncwlFJRT21qGmNhqhAhCrV3A7bnSTwpaJX/tfK3tqVqJt+VfyASf
         k1F5v9L9jQOFE4mEVca6GfOhL4UH94l8DOO22V4E0wPzKUvygfeq04ceqi81Wylf5/rC
         iu8tSG5G/C32s32YinKG2RkkHyIa9/JBQEEvjbJums2jt+ImK81aCQeVuhBsnm0hUZoO
         dTjw==
X-Forwarded-Encrypted: i=1; AL+hErHTx7s8tgsDxJJKb016AAfmBj00oneYfpOuRhOIa6Qwcctu8LCNASW4wYu8A+q2ZwYB6rKHvPdno3W6aXUwBXiB@lists.infradead.org
X-Gm-Message-State: AB4q+uFRtuqRF90vkpeuMLkhi175wn04gvw7X1cHFMAQWe2DzrXCKVa/
	K8xh3V2t+eDxg+E+BlS1h+pVcwwPt6fvo08EiMJDseMhQr93zV+1T1IC
X-Gm-Gg: AZFdTZc7/VvKxLNyYofCtNtgfYxwGEns9r5OXuOlkZN93yChc0CiXDmDqIQcYZAyupf
	vQTb7VMZF965B7iXkmvEmW2sldB8oYepzkTg0KTIYraWfVXbB92wXeDGlztaptDKuywhbe7o698
	jBZqDNWsXs+wOhDXmWvqIsvaqNRqqi+0VFK1jc7xCl6Q/6PpLq3BTtetWEZTl+rgWqsenAePsIU
	PscgdifOoFD5DqwV2ng76iTTGlbVrT9h0MyIDooQdNrqwYtAlpyVcVVhPI7UbL6DE24Z2YyWuVC
	2NiC5gZ3cSYthoenr5MVQ+H03eHE/LCPbbjhPNc9B/Nme1b3wCvFMVVC5yd29OUizK5x8TxBqn+
	ih1S+5BZFePcE0pr+6GVfpc90HmudKMHzliVN5smxMCNQr0HwJTG02ZWKixY/6u6a5qZUJaTHK/
	V6jjagmU/V5bCnU6uEQvkTXQIFhi/SO4+avrYOJBMrjKIyXz3FV8F0iO4gAAbhBS6aC+DSw28L0
	ed1gpZsbfRXHWoOUKA2mvUGKDEfQ4+A6iogwyDeYZPS51jD5ZDkLW2T5tloXHC/F+cOeqxlzmha
	f5Mwaixu+NWxdjY5RGYmxVZhPOhyGbvWENGuL1kMoXuCCZYVHZkmxN5FNlMPDC0YgACBThRu/8K
	HBtqJvFM62yytRIsP
X-Received: by 2002:a17:90b:1c09:b0:3b8:95c9:c467 with SMTP id 98e67ed59e1d1-3bbbb6b9a25mr19712261a91.42.1798549521066;
        Tue, 29 Dec 2026 05:05:21 -0800 (PST)
Received: from [10.10.15.228] (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm48613123a91.5.2026.12.29.05.05.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:05:20 -0800 (PST)
From: Potin Lai <potin.lai.pt@gmail.com>
Date: Tue, 29 Dec 2026 21:02:48 +0800
Subject: [PATCH] ARM: dts: aspeed: sanmiguel: Enable MCTP over I2C on i2c12
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-sanmiguel-add-i2c12-mctp-controller-v1-1-453d8e9daf59@gmail.com>
X-B4-Tracking: v=1; b=H4sIAHevM2sC/yXNQQ7CIBBA0as0s3YSmUS0XsW4QBjqGAoN0KZJ0
 7sXdfk2/29QOAsXuHcbZF6kSIoN6tSBfZs4MIprBjqTVkQ9FhNHGWYOaJxDIasIR1sntCnWnEL
 gjBd9vbHvtTKeoJWmzF7W3+Xx/LvMrw/b+k3Dvh9JpMWZhwAAAA==
X-Change-ID: 20261229-sanmiguel-add-i2c12-mctp-controller-5678ef961af2
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, 
 Patrick Williams <patrick@stwcx.xyz>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, Potin Lai <potin.lai@quantatw.com>, 
 Potin Lai <potin.lai.pt@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798549517; l=1093;
 i=potin.lai.pt@gmail.com; s=20260522; h=from:subject:message-id;
 bh=SuYJL3DJrOfWjadnMv/6+KczNEhP2B/DvXYBp77VnaA=;
 b=RVMN7zYpELdcr12vrrcTmwhwBacZCyWLmVcFjUPngNFKhuc4eyx89LYiZmbM+qY3C5Qgw5hqn
 5/9G/TK+fc1ApQWeVuXqth/RCs8jktJf0dMP32oXf2KXvd/HkxHRY6B
X-Developer-Key: i=potin.lai.pt@gmail.com; a=ed25519;
 pk=j3/nMxzz1ZPpp1revghyZ8IqOnwi6RWfuxXN2XrNMRE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_050522_560085_F760E97B 
X-CRM114-Status: UNSURE (   9.25  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable MCTP over I2C on i2c12 in multi-master mode with the BMC's
MCTP controller at address 0x10 to support PLDM and SPDM communication
with the External Root of Trust (ERoT) device.

Signed-off-by: Potin Lai <potin.lai.pt@gmail.com>
---
 arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
index 3cc6e772cc8c..54b00e5c4e4a 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
@@ -537,6 +537,13 @@ sw_config: eeprom@50 {
 
 &i2c12 {
 	status = "okay";
+	mctp-controller;
+	multi-master;
+
+	mctp@10 {
+		compatible = "mctp-i2c-controller";
+		reg = <(0x10 | I2C_OWN_SLAVE_ADDRESS)>;
+	};
 };
 
 &i2c13 {

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261229-sanmiguel-add-i2c12-mctp-controller-5678ef961af2

Best regards,
--  
Potin Lai <potin.lai.pt@gmail.com>


