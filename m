Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F25F5606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 10:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yOYUULeA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=trDxuoMh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3VkMz9tV9DuBAmJHJoeOTeP+tQH2UkhHPmaSVn3kDx8=; b=yOYUULeAt8w/HT
	mSdOd7ZJcwAXL2aVZaiRK4bnlM6TN4HTpfWWqProJ0xTBEU9von16zxD57M/KImq1C9RF1HdH8z0m
	RuaFcZN/p+3is2U2f/HIwmYC05Jym/UR9DpUeoLVgh9y5ZRlt77OzWHBW/Wz6T3cvXqYhDpzNCnTW
	VNco6JwZacXAs/wBx2nAvH9s0H0LmYMp2b6Hmoa4VY389Ob+vVn2Zwp48I5fkm2ZTa0z0YgOp43id
	uzSngRiwXSgbanI2aIPYTK5+GwOIxzRtdSR4Wh+HdywVytDHts8KY41iwPA/YBsO0vcrV5/3xO+ZI
	wQ91Z3yKvo9BXRMOdHGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasf6-00000008n3g-29kI;
	Tue, 08 Dec 2026 10:43:08 +0000
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasf1-00000008n1n-1PjZ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 10:43:07 +0000
Received: by mail-dl1-x122d.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so7161732c88.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 02:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796726582; x=1797331382; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3VkMz9tV9DuBAmJHJoeOTeP+tQH2UkhHPmaSVn3kDx8=;
        b=trDxuoMh1iKd6ibYzO7KPn90/l9YAWp4rr60SVrFRozlHFfnTiDbXdyU5sY1BpWDO4
         dGLpReQvtFh/yBte3SdSyKbR/Fr/zboGNgmCrc5jqoLOUJ4S4RqGM6pojp5pD2jBnZga
         X1G0CBcl6dh5KOJODMJ4nWgvWiJjazUpH8D9sO8CJ2IH+tuZ4lWc5suocX1Obx/LGXd/
         8knQaz+shlPxYCL8s2yX0u1NXaETsdyOWVMDhs0OENOpBc4h72Kr1u1nJR0NoFmdHwqS
         Dm80X/42feVzWiRqv186pXlTjSr+c0kAd3CR3jYz7hrlxfYtTRISmx586vUByRhdOcbc
         wn0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726582; x=1797331382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3VkMz9tV9DuBAmJHJoeOTeP+tQH2UkhHPmaSVn3kDx8=;
        b=gAZ9mEnsrDUO80ae5QzTJI4cZOa6QGHSes856h3BXQ68hJIZt15UI/j5safNxdfSZ3
         yrWfYD+aw6DsLYH9lKXlnzUxO2RhZCknuW67puyibUpQgErux4nvcK+pFiyK+45byjy7
         WkJ+srEbxbNlsoxegH3LFZCyq3nroEXJRhjUA1CRODZ/ICR8ibT+TerOUx0KoFx35hyH
         stUG013ELrE1X6/1XW4FagfKAu1dwjr8eeLKCkmzbqrv+z/F0L5QQs9lqMpIUUh1lB/z
         F/rO6J5JP12DGuW4ITWT310o5vMyXUQFei68IDWeyoOn6NPu/Rp18PL8xktn+cOnAfHb
         ZHIw==
X-Forwarded-Encrypted: i=1; AL+hErGyODRRNwAdWTKibdp357AGaGYOr1x0J131g4tG3TVC9SnUY6IZB07yYEb8pC8cGgsD+zb97LG6yi5OW4dO0qT0@lists.infradead.org
X-Gm-Message-State: AB4q+uHXrfNrywIAFZ1UbVi+VdT5RvfkfwLjLWeZhreuKALyyQth84HS
	6DRf/mzQvgT+YJ/tN0GJJ0/i6UCcjo5Hfjw1Q3gMZxx8+1bl14WPvhDwmm38xdNI
X-Gm-Gg: AZFdTZeSJtWtUYuugfZSFFMWyKGFieRlsW9FebHHI9LEds9PlI0gxEAdmir4cnFFAVl
	0xgn43A+e/TDX9ULKUH9oDwYPDCTgjhN9CXv6Zdw5fplKi2skg2bHq9ZVtv6WjLyjAwxO4EsMWN
	bYZGJKcIoA0DzUBiar4sS32XGGYHZsiYQjUT1GbCOErLTpB7hCFsjdhW5VJ3bDcI7nOqRYSFJac
	7uZ2HoovnEdITWVNZHPgdVM+Nz40pCrJQFKWuCNOoJJLwdqp8UTEB3uYZOEA7+3Hsw8IXmz5rIE
	XPeWfS6eh0ZoddA35KMOFKFevw5iHKlom+H4s/UQp8VXdHI+ggMBcb9d9JZSMBP0Np5l+5olEvc
	NbGUz8xduLs1CaWW02Fjjw3xB9J/YE0anol+/HcI0KF2ky1Ar3fr+ubPHtcAazFo3d7nejIUNrT
	vF5V2iqejVbd72A4B1xMfa7msoiTI/Ke7mgvIpYnV3f/Qh28r927i8yM+Xif3v4ffEuCsXKvRZH
	4D19igKpObwVE3AW6e/j/B0vODPnuXRAtS7p0Nn9hMrtwZHtTN0Nmx+CIy9y0iOv6dR25J6//nI
	joKpmKj+IShmVP0Qx3TSiviwRJIu9vkDs08DrEkt7gYmfqZDcTytYDLnJHIzXqmxfDp64BYyLjJ
	z9ZJdw274ubtVah9lOUU5okZMT5aQJ9ncZQy/YYKsYrG6cSjV
X-Received: by 2002:a05:7301:d18a:b0:36a:270:ce76 with SMTP id 5a478bee46e88-387521b6831mr13664355eec.33.1796726582247;
        Tue, 08 Dec 2026 02:43:02 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:414c:837c:494c:f447])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm51227157eec.20.2026.12.08.02.42.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:43:01 -0800 (PST)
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
Subject: Re: [PATCH v2 5/9] arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes
Date: Tue,  8 Dec 2026 07:42:32 -0300
Message-ID: <20261208104234.386491-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130011623.3475209-6-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-6-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_024305_395006_A6B9F894 
X-CRM114-Status: GOOD (  12.44  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alastair,

On Mon, Nov 30, 2026 at 12:16:19PM +1100, Alastair D'Silva wrote:
> +		usbphy: phy@4100400 {
> +			compatible = "allwinner,sun60i-a733-usb-phy";

Following Rob's comment on 1/9, I've prepared a revised binding
(not posted yet) that requires CLK_BUS_OTG for A733 and keeps the D1
fallback.

Your DTSI already provides the bus clock. You mentioned in your reply
to 1/9 that you would keep the D1 fallback. The compatible in 5/9
doesn't have it yet, so could you add it in your next revision?

    compatible = "allwinner,sun60i-a733-usb-phy",
                 "allwinner,sun20i-d1-usb-phy";

I checked the A7Z and A7S DTBs against the revised binding on top of
Enzo's A733 tree and your 5/9. Both pass dtbs_check with the fallback
added, and both fail without it. This was a host check only.

The bus clock part of the revised binding follows your 1/9. Would you
be happy to be credited with Co-developed-by for it? If so, could you
also confirm your Signed-off-by?

Thanks,
Vinicius

