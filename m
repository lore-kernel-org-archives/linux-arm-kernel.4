Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5674B6072C64
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R4pq8AyJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ek0CQc8E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aAHlGH+k+4YJK0qEziWe3WoRgeqHa/IwDz84EHiGYb0=; b=R4pq8AyJVt69r/
	mOD/gerXDTt2AW+WnBBs51je+yCZoVtR36dbT4N2gSDpOKe3P5AowBwjykRXyuflCila7y+SizH2J
	LWi/36AvK680zoT1mqilaMbI5IxKsRQJvI2XK5JpTEO3E3y6jilV/eZJ57q0lAFdjaBl0oYtxbSjr
	SKp6QERgty9FMz0GLZEHHOaIGkp+wedWLhoK3OjDKZHvM6uybaVyU4/X7cxNIKoFjPE23cUCC1WRm
	uxbVZtAjRKjabLtpTvtq4yHFIK/ih82BbhD4k5xK+TtqUDF+PBaRFi8omcCyz5iQrF2saZEs6R4+v
	Ll0Ykz93OvbmUQ9odZuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8I3-0000000F2sm-1ahl;
	Thu, 03 Dec 2026 15:00:07 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8I1-0000000F2qS-2Iln
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:00:06 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso12100441eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 07:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310004; x=1796914804; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aAHlGH+k+4YJK0qEziWe3WoRgeqHa/IwDz84EHiGYb0=;
        b=Ek0CQc8E2qds5u0LhQbQH+eVayZzEY59BYNZ74Cr3N+iyzOGZMp6p9Uvzc38wzR0T4
         FNfbin01UzdID/r68Lf58u/Kx1WA+v1PxxB3wBjnwz6Y6M0fQc7HOO5D9bys8lt9eZWS
         lXidpRA2MSa8JWbZVmOFgPkjSFw/u92aXf3oMJPFCowqVY4dKzL5j2rJ1IO/lInUBKBh
         Q0bbefTpe7AYhUSn2HS3AwFB6c0FrjBNoRUSXMihM4XfCeD0yQ9xinasBfklUIk9Am10
         74aPyD/+nzL+pZy0PmCcom3x4ja4xaN30+fUFgG4YnD4mROupFXnBCCJdz5+c7JeUtHS
         Ng6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310004; x=1796914804;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aAHlGH+k+4YJK0qEziWe3WoRgeqHa/IwDz84EHiGYb0=;
        b=Th28tJi7wD+/TayWQ4IMZRUTiJJx0KTft4zaCsO6VT9M0uqFXhnlNZfrOUrIpnsaIw
         BZk91WXF2N5yMkf067OV6yZ3vHSn+nKDK/9+ElVD4eW9KzmdK5hV10J1NEDoJgYqu+i0
         su7n0jSRKr0iytgUIwLEPqEkUsBTSe/li3jJPNv+FPUmTAt4/oy/g9RJSzILxZqcbWmV
         jzwJJueaTG2PA8fkKGmormjD+BZjUCIX9nPFPXtsVLNBeNyOqf6+JQY/fOybZVhvMAWh
         wdXGGKrNdGh9ZEdMOCfQB9t2gHYM3dLK760jltFMRyPld93wj8tSBMb/92jiytJ2wu62
         8Mrw==
X-Forwarded-Encrypted: i=1; AL+hErHtmfxjFRZkoPVbUGCcFx8WYVMOGAVLAAnBGXUk0RitmGYZukXkfoVSY+shNetiyyArECRfMJYwBaIOnMNSGrrs@lists.infradead.org
X-Gm-Message-State: APuU4Z8WdBcthuuzkO9q+t7Re5qo83JMM2bP3P/X6dzHShTJZHKSvM7y
	6H+ripoKSqRMgyBeR7OT5LCOQlc1e4bROCCdHC3gKdWAigW0nG1fCsvh
X-Gm-Gg: AZFdTZd8eSFA4JMckU0IuAwmMsTiEMOCsKyBfe6NaXXUgcZ7XxU4HJhn8N3Hz5xLKBo
	ySwf0btqhFVSMsrec7uAzFLaf1R7lB88Q6lvJpRjYGUyogto3UfQaGlW48Lu7fjjDNHprRNAT1D
	PXj9vH0ucf0M9W2Mq6I58Nz1izDOxvb7V3U4kHlko4DjyGOTrcflVYzUPA7CLDZ8mt0r8C5yC0H
	zHsgnnFneqHeV/nnXXvzF14pXL5Ffa5JBxTTynSkhLox2+wC9jjBzowvDU15W94hm2jszY5hJaI
	rwmMRtCM2ZaO0Cwd4axJ52rCcxrjmb0+pEbGtgrflXh1vU1FY+LtcN2q3o+v1w3ZaMBQ04MOIgO
	akNb/Lq85/lWGEWpDSJrdOwkpAZMB60FgQYDpD+AJ1J1yGhC+ZleCKL8CdORdViq80ESIBuVERm
	aUPk+OMMYsFj8BTQPSpvYz+Efeb/r9ruHV2j0d2f4cvzGjWBeXzXuCXGstOuVPJnng97Yin8Y25
	DlAjxIJasHzG/hd30fO65nNrXmMYXrLo6P0dII5gGSyGu5HkpPRvVhF4w+uEnJQYbFV3w+B36uh
	w4XF4W6ICUebCEQRUNvKFpUDYDWDncBiV8bfeUGCqHptptMrJDV/MuUU4jZy7VNcE8YS865lsrC
	d
X-Received: by 2002:a05:7301:4710:b0:378:314:4042 with SMTP id 5a478bee46e88-385702587c5mr38737520eec.14.1796310003692;
        Thu, 03 Dec 2026 07:00:03 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm145568812eec.21.2026.12.03.07.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:00:03 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Simon Glass <sjg@chromium.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 0/6] Add support for the Rockchip RV1106 and RV1103
Date: Thu,  3 Dec 2026 14:59:54 +0000
Message-ID: <20261203145959.700574-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260729133609.3465563-1-sjg@chromium.org>
References: <20260729133609.3465563-1-sjg@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_070005_590600_5ADAA71D 
X-CRM114-Status: GOOD (  13.08  )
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

Hi Simon,

Heiko took the clock patches from this series in August, and your
RV1106 pinctrl series is in too, but I couldn't find a v4 of the rest
(the GRF compatibles, the dtsi and the Mini B) or a reply to Jonas's
review of patch 4. Are you planning a v4?

I'd like to help get it in. I have a Luckfox Pico Plus (RV1103: the
Mini B's SoC and SPI NAND, plus Ethernet) running mainline 7.3.7, with
U-Boot from your U-Boot series, booting from the NAND. Its device tree
started from Ondrej Jirman's, so I can't offer a Tested-by for your
dtsi yet; booting the board on v3 is my next step.

One thing we hit that applies to your dtsi as well: the timer node
lists only PPIs 13 and 14. Without the virtual timer, a 32-bit kernel
not in hyp mode takes the physical counter (CNTPCT) for its
clocksource, while the vDSO reads the virtual one (CNTVCT), and the
boot firmware here leaves CNTVOFF nonzero: on our board user space's
clock ran about 146 s from the kernel's. Listing PPIs 11 and 10 as well,
as the other Cortex-A7 Rockchip SoCs do, fixed it.

If you don't have time for a v4, would you mind if I carried the
remaining patches on, keeping your authorship, with Jonas's review and
the timer addressed? Either way I'm happy to test and review.

Thanks,
Weihong

