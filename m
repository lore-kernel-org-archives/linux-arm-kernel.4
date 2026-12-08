Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE4F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 13:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kada6SmV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADpfp6LA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UZ5x2jklMxCqpowp8cUMo+e5y+5QrNdwu111aPXE3ho=; b=Kada6SmVPqu3Ve
	H/jPK2MzcpKH6nxt4fXhn/JQNii2hbnb6L9zk7fyTpuYb/V7OtXUeEjvJJKR9nDPGaoREXemcGtH5
	6tm5zpruNP9Jt+ZAHzze9J9vpU/BFF7PbCKYrfysWKkoPkA1Q2S5nWKZv8IefTTW6CucNjHbR2etI
	zUQMHD11DpPpOIcBh4UV6H/xejaqz6rgugQ0GNJ16bp/LbL0HuySAn0mZ5KvCTPsrpBTlA2fVGDvp
	QB/b8diffzNwbs05bsQe8dXsg9pcpWeIVL8p7vQGaTVIEArGSAvklSsrbKSCO96kIQWqEGet79Pxu
	JSRUoYtAugskFwd/m0fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavHI-0000000957q-1hEd;
	Tue, 08 Dec 2026 13:30:44 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavHF-0000000955N-1XeP
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 13:30:42 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso29128735e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 05:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796736636; x=1797341436; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UZ5x2jklMxCqpowp8cUMo+e5y+5QrNdwu111aPXE3ho=;
        b=ADpfp6LAZFwhpEWF7RJbJEfPlPSWMOGjTrX/1i4SoX/E/wy8GDMuZD0MG84em1G1Bt
         nKwH9+z/hW8ytCZPDCoHOmVE4FyeMLz95OzhiVIydVyoExGUD91LeplKW0AN1DBlS+gv
         d1g/2/pLoPpbPnLP4V4RwgI9VC6eAq3OQLenzlYEGolBytXMhZTw6Yovrt3/EUFJ7nsx
         DySRp87drMETh41IL13r+aIi3KtDjLGbA14+0ChaSK0XqLo+cIka81bb+4jWZa5CkF05
         FSIJmQcU16EJCuFIAlIGD3hP/vhpbsbA6VCkYqRHnkMYQ/XIJhkOn6XjfkGt5GbOm7YI
         Bpnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736636; x=1797341436;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UZ5x2jklMxCqpowp8cUMo+e5y+5QrNdwu111aPXE3ho=;
        b=RTliHOWxDPLx/4LtuxEOT0haxP57W7lQddI5KE4WHSAU5oJl5dOrArfvXAHaAeYMF+
         0iEdc31lPXsQEW8+6hn/JANq80fFKn527FxdfZGxfTrXi2TEyCi5PSm1qBc3+meE4Vso
         WS7kWIGLLsakAoZ7Ai9fpUUnC0PbowLgvIwZI+ayfjp12GM+nIh3kc/JSRtiFXMEIym+
         EQhru9SbogMVCKBaW9bAjqBp8XZgg9JizXaDLqAziEGHwFuc3I70cXHLI2V6LlDcFd1x
         TNXgNK/O+AoJO8+h3nbo/k7vxcPRigb9GD1xD0s1rLWYeEiGfZ4uO92SfVNMFw9gywJg
         qnVQ==
X-Forwarded-Encrypted: i=1; AL+hErGiw41pornzPp441FLvIhjwcGHLaatrapV6OiKSTcpRMRu3RdonmAgdlk7KV/58yjM3w1LGDjiuKBqXn/rDWxB/@lists.infradead.org
X-Gm-Message-State: APuU4Z8Ijy1+UF+T6NxuehA4vJyrOO+kYiI025iTuPWzz1qftGLjBA0Z
	oomBRya5fGR3glulrOlaoPLp3bFEr8Wu+pctglhKmmfYTRysJj90O8Pv
X-Gm-Gg: AZFdTZdMyqYuK/mK/ob+IHROB/+sYdrKMcYIMAT9dhKv9ucy31dPawu0V/m95SRS7dT
	9kvtMaFxTIoA1fgC6O0+zNh+XyUXuW/DycS1R5uQLn1jgAl4sPg+wwgo/0Q1IUYRAuz15JymLa3
	RH7ySQkFZQtgEPpBKDXjEzTqifCI3b++pfEGWfbrZCxPj+f6CNqZms0Lx4OrrFnnvU1pkFtb4cb
	FaazGoffwbLDqAnovmeCajUAVaEkhGqSOpPFBTi1hhseNbJfBpRgYk8Qz2ox7ai6dMW2iFZwt1A
	CNxDLeBSpT+WxWngRjxQZQ7P2A13m2mACQ+P7w8/uD12rhN3dQOJ1tXDdGG4Cfj0Ohe807B9VIF
	RhR+iKQpQdAwhFZenw21As61Ip/0VuEvQ7TCLEJAVhM52HKiP/nLEg3XJTtN7/FMvvI1++IL2gx
	0LECUKNp+m+J/MJ/HQ82Co34gfBH5ZOYB8yWPnrCmPRrViWNlkHmk9SEDtlDPN0gWHrAU86r+a9
	NcDkF3Fkyzr2s9FORRM6IMyXV3HDixnETUq7u4pf5Z9sUcTnHCsa9oh101RhOLT+iPZGIEq5HNm
	8n1ruyKTfuDfkLP00NhK9V1aZhFQYiKRWwal9qC1qrmiLTlST6z9uMXO50JlJfgAsY3nmpt4
X-Received: by 2002:a05:600c:34cc:b0:4bc:8dd:dafc with SMTP id 5b1f17b1804b1-4bc08dddc4fmr36808795e9.25.1796736636206;
        Tue, 08 Dec 2026 05:30:36 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf5325sm48626485e9.1.2026.12.08.05.30.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:30:35 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	Simon Glass <sjg@chromium.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jonas Karlman <jonas@kwiboo.se>,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 0/6] Add support for the Rockchip RV1106 and RV1103
Date: Tue,  8 Dec 2026 14:30:33 +0100
Message-ID: <20261208133033.2212023-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203145959.700574-1-weihong.guan@gmail.com>
References: <20260729133609.3465563-1-sjg@chromium.org> <20261203145959.700574-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_053041_419878_5511C4A6 
X-CRM114-Status: GOOD (  14.28  )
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

Hi Weihong,

On Thu, Dec 3, 2026 at 14:59, Weihong Guan wrote:
> If you don't have time for a v4, would you mind if I carried the
> remaining patches on, keeping your authorship, with Jonas's review and
> the timer addressed? Either way I'm happy to test and review.

I'd be glad to see a v4, from you or from Simon.

I have a Luckfox Pico Mini B on my bench. It runs this series on 7.3,
with U-Boot from Simon's U-Boot series, booting from the SPI NAND. I
also use it as a Pico Mini A: with the SPI NAND erased, it boots from
the microSD card.

I can test your v4 on the Mini B, from the SPI NAND and from the
microSD card, and give my Tested-by. I'll check the timer issue on my
board too.

The Pico Mini A only differs from the B by the SPI NAND. I have its
binding and devicetree ready, and I'll send them on top of your v4.

