Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C2C1606A321
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 16:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=02yzVz/n;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h9uSXU3+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NXfAL5JgokjlV29Het1vff1KFyJItQJ1TV30bC04ssE=; b=02yzVz/nIHT9ci
	NEqxvR3sBFEPT/g74iRD8bx1+hhZEBdyHFNQ/65HdCQx1FHuOGpyI4Wbg2CMcjOkYmI7+1IBo9ITC
	GJjRpr1TUPQQ3hiIfWCoPuIEOiAU2rggL91fYB2d3p7/zmfMCsyb3+WnUo/cUeXWm4qUGiP5GfP0c
	rCvvNX9ZexW49AOU8ApbG5XyyOKhijhcGHWLUDOsUutXnZn4dSS0VVEOY3JOqw8z5hy6jLu3gkx0z
	tjzVa6uGVZpEEMq03HvGS1c7EEZEQCz3dcR5OxM7qKFaHi5RiunytRGexcrRfU9UCU1sYRjzFrmW4
	fK2HjdldyWVcqLxWcLww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFYs-00000003pB6-06nG;
	Sun, 06 Dec 2026 16:58:06 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFYm-00000003p5c-2wzG
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 16:58:01 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1078132f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 08:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576279; x=1797181079; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NXfAL5JgokjlV29Het1vff1KFyJItQJ1TV30bC04ssE=;
        b=h9uSXU3+j8TcdAAsAuJ8SdW312ChPxaU3ZM5xJ9d8jxas8TYW3Gmfs1PEBSvNM5Ht5
         nC1Ur0VX0GsYCJzxlFQOrujDqyLFsdDCP5OxoNXnIRDY4r86NqLXU+KbirSPcmGmRvZg
         q9wvnchAFs+bGttjZMmSyjI5B1X0N08Y6AxFrqOWSsudArR1fDUpgzcmtRfTM2TLVX17
         WsqhGr/va/7FVIfKOuJKxd0IuWga/mry24DuvsMCAxfj+ukyQzQjfh13QrwqE44iDXyI
         f0hvmv7cpOFvct9A8LodB8MBHVas0K1rNAMozj5ij727qQN217iHokLzMAACttmFWUlV
         e4FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576279; x=1797181079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NXfAL5JgokjlV29Het1vff1KFyJItQJ1TV30bC04ssE=;
        b=0cmxIKVIboYDEB7OgHDP5IjjN6zXLy4hydEAGsQjSphBqag//bVSVK1qanZYR/K+i2
         vBMLggyqsnbX8niedcLZlO0jsCgH35o7ojrkA7mtPtMxvk9ctVSG79wcHjhXWxoNBeFL
         H8mcH25UQcaPxdHhaKG2TXpvHrJ4JM1xkXxhkx90OrIUMPeb5xnATLtUfHcHyKNXQdjL
         6f1IEP6G7Sbwxt4aq3o1maua+SXMrTvhaSbl0pf8mxxQN1l5GtPFLQedmZyC1LcZ73pp
         dVyVjWntiOzXACMcI0CAz0DmWtL7try5p9Qyioasr9SlUtz4NE16fNjCcJz3bbP6JI24
         nj5Q==
X-Forwarded-Encrypted: i=1; AL+hErGlwabV9PIGjynw/Efu/b8b3ckNCH2+ls2K8Arzo2q8hyML4kMAJ71EETjBkROi5OkSauXtHJcIwbg7YXX2xUko@lists.infradead.org
X-Gm-Message-State: AB4q+uHLVVgAes6HDH3WrgKcFX8nxH1FqBcQDWNkUOuDqFBRFCwj113B
	RyeDvu00Vh728KkKFoz7r5zlR0kmbS1aq7YDuZFXBemkPXIl1vkklnp5
X-Gm-Gg: AZFdTZdURY8azecPWpbNeGZ94Be1oKhTWzikNAVkY7kOBEUZsj3O10+zDYW1LOm3zR6
	dIb8nsMQqbN7Yb5wsOhU8heD2wrimtLcmx36mODyLAimst+zFcqQxUPZW63Ob/788uVtDD25jt2
	e3IE6cte03lX1Ma/5sYWhvlDLss4CXBnxP79fAeAWxtQNnK9FfGU2ZYOWJG5EgZ122XF4FTyhIB
	gQuOcR6jqmeEoLUKSJ/RSw6ZajiZeQ4NMVr4pfRRowrLaFdBDasXx03WFiA3fkYpUhJHOtOQ/7C
	LOHEhlPXVE4AQJpBfFJrlaqrZszOBtqQwX082NMZufibZaKY/RsSesl3xd/LEajol5VXw+O9DB7
	0CXutEOorzQyb8ocSs8ElLZ9XYsysMZ1SY43MmObEXlQrOJWcwL2jX+h7Xoe2tUr0+ywAPtFRen
	BFXZS3Bhx2qnYDC5iYTGDmjDtNrDC10AmOT0xKObjXEV7+1NF+M6ZWOwVPGEvc/Hqhc3ZH9Hh7/
	01+5zNtSZABSJunCOT6hApeeIxg6/IpckxciBEjqsnoRXYpUbDnZkiFHZMsNgyb1mYbkfLFHO2i
	HJaMAby4xSJVY73WrfI/hZXBGw==
X-Received: by 2002:a5d:6f0e:0:b0:4a7:a7d2:eb45 with SMTP id ffacd0b85a97d-4d1ebd964b4mr15209599f8f.44.1796576278691;
        Sun, 06 Dec 2026 08:57:58 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426825csm17248991f8f.46.2026.12.06.08.57.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:58 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH net-next 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Sun,  6 Dec 2026 17:57:55 +0100
Message-ID: <20261206165756.71197-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSVZ+NbE62q_3SNxzp1yXk5CH=ODVBk9JmzWukv0WKp0qA@mail.gmail.com>
References: <20261204143652.386911-1-wafgo01@gmail.com> <20261204143652.386911-2-wafgo01@gmail.com> <CABOQOSVZ+NbE62q_3SNxzp1yXk5CH=ODVBk9JmzWukv0WKp0qA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_085800_770126_C0530461 
X-CRM114-Status: GOOD (  13.26  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jie,

On Sun, 6 Dec 2026 at 15:22, Jie Feng <hjf3108@gmail.com> wrote:
> The block does have more interrupts like the WoL interrupt. Based on
> vendor sources:
> SYSPORT0: INTRL2_0..4 on SPI 96-100, PHY/WoL line on SPI 101
> SYSPORT1: SPI 102-107
>
> Could be added later when more functionality is added

Thanks for the numbers. I think it is better to describe the hardware
complete from the start, so in v2 I will list all six interrupts in the
binding. The driver will still use only the first two for now.

Also I noticed the example uses <&phy8> without a node for it, dtc does
not like this. I fix it in v2.

Thanks,
Wadim

