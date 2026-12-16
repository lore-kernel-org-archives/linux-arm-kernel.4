Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 204BD606A326
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 21:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FTt3iDLk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CukeYUDb99ckCA74RGFKI1yCIdcyM5REeVdGXbPoetA=; b=FTt3iDLkAPzjM4
	hUMlAcDAktodr2zhMZy2EinERAPSDJi1Hu41MK2nrv7sFGE0dKi4S7QEteacqE3/+wdNaj1F8XZLp
	nE4KY5XNiHMx08mfX31oFNPMP+NZLCOd+ilqgiTnEfOvEwuPvx8i741XkLWA2Un19P+A5HeQtRdLq
	DG3x9XuoILHHeCRRf8PTPif6thkraiykX5tl9dyK0nYykIGREeCJBE+9/tfo7LthcTyl0GaNsqam+
	WxnLr1z/F4IOP28nTHbiKS7r+Kmx/d7jy3vTv1Q4JWmjoLHDAGhO1vhiBT1AsvHUffQPHGjrmMQCW
	r2xsQgzbdV+K6cGGdPlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdwq6-0000000FFuj-0z7X;
	Wed, 16 Dec 2026 21:47:10 +0000
Received: from mail-wm1-f43.google.com ([209.85.128.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdwq3-0000000FFty-1Omv
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 21:47:10 +0000
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so801655e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 13:47:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457625; x=1798062425;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CukeYUDb99ckCA74RGFKI1yCIdcyM5REeVdGXbPoetA=;
        b=WZBVexDhomnazPcHyK8VbfwqWYjiUfJJwxC+psvuVm7tN3ziBJoLuH5fcyWVKVLc1c
         ySAuy+mqurz7jVCoSL42NIWBF6rgLqWORyyexiPJQrHOog9N7CXA8owVUrYowS78p4+2
         8Ig2BjLtM+Ym6Di/DTCAWkiPoY2IAQt5tPa6XeBLjv93PJ1hza/LsjXk76oa4egxNc4d
         uCdj3QS4fzHTyLBDF6P22fN1tleDuJSyzlmeGVF54cg10BvBatOuXykltRYuSFDbBSCX
         PtTMbt3CIB1Yv0++FBHYFte+b6Ke3ruLTxnw0xR+t9HWJnCcoLyrD3+iFOu3kvgonCnL
         HWJA==
X-Forwarded-Encrypted: i=1; AL+hErE4P0yr1JJ/OZcYGZI7dBAxxmlk6+/XLiI0Bpsjvnlnr3+id4R3SxJXdZfZDE5VgFQqCOQ8aruxnFNLLrsiLN8c@lists.infradead.org
X-Gm-Message-State: AB4q+uEofdVXqTpa8PeOvtk2DmwtjpSJ7N+iqsQWepjLXdQ0/qOHgXwk
	tgDTpegevfpp+1kSJCN8My5RMHms9c6dCnrBjsY9s2qkejcEnUPiz3+X
X-Gm-Gg: AZFdTZern4unzAagKuezinGtDw9cL7884/7a8FIzvr+W6pFbok5tc2wXgzCnSKuzpxj
	c3vWZq4qD8cKjIj4Lg6GuomSCn6C0s8DceUE9JGdATewho5Hu5L7KGPoEgLG5q3FSFJs88K1ebw
	xWmS119zPl+6olWcxjCyI1348fSzzl8jkyRIFCv0ui+AgbVrGF1EYu2Gc4yKgYh6t0zpPET7ZYk
	Us4ttXjIljDhxKspm/XaM/XoIsi+GPO5nK2Gk3RGjPhdO+CN2Fn9JaEPae2ywyL/1Cdkk+XfNrP
	G1z/OFKvalaBO7hC9OJl1DcHDs4yB0vO66QM1TbDqi1Oc5ja9lPCLJUWwcGIrMJJbkeXBQdYaVq
	Fy63IlSZZvDXinbu66SSKBXRgGsuh82ZrLbpqS6RiUwr7ShtToHgqc90uhqb+qp+dNo+7DdxXOs
	Mji9GdOwPF1JswdQtMlpO39v5eEqWvIN5y5C4tqiufylen3U1wPlDiCXIfDHwMXZjASsY1zssxi
	ij5T7Pc5a9YgbASdzWnyp7oUP059PBHThWG/rPwS83ILWQWt2uyZoXlTY2ab2SerKFoU9RFEUsS
	9rJ3yixfupsvQcgYecytqa+WsBDsydy9GMlpRvzHqfM75jLiocjbKzIug1fG3t2uPNXmHu1y3J+
	VGXTc/T0XmU1jHUDqbHwFM2I3ngcle+PYSeNMphZxm6vg4g==
X-Received: by 2002:a05:600c:4ecc:b0:4bd:940b:dfa0 with SMTP id 5b1f17b1804b1-4bd940be0a4mr66132235e9.25.1797457625044;
        Wed, 16 Dec 2026 13:47:05 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6c73sm8493886f8f.53.2026.12.16.13.47.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:47:04 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-pwm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: Re: [PATCH v5 0/3] Add T7 PWM bus clock support
Date: Wed, 16 Dec 2026 21:47:02 +0000
Message-ID: <20261216214702.1919282-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214-add-t7-sys-pwm-clk-v5-0-72108de3dd4e@aliel.fr>
References: <20261214-add-t7-sys-pwm-clk-v5-0-72108de3dd4e@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_134707_401573_DE54B881 
X-CRM114-Status: UNSURE (   9.30  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ronald,

On 14/12/26 20:59, Ronald Claveau wrote:
> The PWM controllers on the Amlogic S4 SoC have a system clock that
> controls access to the controller, in addition to the two input
> clocks of channels A and B. The A1,C3,T7 which fallback to S4 have
> this third clock too.

Tested on the Khadas VIM4 (T7), on next-20261215, without
clk_ignore_unused.

Without this series, the PWM A/B bus clock is switched off as unused at
boot, the 32 kHz pwm-clock for the WiFi module (BCM43752 on SDIO) stops,
and brcmfmac fails with "brcmf_sdio_htclk: HT Avail timeout". With it,
the firmware loads, and WiFi scans, connects (WPA2) and gets an address.

Tested-by: Lucas Tanure <tanure@linux.com>

Thanks,
Lucas

