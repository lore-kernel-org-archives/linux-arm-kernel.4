Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0A7606A332
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 19:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F/pOXOBT;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=JVwt6VUM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ccgd3xeDU4sGa0BbGyvjmEdbBC/zDTHQvJvxV01zqwg=; b=F/pOXOBTutQhyF
	+Ins0ZMwItM83sXzyeL/yGx3exr3B682H//R6JAndMpuVYdnCbE3hAPagJnJrM2V562XnKl3jJYW6
	GTAm9MhJzlNP+i1orgWCIya1HB8IiTVWzwkptuYrhIBh69sn8eJHlP3iAa+pHyPIxfw/Lh7hqYmmF
	wApK5lYf5A80jmPcpReoYTAWJ2NI25EpEQZDTJVFGcrYH0IkW6WoVS6Z3u1QvzEXCR1WzBmSujHHu
	5HIy162MBSVVln8vn3QkcdNd2p0z1EUzrmms50hOjGo27ebl6cob+bjFORo0AL4LiPJJgpety9ZRX
	7GHjaLs0redt78U9sjSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBoT-00000008jNq-3FpA;
	Mon, 14 Dec 2026 19:34:21 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBoR-00000008jNH-00cF
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 19:34:20 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c516a574bffso629141066b.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 11:34:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797276856; x=1797881656; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ccgd3xeDU4sGa0BbGyvjmEdbBC/zDTHQvJvxV01zqwg=;
        b=JVwt6VUMQSvF89C9xgFIKHd4QW4qAFP7BnpaPrtTULQjpIbYUzrZ6stN5BvN4ImYMS
         PRbzBKrhhYU34wLb2CuGr8Q4LopgfRYwrXo5kn3hFJaZ4pjwV2/myreoqDSTvNI3MVHY
         VpXIYFOQMnXvK1Nvud97FucqY6SMxALSLbXec=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276856; x=1797881656;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ccgd3xeDU4sGa0BbGyvjmEdbBC/zDTHQvJvxV01zqwg=;
        b=h3To60OwoW53DACV7YChojtrR2Enfnpo4ZTo4CGD0ALsUMRvcx+gqNbsas/zoSaOVj
         y9J5du+I5kPhJCBRh19r7vRpuJBzY4bIgH1cDhLoxq7dJ7YZgAKDl8dytU7CkKBCpsGW
         SB9v32Pwpowbt8GFCtBmA94OzUSE53y6MizPZa2QJ8JMO5L99095X+D4GyFVsajWaP+J
         YsdOTmZe+mjOHw62doWoSYbVtQJv8YXe1My/wJsvaarPbza0dAo/Acu//21nOOO3xEXx
         uyu/Yvr+RaxZTQAL2gLPQY1Nwo4Q4YV7QHsGwv3lSQVW+rbPwYfdNeIhJ4HI9SvaMr/3
         6NHQ==
X-Forwarded-Encrypted: i=1; AL+hErEGYzFMhkPPOuGMNxm8eW5821mxoOCd6b/Kic7UzDR70BCGpbjebP+Tv7Cml/L9zYxi4tTsaHhNpUlGxY6nseaS@lists.infradead.org
X-Gm-Message-State: AB4q+uFf+1o5diMAvQElJ7mn66Jf8hdz0WUQE6fAb5tRg4n9HRgoLi4T
	nbMBNNknl1LQHBrvRn/Lsm3Aqn6JMA1XMuTI4UHkQLkg9BUb22+UgVDuW/sGaMD9vKlcAizw1La
	qgmVehUX6
X-Gm-Gg: AZFdTZeEAvUAJVaHDdldZMBkQc3bCx+5DqQwYUS+pfhQ/5EyMQRJRHY7uBe6JnIC8eg
	6ejNeLH+EGLWkDwSrzz0NO6sfl+ITPYTbmQcXu8RMAKtV6eYOjFxALH6U9OQzV4CX1A3u2aeKbe
	zcfz48AN6N8xF3z2zD7Smqhd/hehijGwo9vvp0aTwoyJZxxOtUIFlgxx0Hre0CzwacBjHVZW5Og
	fDXdw7e8An6QI0DV91iXFgIqNzY6yBBasBJYWUuxnslylf+kr+1FAsdpmHZXjfYCq3AU79iyFVH
	a0ghnZRWmSmtg2BK7vukng0WucUyvQYfdU90hRLxRuGlvaXPiPklSm/nUEaErmYKhPW2HP6ef8z
	uQjlfYpbAjgFhC7ihJ7j8go6KiaGPCLiwMF093+Di/B7NZmHaX7ewV1cfoNFka0XCAXdTpd8qqh
	nktKS5J0ETnbKf0NhMRjT9vjxRms6PnZbvLzvpCijBxZoUMXV8x6L4lnA8lQBT1hJwljS0Gemgy
	1rOAzZ3Ps1Sx9Wvyq15bpJSrLf2+KqOHXZe0TKB3OXAsddby5iAoX5WWKY1PmY12Ydo8jt+JIVv
	DYVDxKritCMfXYaDtI6yIq1O1paSRjxvaX/tY9QIWoQ/Vso9/pST7L6VXrq1V8vuBpnMwPIK3u+
	k9tEkM2cnqas/lw==
X-Received: by 2002:a17:907:e11a:b0:c56:40cf:dbf0 with SMTP id a640c23a62f3a-c5640cfde59mr40503566b.7.1797276856476;
        Mon, 14 Dec 2026 11:34:16 -0800 (PST)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com. [209.85.128.45])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601789316sm216716366b.24.2026.12.14.11.34.16
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:34:16 -0800 (PST)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc36889656so55035e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 11:34:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG+t9ja5g+ZkD3UnZfsl9ilZ7pTDYSInMTa9vMKHxxULRXkgc9thEzA4v4G/q9sDzxTDHBe9Q3XC4cgnwpBFA0k@lists.infradead.org
X-Received: by 2002:a05:600c:3555:b0:4ba:7e6:53d6 with SMTP id
 5b1f17b1804b1-4bc368d7d8cmr133315315e9.33.1797276855513; Mon, 14 Dec 2026
 11:34:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261113210918.356261-1-dianders@chromium.org>
 <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
 <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com> <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
 <716a7ff2-b4cb-4d5e-b23c-7417d66cfdc5@oss.qualcomm.com>
In-Reply-To: <716a7ff2-b4cb-4d5e-b23c-7417d66cfdc5@oss.qualcomm.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 14 Dec 2026 11:34:04 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WuirD+ADZW+jhvYRdif4_FfEFDctgYRmEGXxCCowNwUw@mail.gmail.com>
X-Gm-Features: Aa3M54qLFlXygDDfycul28r4LuP86Th__IWaoE5lGRQZ9LD0MItJYWt3pne2V-M
Message-ID: <CAD=FV=WuirD+ADZW+jhvYRdif4_FfEFDctgYRmEGXxCCowNwUw@mail.gmail.com>
Subject: Re: [RFC PATCH v2 5/5] arm64: dts: qcom: sc7180: Add
 sc7180-trogdor.fitconfig FIT config file
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Michal Simek <michal.simek@amd.com>
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	cros-qcom-dts-watchers@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_113419_086880_A647DA0D 
X-CRM114-Status: GOOD (  22.50  )
X-Spam-Score: -3.7 (---)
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,T_PDS_OTHER_BAD_TLD autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Mon, Dec 14, 2026 at 3:13=E2=80=AFAM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 11/30/26 11:48 PM, Doug Anderson wrote:
> > Konrad,
> >
> > On Fri, Nov 27, 2026 at 4:13=E2=80=AFAM Konrad Dybcio
> > <konrad.dybcio@oss.qualcomm.com> wrote:
> >>
> >> On 11/13/26 10:09 PM, Douglas Anderson wrote:
> >>> Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
> >>> SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
> >>> FIT image to be built with:
> >>>
> >>>   make \
> >>>     FIT_CONFIG=3Dqcom/sc7180-trogdor.fitconfig \
> >>>     FIT_COMPRESSION=3Dlz4 \
> >>>     FIT_FACTOR_DTBS=3D1 \
> >>>     image.fit
> >>>
> >>> Having an in-tree `.fitconfig` configuration file for Trogdor produce=
s a
> >>> FIT image matching what downstream ChromeOS build scripts
> >>> programmatically generate, makes it easy to use `fdtfactor` on the
> >>> Trogdor kernel image, serves as a template for future Chromebooks (wh=
ich
> >>> could encode board/SKU matching metadata in configuration match subno=
des
> >>> rather than combinatorial `compatible` strings), and helps community
> >>> users building upstream kernels for `sc7180-trogdor` devices.
> >>>
> >>> Signed-off-by: Douglas Anderson <dianders@chromium.org>
> >>> ---
> >>
> >> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> >
> > Thanks for the Ack! One thing I just realized is that I messed up and
> > totally disregarded Michal's feedback from v1 [1], where he said:
> >
> >> I would consider in this case to put it to any folder. There are a lot=
 of
> >> dts/dtsi/dtso files in qcom folder. That having subfolder would be IMH=
O better
> >> structure.
> >
> > I don't have a strong opinion either way. Do you? If I put it in a
> > sub-folder, do you have an opinion of what you'd like it called?
>
> I'm not quite sure what's the subfolder supposed to do here - just
> hold the ITS file?

I think so? Maybe Michal would want to clarify?

-Doug

