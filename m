Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7495606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 11:24:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZlOHdVrA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=EBsuVnZn;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nG+jKWua
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=s+Qbu+mLNV99Z6WbC29woLi+9kaKGh01ZvH3DPdwTLM=; b=ZlOHdVrA+QAl9BqDCRJ+OiFtaT
	Aq/dsF38CmbfCmPdYIYe+b5h25a+0QqVg3Vx0gpGgAqOByLB//zgPD4KT6sS5B3hT9SOc5o+q2LP3
	KIyyZLMgtRMIIHkEK9AVZLoa0M00Cy3GoJzL0C2IPYI+Etkyt0/O9DrOkuKzqOklU6Ju8SUQjktfV
	GGsZP+bMfJ4ynSii9aWX8iiZwxAFvlFpXE2juEgX+2lpZZ8UZHUgEfA5XLun4+2UF8okEwHOx2bz/
	augdoOlMI/FtHQslX1Z73SEuPpUoNBEizuicc6Y/m3ad99LF6vWZqdtQevTTYN5WhsKfATP7wZvoH
	6VCrqnkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZROs-000000008u1-3FbX;
	Fri, 04 Dec 2026 11:24:26 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZROr-000000008tR-34fd
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 11:24:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:Subject:Message-ID:
	Date:From:In-Reply-To:References:MIME-Version:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=s+Qbu+mLNV99Z6WbC29woLi+9kaKGh01ZvH3DPdwTLM=; b=EBsuVnZnvo3FgG1zsLcj+StTzZ
	92lZcaDn1UmuBh/znLfVJU7E8iqUVzf+rHz8BF5MiJJGGOVSiK++qln1a/t2KOyv/rD9TDwIlto4E
	pQBqlSYjDWHLUKyC3fPb9QQdaXKRU80H6TQMOK9HLpaQMG9hONWBDBFeZCzKY65kOk8PwG+wG4EjM
	RjV3CibTxYwW7kJnqZWj1YslTeKMDMJV196Zp/GeS19M5NyJz6qYrbUqA1CWRfW1nOpQ6H0gz0rh7
	ltO6tj+Ao+phwHqAHgZL8MbgwtuYEFIrKxEqXhKqkO6HfP9Hdif253/YtCZUKrllif6CUMB4+uSyF
	xeg8K8pA==;
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZROp-0000000EJzg-0Zgq
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 11:24:24 +0000
Received: by mail-pg1-x52d.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so491868a12.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 03:24:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796383460; cv=none;
        d=google.com; s=arc-20260327;
        b=obRIeq6a+8xAs58Up6m8+KxXEfo6riC/tnjhuGF1R+Hpi97NV3soDkzwX7ThZSiQqd
         Yjt+qXWme57w2X+C2dOWyke8HxER5pl3wHZg6TRcd7D3rgV70UdcDUZW60KZZFraHDWZ
         vvJLtKZJxZxsE10/ITGjo2sR/tvw+dsy/gbOK0qaYSvkV1nQ66uhmVy0hAKVuhHP61Dd
         AUiaLjLXb6T0jHzQbcSe0LsYIUeZqg3HyTG9Yq7QUb1tDFklfeeW2UvPovyl/8uDaxXu
         OliW+oCMOrlTtX1Aa6wuo+QWHE/vdP1MvlPHKQq8tCq1aEJl//uYDHJiAHAU+BtzcO2L
         4vCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=s+Qbu+mLNV99Z6WbC29woLi+9kaKGh01ZvH3DPdwTLM=;
        fh=PPpi4UM4JTaUctQ5QXg9UifHWS7riXDma8WkaOZwcAk=;
        b=oLgVDXa32FSg9Vr72bXO/JOo5ZGwDJir7LCRMwIZ450g55PPHjrCQt/NX2ym+Vlccv
         Vuu9co36EfBOnWMUpyl7aR2IADzbcq1FzMgpzsrRXy5q7xY5HscmvridW7UwsLJvcNX8
         r+n35sBwl2+IZIN71AMKSgcNb6lipDb+Q0RpATrLTzQGgglJ0AosKsOOPnkjdguyMdC6
         WFFam8TQVaH2lxVIC6d0cQIYjke34rO2uiK6PGSAwJvbMahT/de5ZrNFnBxBKbbELtYg
         YWfxjWcr4oySzs4+ERER7/4WNOuzEKw+a1UEPFZB4pBXb5ixhQAUT9jKZNjexdO7QoCu
         E26g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796383460; x=1796988260; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s+Qbu+mLNV99Z6WbC29woLi+9kaKGh01ZvH3DPdwTLM=;
        b=nG+jKWua8vw5eJ7T9YY0kFezUt707vTZ4FykxORVbeco30i3zBEYUJZ1SMIHS5euAY
         I13BI73m+G+jD8YVntNR55b0fMcu9uxfoBahDcCWDV/lf8nfJZ4xfpZKb9Ur3Au7pEry
         GxzM3kpteDj3CZi3mleYYs1MaBgLaNHL/CcUy/LbCRJ7FaxLiOuwvEzhQyfhC4DqiK8g
         4r5RLKQJ/puGGoOGPFSBXU9/o0Wb6GSXsesdFZHtl5bnZ416BDpzLNnaBmJyLQ7oHr2M
         1lhETGLe4oE8jx+qy11zf7PG9R+IrpH862LETVRNp6Ej3WRQsN1h/yJtHtEIq5O97xvY
         p6Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383460; x=1796988260;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s+Qbu+mLNV99Z6WbC29woLi+9kaKGh01ZvH3DPdwTLM=;
        b=G/Rss4NA7Bzu1P2dEHRIJuyVBuUX2fhx6pTmepdV0dNsPB7+KwwYVpYYY3fW7TdrW5
         rFiascWbzfNS75TN5pJwtKPFSN4BCz1LlUQaAZ9fldnS8INqPWpUyulQbo8lDxRJa4iP
         2sCCJugvvTSHKlw2BXIqaZg0usu/VFg0NoYS+fOjMlx3/rdOKOhhaElAGDaFTsYRqhzH
         8hvRsUtmLHuQV8r61l2wJ/W15+CwVNl/jLkFgsLJVrNUYFlwUkBrgvf9diaepRm/ueCW
         Mp+uAT69Ut9KE5iLPY+ij1WqTsHQnKA36IEcdJdWGezMDdsFbtmbHjp1Wm04m4M8Jzsh
         1kLg==
X-Forwarded-Encrypted: i=1; AL+hErHaZQtVPaWM393d2kQXH/sfna9nLEgxyVIBAUAU7M6K7XfF0lAKdVng+ycWfdn1PkaUUvv9sd9UVErwE92aknh8@lists.infradead.org
X-Gm-Message-State: APuU4Z8QOax6IvNP9xavWqWGz8T3+bn+8kTyY1RT9zj+wTAQGr3A1Rzc
	5uR898mJz/gulJQiYJJY1h81/ZNnO4F4qBQ/MKETCLcCkmzZrbFJF4N2aJk9nlpYEa++9JSKjNS
	JwXAchLQ3yazDGZt410N10yiRyuBbDxP6+lQ6AnPi/A==
X-Gm-Gg: AZFdTZdn2ZaJEX2pq/FEiWTeOgjOPg2mvzY9ruaGxsS9QE5cWQBFc5As0iFkWNiYtgT
	kjGEB6mRNm4uvp8itsQnh3zSbApXZSdnndJcRT6R0b+EkgUL+w0AOlDiSO8GZHytgyPnBSQdvxv
	uk/wJoHQA0PRl4wodONo2RbBMk2LKqFZk3Be0+9tyMXL4gxlmFYWXq3try5ySsBECQTIoiePHsC
	anEU2yd6XmxXKBX3sPhf2D8U6WjJXqn1MIIpZPJb9ZF3OtYlwBwl0TYG+PlEWoKO23VJV4TeuZx
	fiAj4CIMWS1Ad97N1fWgAEKy40Z5f8rq3WpDNuWU/a3q9KmpZ4Ek36lZ251g9VMyxgx6Dn7eU+X
	MoqRH94mRgBt9c3Pm6pUE5DTgIERtInlEs9A=
X-Received: by 2002:a05:6a21:6450:b0:3e2:7c10:d465 with SMTP id
 adf61e73a8af0-41562d15437mr1343002637.83.1796383460293; Fri, 04 Dec 2026
 03:24:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com> <Vrdt09nZT2iMW5lPBHQhyQ@collabora.com>
In-Reply-To: <Vrdt09nZT2iMW5lPBHQhyQ@collabora.com>
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Fri, 4 Dec 2026 12:24:00 +0100
X-Gm-Features: Aa3M54plhO-uOHiiH5ok6LFHjCH7U9rZNsdaluBcJR5c-cHU6kcX79Mdpe-ri4w
Message-ID: <CAFGrd9qc_oQzbhr+FeUABx4x=rK=9EZ7HFk=yrenH-WujUePsw@mail.gmail.com>
Subject: Re: [PATCH 0/3] Add the MT8196 GPU temperature sensor
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Ulf Hansson <ulfh@kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Moudy Ho <moudy.ho@mediatek.com>, Jerome Brunet <jbrunet@baylibre.com>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_112423_089125_A10672DE 
X-CRM114-Status: GOOD (  22.72  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tuesday, 1 December 2026 14:10:25 CET, Nicolas Frattaroli wrote:
[...]
> > On the test board, the value that the firmware
> > reported stayed within one degree of the average of these sensors.
>
> Is any sensor compensation already done as part of the GPUEB firmware?
> Usually hardware has some factory calibration fused into OTP registers,
> though I don't know whether that's the case specifically for MT8196.

The efuse holds calibration data for the GPU sensors: lvts_thermal.c
documents the GPU bytes, and the ChromeOS LVTS driver reads them. On
the test board, the calibration registers of the GPU LVTS controller
are already set with no Linux LVTS driver loaded, and the value that
the GPUEB reports stays within one degree of the average of the two
GPU sensors, converted with the efuse reference temperature. Which
firmware programs that calibration, and whether the GPUEB applies more
on top, is not documented in what I have.

[...]

> ACK from me for the general approach, as for implementation I haven't
> looked too closely at it but am wondering whether this also means I messed
> up when making the mtk-mfg-pmdomain.c driver a clock provider, instead of
> having a clock provider driver suckling on an auxiliary bus there. Any
> thoughts on whether that should be refactored, i.e. if there's a benefit?

A split would not change the DT: an auxiliary device created with
devm_auxiliary_device_create() shares the node of the gpufreq device,
so the clock provider would stay on that node. The two clocks only
report the rate that the GPUEB gives, and the DVFS goes through the
performance states of the power domain, so the clock driver would only
hold that read. The benefit would be mostly organisational: the clock
code would live in drivers/clk and reach the clk maintainers, the same
way the thermal sensor reaches the thermal ones in this series. If you
and the maintainers find it worth the churn, I can look at it in a
separate series after this one.

