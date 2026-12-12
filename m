Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D0D8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 03:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ENrZQrkP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iubfbv4U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:References:In-Reply-To
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vAMlpvjAzI5y4SzuMoGxMFcYc9lsIEuMXxrxVaxaeeE=; b=ENrZQrkPiNssU244bTD75iHYyK
	W4CA+rKlrTGJ5Q2SBEIjqA5/lRM4dY5uZOVIzgbFDXkShWO6pvlv8W377gY2+rO5e/lSsVzAkPWul
	HEQSPC2WIHescTjctN0y1//SFcyH/BKtJInbEoasMfXeGaZE7NmB/i+G2EJRj7E+++fzEm3NxxNvC
	HIdEBJZTZlJZ4m95LNJZkLFKQFz6mOgW5C+CDkVx116nklylywAdIM1wu9wdd7sEjVFqNbMFAlfGh
	OLLrn1w7EgQ4ts3TT8IRbnQB1eOWOJVndnwtFFgr3HdD6JUHtvqGz2chaWcNNdV2x7CpWP7dQzTk/
	Kd0rP8kQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcE9u-00000002Qke-0TD3;
	Sat, 12 Dec 2026 03:52:30 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcE9r-00000002QkI-1N5b
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 03:52:28 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-1a3c08d6928so1926980c88.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 19:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047546; x=1797652346; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vAMlpvjAzI5y4SzuMoGxMFcYc9lsIEuMXxrxVaxaeeE=;
        b=iubfbv4U8jZUjcmD3uodIk3hPQhNtIfiDOyZNeZAB21x/8f5ImzOYDITni1i0uOba5
         +cJDKPN8EaUFuS9Yz/fIHm4P/pEvg5B7ljG2FFga6t1TMhr8eLpI8Ea5P06roly478Qq
         ksRbL95y4jSVm5SWdRJtDXyKuHmXWrAM1dEECQXgqJ8HfHXhv85mLo92rCjGMIcCCyV+
         pFESUsVKcmtOFA3NQLk/YZZchAtBEaVwLQn9opJhZEPvFYnTE86GAhLoh61XADyHPRFd
         H3o8XzvsURDd7+feJ+oXERPv9T8VZMJrbkB6CFKdcult20nRJT9L4QA0wOxpr7HlXdQ+
         NMNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047546; x=1797652346;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vAMlpvjAzI5y4SzuMoGxMFcYc9lsIEuMXxrxVaxaeeE=;
        b=WyoCuvEbxYzDzjw0uh5wl4sUMnCkWKG156jpjjAgUlwzWbs44hAod0YQ+EvIoyhsBi
         M+C+/qgbBio0L7gcQuDYIvXY59QrIHO4Ow3pHoTsvA7NwCleh82s7fRSuXBVBIf66JxG
         STs3RKirGSL3/LbzQ7+OVSHk+LXzi1/1vz6snEsDTozod9EaIiw+86R4m4vbIUxe6lpT
         m+r3rRgOn7cf07wmoNagGVNO0eToMV28Hp1RlBssH3w4QABMsPei5ETdfvQTwTD/wJ49
         QVbazbPHCeM/Bc1Lb4o8XuNiQnvGU99fV4cVCRQiyJiS5/AaXNHeisU2rRrjA/94RESG
         94kQ==
X-Forwarded-Encrypted: i=1; AL+hErHnG9K2ya9BqT+rbP29QguVtcPb5/07lZUWqmRJKUKLm+fUZZqIz37tepe45Oylmsbk1oiz3D3RtDvHhKQVoctT@lists.infradead.org
X-Gm-Message-State: AB4q+uG5yPdtqr3rFv3vIIdZPaALIv253vXuFeNfPmMvZTYFCSGMn+QU
	NxNXegrCBG9HnQ0lVNwzKLc01TL0Dw6IP0x5fAV+T9lsJAH7ydzZCAbd
X-Gm-Gg: AZFdTZdIinqhM1mGN2cI1lAvTVGUYO353eTY5z37SEOAQDSBov0GBA4E8HoO3gopBhh
	Q9a1DdXAFLgo+7yerqgIJw15xamD3Q/woiIJF2H4VzlvaSHPABSFOQJiSNO6/ePmtKGtC7A1M82
	WDTqmOSUYh+k0yBsYP8ozYq2ppmJNluJ9tBotxPDfIt7A4n53E9VfVTIh+vGNnDYiq5o2I1dUNS
	RueQmurbM7NAhu8YQ2MW4sB7w27ZeLW9QJf2z0eFisptB+8G/jTdEviyjo9zl41NLp7wRvj9Qio
	Rr0AE04oJV7RiSwWhrXUFpTTZNhYOjbVHHxKPtpkl1R86qHTrcJfhvsHBomvh/SmYlqM3DaDlz3
	aOXxhUZBEBcPOFL85gNyEqrcjvvT1v8jTNGDGor+G1T6uDhlSISJ4D8l2Rg7mQ1rVlP1a+cWzAJ
	Dxw5ArKVEp5fq4PnTf5RNdEpl7IE218r9spHqS3xRjOMHX4JczD8eKDr6WztMoaKww3sQ7I/hFG
	OQqGW3jG8GCbjlDN5/+ksYydhW1QngLE1jV2PEtbWazRG3y2cOWzfgzsbMM7YObqtU2+TsGjjwa
	aFrrgoFGqUEo9QegcQ5R9m1k+RID4A==
X-Received: by 2002:a05:7300:fd08:b0:387:cb1:2214 with SMTP id 5a478bee46e88-389f63d5f1bmr919239eec.22.1797047546087;
        Fri, 11 Dec 2026 19:52:26 -0800 (PST)
Received: from [127.0.1.1] ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d763csm2884752eec.16.2026.12.11.19.52.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:52:25 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, Henrik Grimler <henrik@grimler.se>
Cc: Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Chanwoo Choi <cw00.choi@samsung.com>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, linux-samsung-soc@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] clk: samsung: exynos5420: add VPLL rates for 650, 700
 and 750 MHz
In-Reply-To: <58e3580d-4488-4d13-80c6-27189e26991c@kernel.org>
References: <20261106054210.2893230-3-nirvanah@nirvanahyj.com>
 <gab995302678.0.1795335886363@nirvanahyj.com>
 <20261201094226.GA817@localhost>
 <20261205134340.2439865-1-nirvanah@nirvanahyj.com>
 <58e3580d-4488-4d13-80c6-27189e26991c@kernel.org>
Date: Sat, 12 Dec 2026 12:52:21 +0900
Message-ID: <179704754189.4044815.13552620731285194815@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_195227_420052_E6C1CDC4 
X-CRM114-Status: GOOD (  10.21  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 05/12/2026 15:10, Krzysztof Kozlowski wrote:
> I have no clue and I also assume there were different bins, I think,
> which could explain missing some frequencies. This should be compared
> also with vendor kernel for Odroid XU3 and XU4. And with older designs
> as well, because this is Exynos5420 as well and vendor kernel clearly
> limits MPLL at 600 MHz (e.g. arch/arm/mach-exynos/clock-exynos5420.c
> from Galaxy SM T800 vendor dump)

Thanks, I compared them. None of the vendor kernels I checked has a
VPLL rate above 600 MHz:

  - ARTIK linux-artik 3.10:          VPLL max 600, GPU max 543
  - Hardkernel odroidxu3-3.10.y:     VPLL max 600, GPU max 600
  - Hardkernel odroidxu4-4.14.y,
    odroid-5.4.y, odroidxu4-6.1.y:   VPLL max 600, GPU max 600
  - SM-T800 3.4 (clock-exynos5420.c): VPLL max 600, GPU max 533

In the SM-T800 file the 600 MHz limit is on the VPLL table (the MPLL
table has only 532 MHz), and the G3D clock comes from VPLL. The
G3D ASV voltage tables there also stop at 533/543 MHz.

So there is no vendor or documentation basis for 650/700/750 MHz on
VPLL, only measurements from my board. I am withdrawing patch 2/4 and
will not send a v2. Thanks to you and Henrik for the review.

Best regards,
YJ

