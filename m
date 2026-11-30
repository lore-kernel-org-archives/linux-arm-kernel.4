Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 573CC606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZN8Rfh2G;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0HekHyK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=67p42Ur4a4Bar066ZWMmJIoHasjU5SPFeoexw1QiZaQ=; b=ZN8Rfh2G9+3vsA
	uogO9ox1DeikDm6zVArLWZo+TJuNScAp4L9Ao3NKn/qqWsSBEZF3umkxGb1b0x1cslCnK+yhmCxpX
	Uh62zAJDScS3kdsN73istHCCsgxsDvX9qfpKjfyZKU6PPbFibkRarC2cTiPis2mmrOSxl+0oG1paW
	C4rEN5IEhwVneTj05WIFTxfrM7AG3xbJsGPboqCcq1BufTFPW0+NRiQAtZHnVnghfSuhab71d0ulB
	E6bGVoEQjf29pck/+j4Araw1qkhHoL/UIiHPO93bUvqOnVCOSZ9nSNqPYOYfs6AIN6CHLQfb6p7hh
	oPLWEClXC8+INKQE0dvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzW9-00000004KAw-2Y2J;
	Mon, 30 Nov 2026 11:25:57 +0000
Received: from mail-vs1-xe2e.google.com ([2607:f8b0:4864:20::e2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzW5-00000004KA9-1XG0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 11:25:55 +0000
Received: by mail-vs1-xe2e.google.com with SMTP id ada2fe7eead31-7d6554d96d3so5792466137.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 03:25:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037952; x=1796642752; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67p42Ur4a4Bar066ZWMmJIoHasjU5SPFeoexw1QiZaQ=;
        b=c0HekHyKyIHsUK2OcuhS85d8ZyBdfM6qTk0+kBlpCxvo9ZxnVCACbA4BLbo0TbbJ/j
         UD2vbmKBLjL5EDzdiUihsJLVL+vpnUe6tEgIfmLVnnUfvCGfeSuPCbVDv6y9NMpRoJdk
         SbRmav1cqMXncROanlYGCEQWCW4kuZ3koNsmkkcdHUMOhPv84GvmTBeL0IQMORQnVHPN
         vpGLCLCAeO09gR6ZQ+S9PrIMOAn8oDgIrtomz0Z1DbgERrrki2aKHIL3+ESzPJKehqck
         X/WWZN17bCyS+OOMscvrrugUfqoBJ2G54kXDjksRmYw0Wanh9NcfGrRWo1bd7/xmChWa
         S3fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037952; x=1796642752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=67p42Ur4a4Bar066ZWMmJIoHasjU5SPFeoexw1QiZaQ=;
        b=LNTodlpyoexZQpWpD4US9IA/maPqLn22eUqWDSDXGxuNBuqeWzGTdhcybr9ckrxpvN
         eUH7ppl2dypsrgyZ2JuQuEelXYns8aTP54kTwL0E5jn9+y6S/uM1WBv+D576cC1LEPLD
         iE2bjNo8XkcY69U0UmqLpsJIRukw//aEXCmyKCStoROxUBhI15Nema+y7B/NX5yWqk0D
         pGwv1fU1+L/l/caFDI22Q7/w3yIz9f8w2K297YJYWykLWjxSP6i/MlOFMSs/Qd1+Tuv0
         tLiBRwV5aRWFSh3n2tVJkOERd2SasGBHuTzu0zjJHnwbnUcWi1IMJ5XoJWMXcp/fwa3j
         Q9OA==
X-Forwarded-Encrypted: i=1; AL+hErElHAt28HxZAnTj24OVaeCU+Pshr3mfAnKj8i4wavfIi10RkxJdiKxWaeK2H/Y6A3/6tx16evWGYB7tDTXLME4w@lists.infradead.org
X-Gm-Message-State: APuU4Z9POMIak+F5AoMroA7LtoNlzP1Q7J/SESTwlE69VBsmm8v+PBpS
	mHPSAttMk5YkUgT6InYm8FESjCF5ufePcVDK6C9j+qZSrzpnIl/Xrmjd
X-Gm-Gg: AZFdTZd63kryGfR79iVvic1Gwio+GT3xk121xOPDWrf8PiMDU3+ExhCpAHRjVJATD+h
	DCxF4JL2dJNr1q398+VesrBaQ73wPbigQ7CPiMI3kA6OuF/dQYXJt9b96RXbwwKQnD+mm+hk3ab
	8KRrXzbkBnsksVRYe/WKXJuYG1Qjh664u/MBpiDSUp2g1a8qMZVUW0kaoCO9ZbHxUhzU6T+hZf1
	MSAYLFJmyh7bQnLRE7gPubj5XH73QCe5liLrOgNG05Pp5B1UIXrHo5xqnM9XNF3437jck8lXVuN
	mysgh4a4YLmfr5DacGfgVbhEC8hlIDheZzOX6c8mhG3vxo9n0lpu4C8LG/k3Yw+IwJgj183QoLx
	DCSVKx/a3mMNuHFeZ4GosgUu8bcdgx7TC/d1ANujCLf/c/6wd/e210e/4J5Lytnv2vuCBOhbOij
	kv49ZgPf2mEsdBNc6ll8O6d9OZe6mEhMIKceOhztJ/P4MBhhllbt0LdgSEpeiBOw2NrXESBgkcm
	V8rt7+8zJnx7wh86th/IYzRtoB8X1aq3KsGdbBZtZpmYQQguUyN1zRZBsdYVWHRgNkf+RXCt3I/
	XrTIqUU8HK65CQsn7wp2UY9BkaiLZqvFkRAya++XVYVmfmbZYqzWhJEn/VNxQJU6j+tVla7avBP
	YwotZYDrRS3S3IE+JxJ670gXRco+4avjfsqTBB2bo5wPhFRlC
X-Received: by 2002:a05:6102:580a:b0:7ce:6289:314 with SMTP id ada2fe7eead31-7d7393fd96emr20346647137.14.1796037951855;
        Mon, 30 Nov 2026 03:25:51 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:ea7b:56e6:1aaf:485f])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e08a02asm33582313241.11.2026.11.30.03.25.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:25:51 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/9] phy: allwinner: sun4i-usb: Add Allwinner A733 support
Date: Mon, 30 Nov 2026 08:25:37 -0300
Message-ID: <20261130112538.48119-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130011623.3475209-5-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-5-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_032553_437894_6B80C852 
X-CRM114-Status: GOOD (  12.73  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alastair,

On Mon, 30 Nov 2026 12:16:18 +1100, Alastair D'Silva <alastair@d-silva.org> wrote:
> Enable the PHY register bus clock (bus) during PHY init, and keep PHY0 out
> of reset and SIDDQ while any PHY is active.

This overlaps with my A733 USB PHY v2 [1], which adds the same
compatible and of_match entry.

My patch clears SIDDQ in HCI_PHY_CTL before deasserting the PHY reset.
Your PHY0 reset and SIDDQ handling might be complementary, but 4/9
doesn't include that early clear.

On my Cubie A7Z, the current order had USB1 enumeration failures in 3/40
warm boots with a separate local PHY tuning change, and 1/31 without
it. The early clear had no failures in 60 warm and 10 cold boots.
I haven't established why the order matters, and the comparison
within the interleaved run wasn't conclusive.

My driver patch has Manivannan's Reviewed-by, and the binding has
Krzysztof's Acked-by.

Would it make sense to base your changes on my v2 and keep both the
early SIDDQ clear and your PHY0 handling? I can test the combined
code on my A7Z.

[1] https://lore.kernel.org/r/20261116105544.669029-1-vinicius.eduardo.pedrosa@gmail.com

Thanks,
Vinicius

