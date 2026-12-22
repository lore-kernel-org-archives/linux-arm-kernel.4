Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D2546071B54
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 16:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x99MwTcQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D+1r0eQ4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:References:In-Reply-To:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kLc7VhILmyGzrMUP3ZOQVM8ikfAZsyM1L4PXLzya3f4=; b=x99MwTcQrgIWNyuJYIMQ2t5mlf
	1Ux/XZ8hFSeu4gjwLaBOZs6qIrnGt2hlXZoJjtT7Ls9rpKfz0h4ZFPCOprin3dIg/n+HTO6Tj/7W4
	UQ66tKHTtsm8MAgFWtHcafAkruxIzJsWDYySaSV14MvQJqtEHQIbgWiF+3A7tUjjgTkVfy+tmYrIb
	B/j/UY+VaUi/rd8YQh9Dd3m9Tf4v21H+IKZKY+S3pCANhFE+HXprU85/bZuGrzRTRwH7oWtNeIh8u
	ZboOHfii8HFis36AQDU9QxCVkWCmxmTx4KllhQhBMvuviqXF60CcqKE5G1g9muM2sbsL1Tap9h+Ro
	pm1ZgL1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2RF-0000000B0PI-2u7w;
	Tue, 22 Dec 2026 16:10:09 +0000
Received: from mail-oa2-x09.google.com ([2607:f8b0:4864:30::9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2RB-0000000B0Mc-0yGn
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 16:10:06 +0000
Received: by mail-oa2-x09.google.com with SMTP id 586e51a60fabf-517e8f05332so374328fac.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 08:10:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955804; cv=none;
        d=google.com; s=arc-20260327;
        b=Vp/PxQX2tXBQ+owdB3EOMYJfVP4CNVLeE8MVJeJmadKVoHgvGkrSzko0stdrZ0rAwn
         X/auvz3VcfcP0+5iIdXf6/H2AdaLc1km6fIBYOe0ZaSdTHazX9wsyl39dr3KMZ6FNkgg
         Btmrpg1ra4fr7Vh9TV3ANc7y5s3gZ0XHH3cT3/cHYqdUCPUYBjlhcvErnR/vBGrl0qv1
         iv3SiSxVPAhaEpn+bg0B+Q7S1h5QYPab865qT1JLc5G49VN2Avga95GLNaut5KFKAqKz
         Iua5ndibXXz0rIMMkiKohBzrxBHeSETlDY1+CFyh4tQSypEuDYTQhLB2Fpp80nMXfoor
         cQhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=kLc7VhILmyGzrMUP3ZOQVM8ikfAZsyM1L4PXLzya3f4=;
        fh=XonmGzGNqEPTGVJqi8FN8axhwF6bWeI6mJGk7dWy6/g=;
        b=JiGfNt9NHrmgaVa6QR7+q3moUKJuP7DHCnDZhFDEE/dNKCgrHmxwpuNhQ81u9FpPnR
         zNdvtsAqkSMve+BxBgEOUGempo77pERA0cPzXBvcOmv7beH2Aw1dKi0T/DhzkENTi+mD
         z9ji20+vlHiLBYQnWNszO8IiYsvJaaonNV3cXFa7PV2sYRjbK4STh47NnnLFo96qjavK
         AuwAOCQOVpzRaRQiCO71CqBGviilYlQyLn30OyufUiJNQvk9jnEO0q96dc69dM/Zdkz2
         EvKbKhqlvb2vzmToMpZ71yKivu+HYAoWciODwtgcXrOKPv3AXh+nf/XdXLq2KbDCVVko
         jmvA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955804; x=1798560604; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kLc7VhILmyGzrMUP3ZOQVM8ikfAZsyM1L4PXLzya3f4=;
        b=D+1r0eQ4nWgOHig1yjxqwis5d6kXhnyXsiXs4Fz6aq8/8bibr2FqexvnPRvKfc7mf8
         Q3E7i6LeD5LFUxcycGtB6gBPF3aMCXONKkzQTt+1wiAsvVNthRDvoOB9T/9kTROcYeUg
         F8SVWDJ9WU5/LwYyQQOGicJGmPy0feTOvN5TGs+VkcLgkAMFcFRK/AoOGYJruHxC4Z7J
         uH6y4mVdLlaTD9arcXwW7nMCS+Gkzx45L7zf8jdOcY4aSY5a2VfdqDUJYe1SohSFBDT5
         iuHZErIO9NjmJ/F6aUwU/IorjzgnE54Zof7vBl1ljMKSLgufMQv5pkv9NsgrgPcNo2YC
         rRtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955804; x=1798560604;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kLc7VhILmyGzrMUP3ZOQVM8ikfAZsyM1L4PXLzya3f4=;
        b=V26Zcn4Z0BGK6a4SxHqTNH7whkLi/wT1O5CmUh5eDNI5bAS8P1lVNS6HQKETcisno8
         dYKwqtH6q+xt2rGIo6J33VpmT8yhv68BX2frCCchOiQtU8zZqt4fKjHFMPPhTR8M8W6H
         hxaOGpfsPnL1XNNvmWSEBW7FtQI32EU769IOG6XU940FSFzwnKAkA7Qbqh6e9FiY8MKl
         SOOt/8LE4gPQRyN3xtx2d8WZa0Q7Nh2qw/75aWR6wPZuDvdDgMFqYjSgS5tT38WYGBvy
         bh/8YiIO0dH38KiUav1+05gzX8z8WHFWWtYsSPUn8/uECT8vsB5lBofv2SlZb2SU3VXt
         Euig==
X-Forwarded-Encrypted: i=1; AL+hErFIrv8aQigYzXD4CwhH/cIIvO26Sg4JCGrEMZWXZQqchP/I8ehZU9d1wa8coLeSShFlfLXwFRGdwO45ZlyI2fu5@lists.infradead.org
X-Gm-Message-State: AB4q+uFyAFjYt0XJ31uAMrx6aNDxP5Bsly8cuYQDPd4g5HC6j/rkypN0
	DWuN0DPCIIrnENM5U3FsWz57tWUgi86LyJtZ9aKRM3XgVA4V3eFm556ZtCz4qQ2uRLyqh4+4ylK
	AAScwM2cnHoaJcma7ODf9criFpYwnDK4=
X-Gm-Gg: AZFdTZcUvpNO0QE5739qxl/kwQv4V0sB3heaYGC/uFA67WootmMuy8An53zL6qyUbEx
	gqo4uTDmhYBm2VwcBpFVa/oVZzkNQae+qSPZYBCc3AuA4n2yWRYiRJSdbgH5ywTshVPeuGcoqsm
	sauz1uZwL3e48HrQM/MhoPlu91sNxZrEpxQVds14QLu8gx4B6Q0sloI4oz17mw0jVZVO7aOs6vb
	jVV4SjhDWuV03qfHf/dbOU58+f4CWPfDeWGeciS55hhk9N+UQWKiP85XeIJ47A/4Xe91hpR84e9
	0V/SCWi7Pq0hlRw32Dol61+345U+gx0pS06c+S/6B5Scb2t/BHtDXlYOQV0od8tokKEg7smeicO
	BFOOVsN/+P3S3Rbq1MRKxx8n2MzDhRicqF++A7cxVYaYLQfnTfk2RMglAwg==
X-Received: by 2002:a05:6870:ed8e:b0:42c:49c7:a499 with SMTP id
 586e51a60fabf-51a72b898fbmr2060063fac.3.1797955804059; Tue, 22 Dec 2026
 08:10:04 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:10:03 -0800
In-Reply-To: <20261221-didactic-naughty-bettong-89c3b4@quoll>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com>
 <20261221-phy-samsung-usb2-exynos7420-hsic-v3-2-e13d378aa7ba@gmail.com> <20261221-didactic-naughty-bettong-89c3b4@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:10:03 -0800
X-Gm-Features: Aa3M54omrsXS-3p1Zst219C81yjVQ192cOrsEVyKCWq8UJ1yNsYshIS6m1NuJwA
Message-ID: <CANiBRxdfM7xzq60Z4=WG46vSdSp-_qtGHmRwgoWp0TxasKRbfA@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] phy: samsung-usb2: Add Exynos7420 HSIC support
To: krzk@kernel.org
Cc: robh@kernel.org, s.nawrocki@samsung.com, peter.griffin@linaro.org, 
	conor+dt@kernel.org, krzk+dt@kernel.org, vkoul@kernel.org, 
	devicetree@vger.kernel.org, neil.armstrong@linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org, 
	m.szyprowski@samsung.com, linux-kernel@vger.kernel.org, 
	alim.akhtar@samsung.com, mani@kernel.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_081005_279288_55606AC0 
X-CRM114-Status: UNSURE (   5.95  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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

Hi Krzysztof,

> You are doing here way more than new hardware support.

I bundled three changes to the common driver with the SoC code.
The new power sequence sleeps while signals settle, the additional
clock paths need their own unwind handling, and the internal HSIC
link has no VBUS supply.

I split those changes into separate patches in v4. The locking
change affects the existing PHYs too, so I'm checking their power
paths separately. My held local draft also fixes HOSTOVRCURCTL
ordering relative to PHYSWRSTALL and clock-rate rollback/restore,
but remains on hold because the split doesn't resolve your question
about which clocks belong to the PHY.

Best regards,
Jiang Tianyou

