Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E9BF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AO7+F0ZE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NLM6O7tx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OvUcwbAuScXrxzhoLr1uPODNTXTkPAopGFY5jt84cNo=; b=AO7+F0ZEyCW24e
	rqFPxCT0eRZR+ORtOJiul3bpr3C90wl3KJgMH9vYEIQiEjjj+MpFEHzyETivQGd6WB7j+6elrc2hb
	s1vOmU3PFysvKeIWjE+M4v8Fa9hRR4//1UpOv6M46xKPtcAme3Y4wyblYgGT8rpwXtBsH7xMlw8UU
	1Eh8DpvM0p2UbFQ8L24fXYw2Yvjxh3EUKI6DsJXbKsjgyT8J2r9yeq5Uw7k+0d72q4Y7B6QuP94n5
	kNfNAC8rhrglxrd2vVI/Fi3YTD5alTaXP4bFmmZA/cuVhnm3O5+avGkpbYrbJErUX2vQ4jPcDzqUD
	vIjaItVRKJUz+wEj+Cyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbc84-0000000EhqX-0znt;
	Thu, 10 Dec 2026 11:16:04 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbc81-0000000Ehov-0Jsr
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:16:03 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-386d1859e1cso712027eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 03:16:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901360; x=1797506160; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OvUcwbAuScXrxzhoLr1uPODNTXTkPAopGFY5jt84cNo=;
        b=NLM6O7txR8TzkEzkfqJIcX1Tr+WLIi/mAwRkqnQQ67d9Bk02c91CM3KN7I/Ltb6cy3
         OcvXnz+PqYyVLyfZefF47Ycifd6VPhxZvd1NU5qT6BQqp9aPskMnTSPMc8qtTHcjsjpC
         gmDV90ws8vvCCid21yJFcBTxr08njVDgCxgcYrK9vgmBfuEHFMDY4yYh9FORN641NAbI
         CbBHFIZwW8LHXQ12jiDi+kEPcyeRWEXUEJPIc4UviBCSscNByR4Xp1NeiOCgp76Gha1e
         Fn4vpdBl7780qxx6v8Diw7Lk4ZjgGusEPhidH21fIU38J3pW4IoAMSoFLTqPdcYLUfyg
         eO6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901360; x=1797506160;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OvUcwbAuScXrxzhoLr1uPODNTXTkPAopGFY5jt84cNo=;
        b=cW3h1eBQhLZdvYrh9k8HGY0XllRgOoQb7k4KDMStcFXrQUgmJ+opJZRoL6Rejs77Gu
         0JmwgOg2ksvrgmHaB/aktD3eE+p8tKzomDMAj5sDsyZMc4B6Mt/5r5hpJsGCU773n14Y
         Y0wZuavFGZg2s+ae8fk+TchbNo/iDC7tttKn8d+eLBqZ24leiGfsJ1+cD6qknB40WaVR
         UFclvgRTCRS3H33udjAGa1uq+BbajEuanMe+zDYt7Eukx5rtZDbI1/wEVz08daQqwi3Y
         zLJZbGZl1yzYHcXNbc9Jg1V638j74tUp5XLHUVaQqMS1iLAkSRs65TQnY+3z3scpN+Zu
         cdoQ==
X-Forwarded-Encrypted: i=1; AL+hErE73B/7Vc1bK9qP3uX8ZaTmfhy947qPIwUIaK4xZMX6lb1DmeemL/IGZdk68YRVvgD2q1e6RJgCeinBBaiIMiEv@lists.infradead.org
X-Gm-Message-State: AB4q+uGhkej0hg0rNwq4MBg6K9hwcq8lfg1Q7jpTHCrnW5dvm6utFw+p
	gGyvQgr3GhmzlpPFxPtJ3TUkj3iJRrO+41AfNcx2R5MFwhPdPNuZDsOp
X-Gm-Gg: AZFdTZc00ygYn0f/9nMoTMInyEsMEnDLOP7QAWqv+49QVBw4g6+GT85Cr8dRd/OqkZR
	Yua2lLMhfdRs2he+jcoKmCBRAQ0pR3qdMmoqJqxMOXud5LOazH+1TeGFIXzSii3Y78BTlnaWcRz
	BAZiMYAxGfgYS5SOwUHd3uu6Km30kWsxMB+gMWpI4hKyRTPakR1k/hxOSN7kaTuOwuuDG41l0K6
	IqOQRYS59JpJA8/Wgf0E08WjL7Sc0gPe9tYbq2alDyxtR/BuVLq0FtXoSAB/97zFNJsZURZvh9y
	20R2ooYrPFplbcTOQkCw0GKe+fxAyxtLrexPpM2oh1uktw7TB6HNGg72axo7xs4aBssHyW15udR
	UG1FgU1MAEZGSNXLeetc1rNjxWk6G/kXLSmjILYHRUVCa9SlpKSWcm589K1MzgIoH7hdTvNp9BH
	eHVygfOxqGnM2ZDBJwDJV7etThmdOpBWPpHO/306d7Nqj5l7JxztnDoxMdtvENUZ61wag7ZN/de
	e4O9TO/UFoev7Tp0xuAkZCJSlaKkUFhdSSsN8+AEOSc7bWgxYbruCWkU7rD6Lu7Acn2Oun2lnAR
	BlSQ+Xa51AiGcGLo3fIBOzIh/uzRV6aFqY61Mjpg8QBixdx/fiacwEItiwdwbgJJ5uyQSl6muEh
	YOMHEpifVhdcdS7JXp18l2afmOXMroX7JBCrmvuUpSibxD0J7
X-Received: by 2002:a05:7301:2a0d:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-389ccb165b0mr3500748eec.11.1796901360005;
        Thu, 10 Dec 2026 03:16:00 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm17449177eec.25.2026.12.10.03.15.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:15:59 -0800 (PST)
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
Date: Thu, 10 Dec 2026 08:15:41 -0300
Message-ID: <20261210111542.31781-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130011623.3475209-6-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-6-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_031601_110353_E23B2A9B 
X-CRM114-Status: GOOD (  12.12  )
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

As I said in my reply to Krzysztof, I've prepared a v4 of the
binding without the D1 fallback. This compatible is already what it
needs, so please don't add the fallback I asked for earlier. The
three clocks are fine as they are.

I checked the A7Z and A7S DTBs against the revised USB PHY binding,
on top of Enzo's A733 tree and your 5/9, and both pass dtbs_check.
This was a host check only.

The bus clock part of the binding follows your 1/9 and is
unchanged, so I've kept your Co-developed-by and Signed-off-by.

Separately, dtc warns about the four EHCI/OHCI nodes when building
the DTBs:

> +			interrupts = <GIC_SPI 157 IRQ_TYPE_LEVEL_HIGH 0>;

    Warning (interrupts_property): size is (16), expected multiple of 12

They have four interrupt cells, while the GIC has
#interrupt-cells = <3>. Could you check them?

Thanks,
Vinicius

