Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6461A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BILqybu8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osH50Jst
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KegdKGt+9wdD3nEbbBZeD64hNzrg01+Z5t6rcPrZnsw=; b=BILqybu8NjbCVS
	zg6P8gsGyQ9hN27CIuKw9iLQN523rrfc6JcB2Fs/KSEarObTKnttbpQtjFceuZidgFxKDdVq3pxdz
	R3EL0ApHIWK0a4M9mdMBXp6WM3S2yGR1Bo4UPExUkIJdUg6rSF1APbCewNvNC7TFG2TZ+JD96Ccbb
	brPYSL2FSGZZpTRJocKQY7+mJGJQRBuPicegrep5970HEUQvtGzFD1zyqqjkbYFK6x2R2+ef7ewOr
	bvSH4H/JYEkrzcv8pMdOn2m4SnOfkonph8dBdCDsKAjGDtO8yaFvtR9Fe/MtCWpdnkStw47LkURVX
	eB2wWVnnDgj20rWvvyrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa50-000000063oH-1RVR;
	Mon, 07 Dec 2026 14:52:38 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa4y-000000063nq-1A5u
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 14:52:37 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso1912474f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 06:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796655154; x=1797259954; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KegdKGt+9wdD3nEbbBZeD64hNzrg01+Z5t6rcPrZnsw=;
        b=osH50JstnMfUIKeDwoJ3NXwEZkYJ++lse9xSUAjx+K+kNfAUlzg8rPdm9cEOAvaoaC
         CXv/gWK3lerDsVflR6f3axJzPMWSAcpeH2K3JxZXImjPQddRfhO4b8Kf3st9vhE7iVC7
         dUVFalrwF1SinNGAa3Hf6qsl8Xvh8kA8RA5k8GlZm5gdXc60qFWXbRvrrgS9XvhV2pp7
         EG473WEISHNgV56R+yriPzXXQSE2/vsX3NGvEalZ7XyU2CQnQ9vpc1MdupMsQkGp1M6+
         HbnhyAbcBhVhFOh/p9OqV1vtsF9iP2IOG2SyK9dwRimv0cqqbjdPw9NqnsF7RqyznWhu
         W3vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655154; x=1797259954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KegdKGt+9wdD3nEbbBZeD64hNzrg01+Z5t6rcPrZnsw=;
        b=ks2Yv6kPTP+dxULouhGFOwv1gOYBQy5r9a12x+ddqm48T7j9NXdlQ+5p40+7fMuO3e
         4uVjH6hq7xzgDFC4T7+99WRhc6d9t+w4BkPwyaFdxVGACsu3KqJzd1tpDY1yyck99xM+
         inoZI6c4oV1fetsvXqKuce6fKlsXjGyJfBOtMLxiGIvSQjt12YWnIMEBL5sLgNX17L9H
         H5UcOYcziZm9jxwU8KhCh/HlfZkZa4dbE3wTe18EaAdGl3oxsY+qil3+tcVDEqh4lgKw
         rJtFu62juNwxQeX/QMB41H92bbriKmY90dUu6xHCcHd99A1uX48j/lWk9VNbrvtTYJqa
         ewzQ==
X-Forwarded-Encrypted: i=1; AL+hErHQZ/XwXgItCZuRH4f9rMzzK/PFhuo4bNZGkCP3poM07pSvQ+Dmp128vsKN2PkykU5fqdZD5GN2P6F6ARg7Y/nH@lists.infradead.org
X-Gm-Message-State: APuU4Z88ektp7GfMBDrTp4fpZ+M7gSL0WhTD/e+JNomUnJgnKO5/TcxZ
	GL4GHn5biIML25uVg01Yn5gAVLoHaKlTaFbyEvNz0QzMOWIQO2Jq+cFAHbwUpHBt
X-Gm-Gg: AZFdTZfe9KOz+hvD9gSZJ4eu1QKldfaQxWEzPWmMI0OqmHinMJgOOAz/me83FMnXxVN
	Sd1oTxwCZlRCsxQ4RJzP9cTwSVH4x3uzW+zN1HoG/dzBAx6UnNYNWu6xKyKfKedVW7D3xuKlZc1
	ZSUAVwg/uK4oMeO8p7LUtVrXI0M5yYj0YQzgA/wDWvi5fekwWBbdGbRcf+zpbrzSuDxHDNbl10K
	gEvd9HtvIrQOd04lMrUqbQ0OZKq1CGI4Xxf2rwHY9lFLWYipry2hbYrM4UaboYQdiiPZxpDLSvt
	8zMvFC2Gm9c5GtWrVU02lJmur3lFDuJEnLSImnA4ChkMyP9lpwaGVr0ARvpJlSr/UTc/YmznpnR
	BuwdjS5TluuKO1qC4fEFelUbDLO0eEeXagn1Gb4R9Bz5rHyruf0PO84MPr6DIBrpRrB6tDUp0IV
	/p0i2QaU7Va5ivx4Dp7udwCSiCRNFe/r9JMKiROZywtZg8Lld/NF4DiHEyKtO+XpW9Uy67papI2
	JGc2POXWz/1YH7nKPtP1Na1Eho8/8GMVFBUnWLZOQRjc6QVehyfQ7X2XFcSZH2WKJZSpNdBBSDV
	RBUoOMKb43av/o3ilL9EUPbtOhQzJoc8414hzsbSzxgCT/Mxmx3cs6xB8jttGlcVbvluhrywipy
	CuKhRqv0RmyAAacGGmyE8lWmNhrR0rUrpALQ=
X-Received: by 2002:a05:600c:3104:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bbeb8c8fcamr232176005e9.12.1796655153823;
        Mon, 07 Dec 2026 06:52:33 -0800 (PST)
Received: from zkzkzk-uk ([2a02:c207:3013:3986::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm24220424f8f.15.2026.12.07.06.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:52:33 -0800 (PST)
From: Denis Pisarev <pisarevden@gmail.com>
To: arnd@kernel.org,
	lee@kernel.org,
	mfd@lists.linux.dev
Cc: arnd@arndb.de,
	brgl@kernel.org,
	linusw@kernel.org,
	broonie@kernel.org,
	lgirdwood@gmail.com,
	alexandre.belloni@bootlin.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	Denis Pisarev <pisarevden@gmail.com>
Subject: Re: [PATCH 10/14] mfd: remove unused rc5t583 driver
Date: Mon,  7 Dec 2026 15:51:28 +0100
Message-ID: <20261207145128.19039-1-pisarevden@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20260909132153.1596191-11-arnd@kernel.org>
References: <20260909132153.1596191-11-arnd@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_065236_334192_D1195C2F 
X-CRM114-Status: GOOD (  12.17  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Sep 09, 2026 at 03:21:47PM +0200, Arnd Bergmann wrote:
> Ricoh RC5T583 support was added in 2012, but no upstream code ever
> defined the corresponding platform_data, and there is no devicetree
> support, so this is all dead code.

I tried to disprove this and could not. On mfd/for-mfd-next the probe
still returns -EINVAL without platform data, and nothing in the tree
instantiates the device. The NVIDIA Tegra vendor kernels carry a copy
of this driver, but the board I found using this PMIC (Cardhu PM299)
registers a separate downstream "ricoh583" driver, so I found no user
there either.

One bookkeeping note on soc/board-remove-7.3 (1982025236bc): Bartosz's
cover-letter ack ("For GPIO:") is on no commit of the branch, including
the four patches of this series that remove a GPIO driver (rdc321x,
adp5520, rc5t583, wm8350). His reply predates the fold of
gpio-rc5t583.c into this patch and quotes a diffstat without it.

Build-tested on for-mfd-next (93360adf2793) with ARM tegra_defconfig
plus the four RC5T583 symbols enabled, then again after the patch: no
warnings in either build, and the rc5t583 objects are clean under W=1.

Reviewed-by: Denis Pisarev <pisarevden@gmail.com>

Thanks,
Denis

