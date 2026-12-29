Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4754606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 16:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hfs/bmyy;
	dkim=pass (2048-bit key) header.d=gaarai-com.20260707.gappssmtp.com header.i=@gaarai-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NgjvAthM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x82Qg2t3GlmVSQPQH7ssUvNZcAGtrYHH02bf60ppCQ0=; b=Hfs/bmyyNx8aYU
	DEIhyvYlcZT88hEZi9HuqnT1XqFHfMdNI8VZu2w+xrX73dRFLdzTsNjti6FXXBoIgfytwJdfEaSiH
	Gg31BxycutkesFJj+0bhu2oquY3quKLzoEG1EKsOLkG67L5EEztxTRhIrqyG9iflJn4byw/avnhdt
	h7nxfhpkORuuyRJAw/TUzaCEGl8wri73BJngeXvCxxgoLNPsWIfOGbeqOqicfg91ecVOEz7QRvkSy
	ETIPMcExnYmEmrbSU3Krw/0BdRI6vx6n00EIT0Jntl8H16grDpk89fDoqL5fxRtXxrFnWdbJT2oWy
	4dsbMPwlGYsBcl7/xqsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiaB3-00000004HZ7-22pR;
	Tue, 29 Dec 2026 16:35:57 +0000
Received: from mail-qk1-x731.google.com ([2607:f8b0:4864:20::731])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiaAx-00000004HWp-3sFO
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 16:35:56 +0000
Received: by mail-qk1-x731.google.com with SMTP id af79cd13be357-9545d18b1bdso704317385a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 08:35:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798562150; cv=none;
        d=google.com; s=arc-20260327;
        b=e/dNxcTREKJm8Mv3lMhFlXoodj5kkiRbFoPa9oapZKHE+Fgm1zPQJXZYXYdQDIEtsP
         fFMdZJ/PPcjC+CJxw0/4yZhwBeNWTcI8eEq7ssrmObNQz3jYmzw8NrFm1P9BtEWjYqe+
         hBgPtpcRFdSFzk9yR9SSsgDuGrx+KZjLqgJ6wjSIoo10zGh7+obvzpJW760L+h+Pnod1
         S9CxdUt+Y41OVwEuUDydVsPG5unhA13t88QUauhYxOah9p6JG8Os+4/nk1LW+m3gfN3Y
         DVkVpx6ZSY0s8mpQsjp9JF8EhD3r64E12gHW0PDFHRsyvcY151Pa0swwHxKL2gFARlsu
         FalA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x82Qg2t3GlmVSQPQH7ssUvNZcAGtrYHH02bf60ppCQ0=;
        fh=Y3D6shGZovt4K4vVjnibNBHNWK6ZOr+oIsJUGjZHuxI=;
        b=jvctQaje/1j6uz3Gaa04mswotyv8K5tSCI8Xen3Ya3wM7qPGWEQoygiOguKL6xw8eV
         cfaWkNAJAwYlytzVF06CafLX98oIsI2QApy8sa3OpNeZVEcjhgYKE3I6J1lvPTTma4Mx
         YS177M2A8Ha7hK7a+imKwF4nLPcKZM8kx4SqlM4t6O2OGWQI+mjGUxUeSFiqda6CccWr
         26sc5GiURgvwunFVvJN2BZLa/7m5WE/1/op5dLcMcRSHKOjFcqd01CPwAAXkiO4NaIdK
         wRFLwHaHqYQhJ5XX+hF9JYGptD18gRbhvl7eUFy4uHItkjSK7v1erZRBj33/bFNh8w6v
         QOgw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gaarai-com.20260707.gappssmtp.com; s=20260707; t=1798562150; x=1799166950; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x82Qg2t3GlmVSQPQH7ssUvNZcAGtrYHH02bf60ppCQ0=;
        b=NgjvAthMOTZ4mZDy957ZSA6RDSsbsGdJOyTKQpRi6Yg+gqh61Wp9wBpYbQt1J+sQDf
         PyoaTHOqXZxkspjowrg9cH1E/Pi3A+07tRrxdiAdS4fUNwa0WJ4Nr65UlRotRb2Q7j9+
         Zm+kpEmbyKfvHZIaIVnft327yNIZ3aOB8Chx1Et9g4xE2O6Gg+A9Qwwc34xVbB0q9o2V
         cDl5KiQvpmYtv/G+HU0Ryr3xzmMlMktzqOggFvIeZA9W9GLg7TJ84J7UzAHd0xkIFTa3
         ESkNEg6L6jVzjLCqUGFAStdn/HKX9mUVAf5j99WdF3SXBahxJFRjQ8zE26Y1dsbgCzSH
         5UBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562150; x=1799166950;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x82Qg2t3GlmVSQPQH7ssUvNZcAGtrYHH02bf60ppCQ0=;
        b=Jxd8syEZhhJUnDxrN3CdkumI69Y0UNmh+JixXPvUglxJnic+rpVy+zJsl08FHZNjkb
         ApFxGFDqP48BthBQD5BrB2EYxTXotd4yQ8ODZj2w1ODI/89L+UYqlTKj1f8wwo9vrtAf
         pdZtQX81umpWHxvNlLCBrrjx6xTNBuCsWx5uwjc3Z9p9X5xjQ1bbp329jf5wo+gAflEp
         pjJscopqCtXgUatpBrGMMguKM+uQS4/+QwNCHURZNA6DDOFHy5mw/hkKIq6b9aQWsLhF
         HAoArCBfzZ+eVFatZ/p6y1066iekaPNY3dZ6e4dNvYN0prHCOKTcIUlPHA3dIPaHgcgF
         wYsg==
X-Forwarded-Encrypted: i=1; AL+hErFb+cWnQo/ctChDvIFFaoFK6c1skESIvWh3M4IEsuUZ3290+ETETRKvTTIaXk5X7uAFcDqGH9tYbtlkHpppBVXU@lists.infradead.org
X-Gm-Message-State: AB4q+uGpWXMW6InK60wWeB2efYm0G+dFCLT7VaxJV+lIL5gn55cfT938
	psJZimOk+fScffwXU/i4hLvsMJ/dFrO3M9CK5LNQXnUPLfsezD3xJzvFE/x+rHEuzZ7A5kfeDrM
	5uw28rIDqUpnsRmSKN39rKuXH9KCHBIDqQ756oYzvQGYnxwRp/B3p4SEk5kg=
X-Gm-Gg: AZFdTZemOLV+GFEL/WR6LM8REoQ6uyyRYRg7LkQdvcKUUEdY/bnx895rlQm34z70HBN
	xUjBC0VGQ9s+PzzcrhLffh2Uo+/gNNEcrfud1/lzAFvK73KZ/GaCcHVWibIDbdGTFXUp1etjsf0
	cGqU0yBID7lKgyowW+IjE4GUQOqcrMAzrbIH1c+hqfIfK9WLBJ/YnHVyOUklbo4ls/cuE+Ck0k7
	0WpZJtsSYD+wX27r+Yu46WoG7LFcFiTKqT3pNRtUzAvk/brMse3yttIIhLEDjOsrFb5Bw+LWnUP
	2MhbMvaClxRnH2j15mgqmgGxUiMkPuFNe1oFlR7GnPusKnoDdQrE4wT6tBdBnWoeNiS3dVD4616
	Xz3z69hRTDNUefOvU+CwnmQ7n90yjSJJPvtT5LRoP7H6yL+PHtOkt+nHswpu8yqmdyA27v1vQ/y
	eLKB7o1eEZ7SwKSR8=
X-Received: by 2002:a05:620a:4556:b0:955:5da4:5ecf with SMTP id
 af79cd13be357-9562a6c6051mr4258820785a.26.1798562150481; Tue, 29 Dec 2026
 08:35:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226-r36max-st7703-v1-0-cf923fe4b369@gaarai.com>
 <20261226-r36max-st7703-v1-2-cf923fe4b369@gaarai.com> <179846223331.103090.6686467249933278709.b4-reply@b4>
In-Reply-To: <179846223331.103090.6686467249933278709.b4-reply@b4>
From: Chris Jean <gaarai@gaarai.com>
Date: Tue, 29 Dec 2026 10:35:38 -0600
X-Gm-Features: Aa3M54ozT8eCS9tlHspi7wtgYwSb2Qi74vrOwIGucezDFO93nusScGUaZw37qG4
Message-ID: <CALNFm-AD64sjExD-GPwJAdmsQhHULo41SmvgysEWaO3c=rwHOw@mail.gmail.com>
Subject: Re: [PATCH 2/3] dt-bindings: display: panel: rocktech,jh057n00900:
 Add Aislpc R36Max panel
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, =?UTF-8?Q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
	Purism Kernel Team <kernel@puri.sm>, Ondrej Jirman <megi@xff.cz>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_083551_996759_6A33A29D 
X-CRM114-Status: UNSURE (   9.33  )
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 6:50=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
> You should not trust your LLM in such case.

Understood, that line goes below the --- in v2 as well. If you also
see a problem with the binding change itself, please let me know and
I will fix it in v2.

Chris

