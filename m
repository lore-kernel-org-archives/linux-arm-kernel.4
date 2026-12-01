Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9FB606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qdhaIoxo;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZojrsPOn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=h2TPP8Uzz/WmCJ327elo/QzK1pM1Hd2eYmeph9hNYC8=; b=qdhaIoxo6+DY0j
	waKOe7XLShQdS3A0/O3TZb6YQbhY4V4i54uMCcMtGOiLFpFpMSZwfi2C2op46GFYlOZxLYIzEkUog
	VmhZi8xqAa18sCW/qjZlSsyEZoP7iK9HmWbeKN7pzbeagXZzQU92P6VmgRzFKkfY4oMOsHESJK7id
	nyBEvV5Rb4w+9ej/GgUwXJbzSIrgELub6qxQ76CvwliWJ7LS58Ygu7V7B4eYYoBehgTc9Fu3z5OA1
	2Pnde+u7AUL4RZu/Vcq9lUqbKlP3MVi9gE2b4o1iZpPCgTv5om41B7HQo+GhtWxauLXF97nSwfrnR
	2EXZ9c1RswP80QrzQXUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJLr-000000073D0-13Hn;
	Tue, 01 Dec 2026 08:36:39 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJLF-000000072rT-1DRt
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 08:36:38 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so107691615e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 00:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796114159; x=1796718959; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h2TPP8Uzz/WmCJ327elo/QzK1pM1Hd2eYmeph9hNYC8=;
        b=ZojrsPOntKQLPopHOkJkNTjzWFemms7HCdj5sagV5tusjLjdUQNm2inlq72av3o96T
         alXHCOxEYsXl0u5RZKI9qBeP51V0kmI6xfeiWzPA70jMgHTaXHPFOZGeXiyOAXqg/HUR
         get+MUNMEAk/8l+f5QA8G69+aFRFuNeViBIqZ2PDR6BHCrWJK/n7UzqhtokGy6LwN4HW
         7Ev++e/awSOBfkG3kqGBL/sAr+RVVQqAawJztuGm2Rprf3POz0f9I/9upZsEwhNXTlEl
         opwpbTH2Ho5I9MI6WABDRs/ZSbbKe/CtR1zfpM5Rt5M8cOd4m2vjek88aJdfzUHtkcW/
         xzbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114159; x=1796718959;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h2TPP8Uzz/WmCJ327elo/QzK1pM1Hd2eYmeph9hNYC8=;
        b=gPvUBDObhkaE4NQIYh0yOkCsl0T9jrmH5FVy7Z5DBibHUMG4Nd86HDNM3Hhpy+WMx6
         j8fZzdHQCQZVEqviSK0+rEx9H4icTb3GmyPZK4gjI9j5T5OiRqPa+VL6yRlRwWK9kFGb
         fM350yIDliDveShEcG+41Q3s8bYAGgetAeX8QXNoykWg/Y7qpMnFkkvNQK1u210Ig0/1
         SsLxVUE+iVJQvVIGzbXdjN05xS9NKJ4e4gIrD8Q9BdE3Q6BaQgPSga7RdSSZMpqESLdg
         Odt1d5vJlSxusfQi6fPyw2DtaAxElyw6qzUqMAoKYazUztF1QImNUBxBw6siYMEd4qaP
         56vQ==
X-Forwarded-Encrypted: i=1; AL+hErHOSPZcQuMDVkI/4WEifT4TA+yRhMmDp3aJOMCxjd1C5yCgSNoBq220RfObX0VHKqXqxBvK4uwKG+ejX2j9y3pu@lists.infradead.org
X-Gm-Message-State: APuU4Z9Lz/EmFfop+VPgK69j52qaBaZWDlPKVC/9WRFqz1nSDjriIi0f
	2BPTJSpqWq9I+55mZiV51XPYgftscDz/qQ8haPz+sCm0suBT/MgL8HhTXEzNp16BNAs=
X-Gm-Gg: AZFdTZeGoiCfgn7ypsffY02eFgw4YQBPKKU+hx4vgxRyV0a+m2AsBON8fbybiGyIv56
	iK/7eZoGyVFF8ioEFZdjhP1+WyUn4+5rvoN/Mi6iX5SGF+tI3ve+1Z6fUGOMchVX0whHBfLjzwM
	+bobO7S7iX4tSlQudQH7qoH5eFPZLAGB/F9NrjrIbcvBorZS1pokEPa96Tr7dKLw5trllUgSHiB
	+5Q5rXV9BQJRvtuWlBXlB3yV9QDGQ5WifyZ/NNoBe9yHY1XXGgTtC+fcp3YVYnP95AXJbL8oqph
	nsEDpuK6dMQeFN2c87bCO7Lh+wzXuQB/13EuVaIHTfPu5rT5GxQyKoifxWMio0JjexP3m1W/Jcn
	4nMaEwVx3Fid8w610hfBRWVz/4Ltrds3/aK+ridzDAUkNt1LpeQsKkFR6XUo7ycU5ueDepOwA1o
	R1LiIDGHTeuIBkHOaqNAZ4pdLXn+UXpXtqY2TK27RvSWYwMpFSL6BK4aeK3nFFqcrgmT2y7DrrY
	1CH4dSuiRjsXIFMd3ssnwGx+bEehKgo95L8bB5ni215hBIBQOJplKIlUh64dW0nT1w/yfk9Xm9e
	c/LovRU/jpONogBj0BeWwBijbQL96jxP2zpcJcHdC8hY6ULHdrk=
X-Received: by 2002:a05:600c:6290:b0:4bb:741d:eba with SMTP id 5b1f17b1804b1-4bb88824a5bmr700864045e9.13.1796114159099;
        Tue, 01 Dec 2026 00:35:59 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm71431161f8f.16.2026.12.01.00.35.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:35:58 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Igor Velkov <iav@iav.lv>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261019-hc4-rtc-alarm-irq-v1-1-078fc79e596f@iav.lv>
References: <20261019-hc4-rtc-alarm-irq-v1-1-078fc79e596f@iav.lv>
Subject: Re: [PATCH] arm64: dts: amlogic: meson-sm1-odroid-hc4: wire the
 RTC alarm interrupt
Message-Id: <179611415847.3268139.9661846038823876647.b4-ty@b4>
Date: Tue, 01 Dec 2026 09:35:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_003601_429151_2A99837B 
X-CRM114-Status: GOOD (  14.02  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Mon, 19 Oct 2026 21:52:01 +0000, Igor Velkov wrote:
> The PCF8563 on the OLED/RTC add-on board drives its interrupt output
> to GPIOX_5, pin 4 of the P1 header, but the rtc node does not describe
> it. The alarm interrupt is therefore never delivered and cannot wake
> the board.
> 
> Describe the line as a level-low interrupt of the GPIO interrupt
> controller.
> 
> [...]

Thanks, Applied to https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git (v7.5/arm64-dt)

[1/1] arm64: dts: amlogic: meson-sm1-odroid-hc4: wire the RTC alarm interrupt
      https://git.kernel.org/amlogic/c/49db8ad2807a09ca535c26eaac1b4dfe13b8db9f

These changes has been applied on the intermediate git tree [1].

The v7.5/arm64-dt branch will then be sent via a formal Pull Request to the Linux SoC maintainers
for inclusion in their intermediate git branches in order to be sent to Linus during
the next merge window, or sooner if it's a set of fixes.

In the cases of fixes, those will be merged in the current release candidate
kernel and as soon they appear on the Linux master branch they will be
backported to the previous Stable and Long-Stable kernels [2].

The intermediate git branches are merged daily in the linux-next tree [3],
people are encouraged testing these pre-release kernels and report issues on the
relevant mailing-lists.

If problems are discovered on those changes, please submit a signed-off-by revert
patch followed by a corrective changeset.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git
[2] https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
[3] https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git

-- 
Neil


