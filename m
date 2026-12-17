Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A565D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cLSfZcxo;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qC4W9Pmi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8zOnUnzpsTg/sTBfJjz4AtU7vOg9gnqqJ9qJx9qMv3g=; b=cLSfZcxovFmuspSbkbarIxomLG
	T9eKyAaVgChmZNp4Ddvamct75eyiQnl/kjnnypOKU1vQJvBaS4L4l/0VAeNVLHqwiUU5NGuyarsD+
	JPsp79cXdfZ00y4P3LkWrz4lRRs4sb28dSSc03jY3F+Eb+OMY8LzlUzUhL0XzGBFLSUdPPD9bKj9v
	uK+er9Qs6QOHnhSg61cY1zNJ9yfP7B4XDBiBbJFDkw2+NeqOtw4AOIaT8JbbcRCSDwbnM30SrjhYH
	nCPgXGIEtcrDH18ffepzq3sR9GYYkKVvftuqjTBvpytNtxWiF4uTFaFuNUXPGJMOyMf7kcpz5cLKw
	gobfU6Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG4P-000000004Aq-46Ja;
	Thu, 17 Dec 2026 18:19:15 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG4L-000000004AV-2BRK
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:19:10 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so12539215e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797531547; x=1798136347; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8zOnUnzpsTg/sTBfJjz4AtU7vOg9gnqqJ9qJx9qMv3g=;
        b=qC4W9PmiZrApILchj0Suoe5lO92S1akSudbPatCn/2D6EvYxPRNtTYpXpJ5FkJtOCy
         XfViC2lmmYUJ7S8ExK1J7tFGnqelaUpagsFTrYvhepWUI5roDpARAdiCSn2kNlLdOdkb
         epu8RueGeSM+xMZg/Eu2+DVevE9SyXBNh/1BT/JKiYr+2VLJwYJ5cdPin9UxdkrWq/St
         RhmsfSWgAm2hhUuKMu4XlNFCBeYWpN0G30pZw/hTXUHknsdLwvIUCSzSOcNcqSrSDAWI
         mWNc4tG8NWLW6I2s1ktMtgjbA30UZjS7gRl+QWDwm/gDh3sb1cwbUytxJ/iXhHuDec8s
         wv0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531547; x=1798136347;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8zOnUnzpsTg/sTBfJjz4AtU7vOg9gnqqJ9qJx9qMv3g=;
        b=nxPt4yNv2IqAg+lw6dcpJmbMpGTmBOiRCR3WiEAOBHrsZeiPBZUSoDt+gJXYShkiRN
         hH0yNTfHEB95qVZ4WtexHJS0Baemq7/B6SyM0b2irnfah9B3T2VK/m83d79rEZr7d4PV
         ktTrIJaltPtcKMoyEs7PR33W3AZZ2jhHC5qY5ou2uMddGf1tF7CNpsJDDREegH6VGLiu
         uLbPUUAnHqAO/HuUzWbF8lIy+Y2NA46SNdUhbUf+sona06Pw9L/dIIVHvzuLcvD1j1Hl
         tkt2dXdU/GqVivOoiM5WT3CDLJm4m8662quEwkqxhkYBo23fZYx0fPgKwUfsld3X1c0a
         MRqQ==
X-Forwarded-Encrypted: i=1; AL+hErHGmZn7DkZHMVKyKRieJLV39ETUliYClGw1h1KIjsQsvEsG2kceMqLH6pItvPB0AlqBP0h7/hs7yzL83f/pXVUy@lists.infradead.org
X-Gm-Message-State: AB4q+uEiNsq4enN8Mz5ZgvBsIWAO6+O3W0ur+OngNkG7pY0sM3qifPjG
	guJCQ1fDXBk2lxCq8LhYewAzSvTK/dtJezpVkb4WA9V84Dof5uDKIrPYIJ0HJtHjZSs=
X-Gm-Gg: AZFdTZc7RsWNNJ3PL7k9uw/1XNqhD2QiSd/r8/TY1wA2eNMGyg6MJRxHXECDAliHdZV
	ZBCcBLMlTafMWdwZeJJhW9mHJvzZo6r+0P/0oPiL+qOoYrINB6nnFqdcaQ47zOdn1jWNaSQMRzS
	ylDtmKOVy8I7yGGdAcotMxJgdQeLJNRIHb9mmerlbqZ/LH5O9UIjd7QG1NWE8FhYoyLRCf/bZ/z
	qFscl0FnoW9vEB7zk7p5gBrZdOi8AtYJSA29w1skEz6/S/vp2Uf9dpH4zilascvSIjd7QM76jbu
	nJTnv4WFdXUJccOnMxtTdgfx2JwEqJ8APLWN/xphb3HiohFLeHeSXJzcZ81BysEtHrXuVpkVVr4
	edA6BSf2W+6oLf+yAp9vzl6tiDUFBsiPjVOES1fU2w5LqZOqzhLSoPW9EaWniaNU675WwdgsTj7
	RJbWdBZbxP/Qsg9O9JfE2xC1FgxWeHe6VJbifs0DxUUF4a68YGjXc+FfwS8d7VO7lflCvGAlzTE
	hbM3/PDTwGRYwBnYV+3TIC+BGOSQLDKcs1zDAGr8QMtuCs6SdoGJ/CgUpmnfYotSkfpDASdP4kd
	JGS3ucfQIz/9Gs1DpO92y7iYucFUSIJzVXnpOYe351sKIFbeACiOc4LA5l4EXxw0GmfE65b/xnD
	C
X-Received: by 2002:a05:600c:19c6:b0:4bd:8d60:42e7 with SMTP id 5b1f17b1804b1-4bd9e10c927mr44490875e9.10.1797531547644;
        Thu, 17 Dec 2026 10:19:07 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb84ef5ae2sm8881945f8f.34.2026.12.17.10.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:19:07 -0800 (PST)
Message-ID: <f86acd36859ffc7d5c7d1fa4464eaf8b08713986.camel@linaro.org>
Subject: Re: [PATCH v4 4/7] thermal/drivers/samsung: acpm-tmu: add
 .get_trend()
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, Krzysztof Kozlowski	
 <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar	
 <alim.akhtar@samsung.com>, Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki"	 <rafael@kernel.org>, Daniel Lezcano
 <daniel.lezcano@kernel.org>, Zhang Rui	 <rui.zhang@intel.com>, Lukasz Luba
 <lukasz.luba@arm.com>, Alexey Klimov	 <alexey.klimov@linaro.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, Juan Yescas
	 <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable+noautosel@kernel.org
Date: Thu, 17 Dec 2026 18:19:46 +0000
In-Reply-To: <5cd93d0d-4d3f-4ece-be36-63a83aa4883c@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
	 <20261215-b4-acpm-tmu-irq-storm-v4-4-46402d9fa4d8@linaro.org>
	 <5cd93d0d-4d3f-4ece-be36-63a83aa4883c@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_101909_597049_7D84EFB6 
X-CRM114-Status: GOOD (  10.31  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tudor,

Thanks for the review!

On Wed, 2026-12-16 at 13:16 +0200, Tudor Ambarus wrote:
> > +    bool enabled;
>
> nit: unrelated change

Since this patch adds 'temp' and updates the comment to
"Protected by the thermal zone lock", leaving 'enabled' below it
would make it look as if it was also protected by the thermal zone
lock rather than 'sensor->lock' (which is what actually protects it,
e.g. during suspend/resume in acpm_tmu_control()). That's why I moved
it up here.

> > +    if (sensor->temp =3D=3D THERMAL_TEMP_INVALID)
> > +        return -EINVAL;
>
> nit: the THERMAL_TEMP_INVALID check can't trigger, since step_wise only
> runs after a successful .get_temp() in the same tz->lock section. Fine
> to keep as a guard.

True. I'll keep it in case another caller or ordering ever invokes
.get_trend() before a successful .get_temp().

> Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

Thank you,
Andre'


