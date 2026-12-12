Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F3B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 08:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U3HhFOBV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=geoUnqd1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Date:Content-Type
	:References:In-Reply-To:Subject:Cc:To:From:Reply-To:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aIsZJXI5Lo8+PdPjRJD0pmSaBhJe4j7wUZ+UtDA9w08=; b=U3HhFOBVT5jdHGy53EJnkOERGT
	yBWSWNua/WmB5g94h0PyI/Ld7ryjpN8fdGJNbrSlL2//XG4PuAqtggpvUq2MtPdvyLDfymBKydtVZ
	d/MuRNOoBlv/jnqugGvRiRMZSG4Zhh3UDVnijrqTgNsRzQWj6hijokPgNVEOwU8DUl90kYzyRRFmU
	/6leYXRgKYFCl6vrXLd/zsml+BjAH88QKEEiQjQfpLmwr+lJBgeOUAI4v242MhqZ8dItUUY5IMQ8r
	ayluLm7fRMSFZ04ar10XQIRJpRum+Fw95RKs47qRbNb5V/IpccI3jQ6eWFm3bIxjv7pZZ9S52ClII
	c4dnIuhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIjf-00000002ibN-0ix8;
	Sat, 12 Dec 2026 08:45:43 +0000
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIjc-00000002ib4-3AwA
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 08:45:42 +0000
Received: by mail-lj1-x233.google.com with SMTP id 38308e7fff4ca-3b471f641e1so1905891fa.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 00:45:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797065138; x=1797669938; darn=lists.infradead.org;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aIsZJXI5Lo8+PdPjRJD0pmSaBhJe4j7wUZ+UtDA9w08=;
        b=geoUnqd1mfIR49o8V0ruC2N712Dic7K63zX01/rmqKxkztgocHJu69XDtPZnpicCFd
         R6w5he70hdYRA4WqmXSm2DuKIA0IF9uYK4XaDOpLs4l3Xh9YocUuafAV213qxKlg7EnE
         jkOwEOPpeE+NMruf6W1jA9HGRXc+zIOTS5pk2HT348vAVqfjCicVgxbN7FqPg4X9ksYU
         TOc2gCJ18WDbDfPwSWJMvBHA8EyTQO/ER3hlHp+3ZlRLWy9esBbw8/CPqCirFeQrUF15
         7eF1saEU2RcruH7BY3x8uQxOUSq3EK+DBJXieC6WL94PSGR98w8U92VL+grA/awGbZn2
         bixw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065138; x=1797669938;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aIsZJXI5Lo8+PdPjRJD0pmSaBhJe4j7wUZ+UtDA9w08=;
        b=VqZxNQDMhDMbHVadgssC3WaSt6tqM8C0o/hGsXioCvhQkR6XGUHJB4timLFFIUZZww
         +77ts98XtVkEdHHfnJ5zoCdYMQxxEBEJb7xCeMMyy//3Nd9K9P1VRsKhyGunEoMIXnx7
         WkT6znd/IqQSqcwGkktJyQXekS3Zy11beI7SbcKIFq2OuAFEehd3J7VnFTmT/rXwqzX7
         +kHvEWrck/GTNEBT8lJDDicYrEDAxHwZiSzwtcTh9yRjd/qooAfB7r1UoxANzZ4oSXuS
         Z+LBFzmbOQg87KzPQwbc5F/6rQsxI72l9R1GVwsZb8Yyrx5fPaycp9/gCoUoxG5V3MjF
         mmoA==
X-Forwarded-Encrypted: i=1; AL+hErH2v9I2qjMaYt/JlrpwGbcTxLjMjXGMXCPslDaMgwRoeSWHTr0TS1C96QJGnAvnQzDv19blfBGOeNd3JGAcgbXV@lists.infradead.org
X-Gm-Message-State: AB4q+uFele3jb/bptPdemKr4pm7gU2Ud5nvuz1+h8IDGdYE+Gkl/5Enb
	nYARRou+K/RpmQo6Mm+acgzVO6p0Xzm1uiSb99lo/uSm83+yoLWoB6q8
X-Gm-Gg: AZFdTZeUL9FbNG9oM4bYUzlLYrsbHzS1l7haH0jVhIuQQxuJ45m+hfTLkUyILgonvIi
	X6NwtJfV3j55dxqSGwzu78e0yxf92SklErLjQTHrE5F/3BC29NaIO7D3H6UB+T7ne4kJmJUwRer
	jdA0EQR8OTHWYyghkRlH6xa5KYMNf4cY//ZEdQMtb9crDUHHvOxYplHe1G31PuQl+ZuUxfqgxjv
	yXn5hqKi9583Vck8M1iD6EmtmVQcB0YFQr2mFISuHJz462j+9L0y97oVKHP8fRV4CYe1oo40BBn
	WOuNsktn5Cuy3zhni4wFv3FbtqO4kreKXl3bLb+dMXJJF/Fe3S3IPaxYRaz9zx76b5Khlbuezg9
	7J82509Odqg5dn5scgup+kOlciK1F2GGQe3j9jYo9HFhtnpU6vBy1W9Rbvh6XfwdkzsUp2euaXB
	pt1U6beN7ZI+jRuFr6ErPBtMZTBFYoRKvDe7bjY2kTi8xpWKGY/xcUVFmdLHLhkV5WAjZQu8baK
	vYBtwCxp6FEih0ztvLMCG4xR8gYzmtHkP4g3Y80NUbQM0h3ItBM8IPKuFA9Sdp5TcJYpJFG2vCt
	Z+rOaipAHrT0uJMvK2jMYy8RSX5q9YBT428ctdOXnwQbklO4jmYsMDw=
X-Received: by 2002:a05:6512:b93:b0:5c1:ace3:1313 with SMTP id 2adb3069b0e04-5c5189507demr102465e87.29.1797065137838;
        Sat, 12 Dec 2026 00:45:37 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c518f36a01sm58709e87.11.2026.12.12.00.45.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:45:37 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Brian Masney <masneyb@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Stephen Boyd <sboyd@kernel.org>, Jerome Brunet <jbrunet+clk@baylibre.com>,
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-gpio@vger.kernel.org
Subject: Re: [PATCH v7 3/6] clk: Add Cortina Systems CS7542 clocks
In-Reply-To: <179685725722.364129.13176771017870447526.b4-review@b4>
References: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
 <20261208-cs7542-syscon-v7-3-94bc3b586968@gmail.com>
 <179685725722.364129.13176771017870447526.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 11:45:22 +0300
Message-ID: <179706512247.4.6828433271457472473.cs7542-clock-dividers@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_004540_837554_A1F33C06 
X-CRM114-Status: UNSURE (   9.38  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Hi Brian,

I made the provider selectable on ARM without ARCH_CORTINA_ACCESS
and kept COMPILE_TEST for other architectures.

I also checked all seven strap values in both GPL trees [1, 2].
The nominal APB rate matches CPU divided by 4, 6, 7, 8, 9, 5 and 5,
respectively. AXI matches CPU divided by 3, 4, 5, 5, 6, 5 and 6
when rounded to the nearest Hz. The standard fixed-factor helper
would report 141666666 Hz for strap 6 instead of 141666667 Hz.

I can account for the rates, but I have not found a description of
the physical parent. The code only reads one strap field. APB is
needed for the system timer before CPU and AXI are published.
Using CPU as the APB parent would require bringing up that parent
early as well.

Do you know of a reference that distinguishes a divider on the CPU
clock from separate outputs of a shared PLL? Would it be reasonable
to keep the nominal rates until we can verify that relationship?

[1] https://github.com/futuretekinc/cortina/blob/aafa3821f0934eebe8137726d4e6d5994c1ac3fa/linux-2.6.36/arch/arm/mach-goldengate/core.c#L272
[2] https://github.com/futuretekinc/cortina/blob/aafa3821f0934eebe8137726d4e6d5994c1ac3fa/linux-3.8.0/arch/arm/mach-goldengate/core.c#L272

Thanks,
Fil


