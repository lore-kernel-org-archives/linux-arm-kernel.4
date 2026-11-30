Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D618606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 22:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tmDPnimO;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WXTOLRHC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cvFFBw9NUma12KRsntRKDApMgb7jme1dvWgXG2E1sUQ=; b=tmDPnimOLR3G2T
	WrWQHyyOf4Z5Mp8AxdmDsRDqWsPjKYV9pFi+FJYg2pvkhAq56LpC2ObsUH/ZxtjE2VlX6DNZBFLQt
	n3+Qlnr97HiSQN/5FjIq5JUiCbX3VXU6/J2//ESPTLaBbaQlOh89J50Y7k1v+LB9jXTjIz7gUTfq5
	KgMCF/SJf28R0jTf01ii6jPp2KWPJvj88eH/d6cyg0mZ7dI2N1JnALGziXEo52/qQ+6CTdl5uosYY
	5sna0C85GyKMTlb6Kmz9qTlCPIzLIhSQAqIIkysj3mUnU/QDi9rebOWa15xPJaNMb5z9kG3KbXM2L
	5th5w5lnnaqj4TJ+OQRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYAIK-000000061Sw-0QfJ;
	Mon, 30 Nov 2026 22:56:24 +0000
Received: from mail-lf1-x133.google.com ([2a00:1450:4864:20::133])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYAI0-000000061Ki-43cw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 22:56:09 +0000
Received: by mail-lf1-x133.google.com with SMTP id 2adb3069b0e04-5be4fea434bso10380074e87.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 14:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796079360; x=1796684160; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cvFFBw9NUma12KRsntRKDApMgb7jme1dvWgXG2E1sUQ=;
        b=WXTOLRHCRLAHJdHdtuDuYfJgDRi9ry8WkD03/Ys4XmIyNum4+UPtCHAes4vR8t8NOz
         0moWM4IYCUt/kdXGSW5uF9R3ykPEN299aclGz+TTuEwHUh2s/FKj3Q2nArsfuUJkYKqv
         4XggHtJw0wCBm+dQ+fGbsH9CKMcBsSXqF/Ecs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079360; x=1796684160;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cvFFBw9NUma12KRsntRKDApMgb7jme1dvWgXG2E1sUQ=;
        b=Dr+ScEoPEO+HiuDmPWwb+qAcGzcvEuxjgtaKfMtxXFKzof5wUWBBQvYuhq//xU9flz
         8WAWeKDRmqav7rceXIoNFTz/wmaRl9ILfOB9iFq5ui3aLUvZRm3cxFaud7wAftt3AY55
         f5bcdp5yHLfC95BFWQUAoYAygPNvh2sHb4K/erGyf4iJ7lBHqQEEUrrvHNpooYo6SFRJ
         rNNP3O5fXUSGabm5h/PIrVqe61J+9zB+fnQz9/3q5ICL7j/1E7O3itNckpbePcVujVlX
         ksjodC5bHLMv/yoVzxgXQHy9gTYKlDOf7VGa1JEkP2MwCMc34HpcisNmliFXZJrainph
         Zyzg==
X-Forwarded-Encrypted: i=1; AL+hErH9bsEvuz/lqkFNVX3+Rzmjeow8e8/T2QqkAJXgrHoC81b5rC8YHF8eBi+UpJ2TqM5vM6BL41581DYDJQIbRFem@lists.infradead.org
X-Gm-Message-State: APuU4Z9lgizIL2Mj5+lAsyxzTK6WGPQurwW32zBFce9sU0LZsdj7Tt2g
	VIRIPIVLEXCw0GocWME3Lp3Vz5XpOQpQMy1zztT2PrAMZ6nh0BbNBFsOh+1q4jaFUcrYxBUQRtU
	6pDO4ialt
X-Gm-Gg: AZFdTZczEmK+1LpXrVBdac/JIc8a3xZmf2Vwc4rZvzRV5xpTwlcJR5NbhnFNoj8/Drc
	EZ09R61dP9oBBZBP9Ku9UDAdr0FPd6S/zbW48MU70YnFzGPsYk39exR6bzyWjzqxGjk5qspEvQv
	5qqlVDvkB5DbnAuqva3OLeKe/uJdXXpEyG7EfKNWkTt9gVaaFAamzYBaSsrDdrwPsu0QcXlKcEW
	pyoq0DeNv3RcgD/hyaPaFBNPZt+lQV8T36oLAMP7ZOwRJnGH+QWwM+0/rNYnX8yOGKvWuglmCbo
	4P5rarZUE0kIQpv+k1GOLzIlk4uao7NkeICpQpzsAh7d9bh0lPkKOPBSq6HnTLsRhoFUq1L/Xde
	mU8JQA47Y7fh3XDlw3XPEAOIcgyh16knuWEgEMasKUD2aeQ3xYv7LUn7UsZk1oaxDwx4CmM+1PZ
	UV9hzDr5Zt/IIVp74uNqQvR+qibb2pAel41yQUMeBByP1125r7/XVrctQu/sYwIoRASVnj30hSz
	0dk4+e1CLhCtGpEI7W8/AQ3Z1NfgH6QpHj8VkM7YeDXMxLchTS7Hq5creCws+fI/49cudL4nlZq
	MVBki8m7a23NOXLLXq/UHxgB7mcMS7Q+FFzaeVBJ0zMo7OHwTZAVgXrDOz6eO1JdjZBx
X-Received: by 2002:a05:6512:3e1a:b0:5c1:4d49:cd84 with SMTP id 2adb3069b0e04-5c1bc89a84emr8548955e87.17.1796079360263;
        Mon, 30 Nov 2026 14:56:00 -0800 (PST)
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com. [209.85.167.45])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd040a9bsm8836704e87.48.2026.11.30.14.56.00
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:56:00 -0800 (PST)
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c158c4c15fso12674084e87.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 14:56:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGwgBhBXkO4cl+yY71VB0kIYPHvoaFjfHjFVwMQeaDZIkZ8/ZIGjDKtzLCDaSIMSMf1nHpu3F9b4dSlU3MxD1Mq@lists.infradead.org
X-Received: by 2002:a05:6000:3113:b0:499:527f:ce55 with SMTP id
 ffacd0b85a97d-4aa5ab78750mr87878471f8f.27.1796078911753; Mon, 30 Nov 2026
 14:48:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261113210918.356261-1-dianders@chromium.org>
 <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid> <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com>
In-Reply-To: <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 30 Nov 2026 14:48:20 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
X-Gm-Features: Aa3M54oVtwFpV1BjmhnosWdZKgkOLNAKOr7D5qThX-H3WY7nrZl05pl_ud2TjQU
Message-ID: <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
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
X-CRM114-CacheID: sfid-20261130_145605_078456_2EB7024E 
X-CRM114-Status: GOOD (  17.91  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,T_PDS_OTHER_BAD_TLD autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Konrad,

On Fri, Nov 27, 2026 at 4:13=E2=80=AFAM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 11/13/26 10:09 PM, Douglas Anderson wrote:
> > Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
> > SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
> > FIT image to be built with:
> >
> >   make \
> >     FIT_CONFIG=3Dqcom/sc7180-trogdor.fitconfig \
> >     FIT_COMPRESSION=3Dlz4 \
> >     FIT_FACTOR_DTBS=3D1 \
> >     image.fit
> >
> > Having an in-tree `.fitconfig` configuration file for Trogdor produces =
a
> > FIT image matching what downstream ChromeOS build scripts
> > programmatically generate, makes it easy to use `fdtfactor` on the
> > Trogdor kernel image, serves as a template for future Chromebooks (whic=
h
> > could encode board/SKU matching metadata in configuration match subnode=
s
> > rather than combinatorial `compatible` strings), and helps community
> > users building upstream kernels for `sc7180-trogdor` devices.
> >
> > Signed-off-by: Douglas Anderson <dianders@chromium.org>
> > ---
>
> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Thanks for the Ack! One thing I just realized is that I messed up and
totally disregarded Michal's feedback from v1 [1], where he said:

> I would consider in this case to put it to any folder. There are a lot of
> dts/dtsi/dtso files in qcom folder. That having subfolder would be IMHO b=
etter
> structure.

I don't have a strong opinion either way. Do you? If I put it in a
sub-folder, do you have an opinion of what you'd like it called?

Thanks!


[1] https://lore.kernel.org/r/fed9a5f3-8da5-4755-b75f-5f9ef22b4388@amd.com/

