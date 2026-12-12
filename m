Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCBBC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 23:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V2nvJCEZ;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=fkH1J/gH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Bd03oK8xDuF0iHW+VJBAN3P6TJ1XPV9ZgBjWVrKMi4w=; b=V2nvJCEZe90J/2
	uzqjnbMUxqhw+Kdti2gzusezukm7GcbyHXEF0ZzborYXjcXEHqping027vno3lc0N5esFImdX+oMi
	+4lEqMtgNM+Gv9VEJNuBoT5Xe6kemiUu2aPBgs/GQV+Q99Zc01MGOZCCNGsHRCBWQtMCKL1dHVaeR
	SblepNpERFT8D3TdHs8aPFamDce0GRh4HSgGhEEm//2Fg0SKJJaXmC0HFVKSUXE4zZ9Y7iqknTalA
	F4mZOZIpnkK89h81VZMUCbSbHscIpxpJgYnCkC2KyF3ureouNeBvzePNThxJtSGpXXg60lm5bjFGz
	W9X9i7N5Bj3FSeqYZcjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcWS9-00000003k03-03Oj;
	Sat, 12 Dec 2026 23:24:33 +0000
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcWS6-00000003jzB-2Gg1
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 23:24:31 +0000
Received: by mail-yw1-x1134.google.com with SMTP id 00721157ae682-8b4c2da74c0so15308397b3.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 15:24:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797117869; cv=none;
        d=google.com; s=arc-20260327;
        b=KWIbXp3WaMvQMavs2pdyFDwMgBEVN1bSkJ9YCZwkeiemMiLhchosIFhfLqAus1kD0T
         16Cm6oEd37DYbpn2xspctvKdDoUsPNG48dANH/VZzLmJ94dQAfiQG5R6F/4PmZugJspv
         R/Ov8+BNj7loFMjzf0nreLlOYKQOkYQbpJMBow+/X5TgQjmGRqLHxg0U14mkGT2oyvTw
         1nphiSPM0B816ej0g02WvtG/VNVcwak/eXqvMnRzuLVGhsQDpyd1x9+yG8dt7YUmtXhu
         Lh8Sn6IQyCgQrNp5HNZPei8zTXj0OY969sFg0rvE4rSPGL4w9oyx3ycNjf2jD5lFJr85
         wmfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Bd03oK8xDuF0iHW+VJBAN3P6TJ1XPV9ZgBjWVrKMi4w=;
        fh=jgOa8jMyJFGuA4912XKMluF2InPmqVe/YImMwkDVMnU=;
        b=RZCXHJXfYW/fttv+Yu1OdVf3SF91iIf3135H0NJ+v5aJIbch2XIGtF9qOkYHR97GQg
         IblWCbLDAecq4ezOAyP/DhHgcVe36A9I6Wxae5Z9nYefDep6gkiyc5LzxNnCRol9jJpB
         kON5DADzOrNqTqDER/3Y4zHf3uaRSFSiX2b99I2y+2ii+9X37mjApkmhKsQgwkhT4KLD
         CDbSCiowQ4WN+TBHwPNOt8BG7oHmgEc1yFm8E/2vUCqxYRqIFccqVFu+lR0BXoyYNFMK
         io1I9cMd5NC67P18Pz4K7WQyvL+XxMAGMRo2nJHTi//OsYoiG2K5Cg4orfC2zmIFumr3
         wO/g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797117869; x=1797722669; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bd03oK8xDuF0iHW+VJBAN3P6TJ1XPV9ZgBjWVrKMi4w=;
        b=fkH1J/gHUYShwFabSNQwi3+OoMoi5CDXHE7q5M3gNU4VwQzvMnwUOKuvIfn8+vL0mp
         onBxQ3W2M/O35d6wC9qfwXqJN2cXzjCW9BDuRQhyxe1tSgHBbb3ksdYOgID08bF6yK9u
         XOOyza2yw1vUPI1GF3AMxjC/SAKfA6ko6YydcgiME7of8U7B77ShxpgYrh1J6essW63X
         vNjSsc/mboG2cXjbWdzk9MnWUGRTdW3Ot/+J2Xxxx6XOcBCTTq42scVhzQI4ViIxFvLn
         8AzUPqzly7UL8yWu8e4CYbvowRxKlqBNB7iHirKcO7Ob5/Sag4I7uCb2/JYiWRjY4MUD
         NSzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117869; x=1797722669;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bd03oK8xDuF0iHW+VJBAN3P6TJ1XPV9ZgBjWVrKMi4w=;
        b=HjelV0Na3i7qdJOf0zSrTGSo/PvtkJZNLH7nyZSvlf24tN/PsoPM7D2KRxx/cJ4TuT
         +4PG3cQA0Z875B4F+2s1CQ8jxMipUFZCqlREm030IOL07McFMTcKw8dAA4rlXeW+Wf3Y
         dWFWUQE9Ks/OTR8c5ASMJTCRuVtb2eF33BesvW16aZaWRtLZaXSHNoXDHkAbx96xV4xK
         TY60AeTrYYoK2Jwvi0RUBpcPaZAdW7lfuZX3CuDwjVMhn2ZD6R6BxPv0njgKKbT249pZ
         DNaqxzIWE70cWZO8gh3Qoh36AkZjHfwQKIDkhbMnpac9uZLNEMn75W2oEiKsXSQJUJpk
         IlWw==
X-Forwarded-Encrypted: i=1; AL+hErE7kc+jZ6xXy5nBhuGllEtlcW3KRMCGPrXxpnDydL520WbF/mmUxwOEsI1rwIlh/pJRdofmWs56RHP8eoEZ1HYx@lists.infradead.org
X-Gm-Message-State: AB4q+uHg6Ad3/ruDH3RSWePfO7Ynobi56yAW35O33Qu2W07Yuo5XwZoy
	tq2EtMNoI22Aie9y3YCLkTOYQeV9ZTBD6N7/6e5rQJ2Sjt8WZ6aT07WYk8Dk0b/rfaZiRRVGir7
	pYFF615VeSszJAiPjE5VyRDnquMIkHeo=
X-Gm-Gg: AZFdTZcGVHLfY++5g/Kt+TCLTaWVnKTr+tzu37ALCZB9WIRhawT5i/fyAVORj3cTIy0
	+s2j5M/FHC3kjg13aaTaFC4Hs06Z8Iipda33qGjN94kzzYLw09tTF0zPi17CTYdJz5DcSfIe3nz
	mEcuRjocIw0nXUJJexKX7BAx/XpN4OPxvcf7KEGFySzmpEH8sBKRNUvIrFogmRuXmEC+ZQodK9e
	+kBMn2PFiQe22vJ8E19pTDXTXF542d7VCqAbv8ADCK7hI+39uUpEF5Vx3TBafOCXziFHlvGQazn
	RnOsAjqlSovGKCLf2jtN+g8KBC3npUjGN1xjDs+yapqWQTVWGpFAjMsR9VLCT8StgaycBDTsNUF
	fb/Vmd6i0QmRJjW6uZov1NP5931qptn9bfp3HMeUPku49CWoTIaqRmV3T7177Ua/aIfML8w==
X-Received: by 2002:a05:690c:86:b0:8b4:d0ea:ca9d with SMTP id
 00721157ae682-8b77757369emr5032917b3.25.1797117869335; Sat, 12 Dec 2026
 15:24:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130130746.79597-1-hppiscas@163.com>
In-Reply-To: <20261130130746.79597-1-hppiscas@163.com>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 00:24:18 +0100
X-Gm-Features: Aa3M54o4T_nK_XXZVdFKHUPvC7__uEE8sbJOrjs5VoTWCB44qccxH6lRqEEle-s
Message-ID: <CAFBinCDKt5px_Ot+X6VhtcTozmVjQKV4FJhWA7DGPkHmXZxhAQ@mail.gmail.com>
Subject: Re: [PATCH] mmc: meson-mx-sdhc: select REGMAP_MMIO
To: Pengpeng Hou <hppiscas@163.com>
Cc: ulfh@kernel.org, neil.armstrong@linaro.org, khilman@baylibre.com, 
	jbrunet@baylibre.com, linux-mmc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_152430_587885_A8C9EE6C 
X-CRM114-Status: GOOD (  11.28  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 2:08=E2=80=AFPM Pengpeng Hou <hppiscas@163.com> wro=
te:
>
> meson-mx-sdhc-mmc.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but MMC_MESON_MX_SDHC does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
>
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
>
> The issue was found by our static-analysis tool and manually reviewed.
>
> Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogi=
c Meson SDHC host")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>

